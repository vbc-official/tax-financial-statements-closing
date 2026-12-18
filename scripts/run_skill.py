#!/usr/bin/env python3
"""Python runner and input validator for tax-financial-statements-closing."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "049",
  "slug": "tax-financial-statements-closing",
  "title": "Quy trình khóa sổ cuối năm và lập Bộ Báo cáo tài chính hoàn chỉnh",
  "description": "Checklist và quy trình 6 bước khóa sổ kế toán cuối năm tài chính, kiểm tra chéo 15 chỉ tiêu cân đối giữa Bảng cân đối kế toán, Báo cáo KQKD, Lưu chuyển tiền tệ và Thuyết minh BCTC trước khi nộp cho cơ quan thuế.",
  "category": "Thuế & Kế toán Doanh nghiệp 2026",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Bảng cân đối tài khoản năm",
      "detail": "Số liệu phát sinh Nợ/Có và số dư cuối kỳ của toàn bộ tài khoản từ đầu 1 đến đầu 9."
    },
    {
      "field": "Biên bản kiểm kê cuối năm",
      "detail": "Kiểm kê quỹ tiền mặt (TK 111), xác nhận số dư ngân hàng (TK 112), kiểm kê hàng tồn kho (TK 15x), TSCĐ (TK 211) và đối chiếu công nợ (TK 131, 331)."
    },
    {
      "field": "Bút toán điều chỉnh cuối kỳ",
      "detail": "Phân bổ 242, khấu hao 214, trích lập dự phòng, đánh giá lại chênh lệch tỷ giá cuối năm (TK 413)."
    },
    {
      "field": "Số liệu thuế quyết toán",
      "detail": "Số thuế TNDN phải nộp (TK 3334), thuế TNCN (TK 3335) và thuế GTGT (TK 133/3331)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm kê thực tế và đối chiếu xác nhận số dư",
      "actions": [
        "Khớp số dư TK 111 với Biên bản kiểm kê quỹ tiền mặt 31/12; khớp 100% số dư TK 112 với Thư xác nhận/Sao kê ngân hàng tại ngày 31/12.",
        "Gửi Thư xác nhận công nợ phải thu (TK 131), phải trả (TK 331) và đối chiếu Biên bản kiểm kê hàng tồn kho với Sổ chi tiết kho."
      ]
    },
    {
      "stepTitle": "Thực hiện đầy đủ các bút toán điều chỉnh cuối năm",
      "actions": [
        "Phân bổ hết chi phí trả trước (TK 242), trích khấu hao TSCĐ (TK 214) và ghi nhận doanh thu nhận trước (TK 3387) đúng kỳ.",
        "Đánh giá lại các khoản mục tiền tệ có gốc ngoại tệ (tiền, phải thu, phải trả, vay) theo tỷ giá giao dịch thực tế cuối năm qua TK 413 và kết chuyển vào TK 515/635."
      ]
    },
    {
      "stepTitle": "Tính thuế TNDN hiện hành và kết chuyển xác định kết quả",
      "actions": [
        "Lập nháp Tờ khai 03/TNDN để xác định chi phí thuế TNDN hiện hành (Nợ TK 8211 / Có TK 3334).",
        "Kết chuyển toàn bộ doanh thu (511, 515, 711) và chi phí (632, 635, 641, 642, 811, 821) sang TK 911 -> TK 4212 (Lợi nhuận sau thuế chưa phân phối năm nay)."
      ]
    },
    {
      "stepTitle": "Lập Bộ BCTC và kiểm tra chéo các đẳng thức kế toán",
      "actions": [
        "Lập Bảng cân đối kế toán (B01), Báo cáo KQKD (B02), Báo cáo Lưu chuyển tiền tệ (B03) và Thuyết minh BCTC (B09).",
        "Kiểm tra các đẳng thức vàng: Tổng Tài sản = Tổng Nguồn vốn; Tiền cuối kỳ trên B03 = Chỉ tiêu Tiền và tương đương tiền trên B01; Lợi nhuận sau thuế trên B02 khớp biến động TK 4212."
      ]
    },
    {
      "stepTitle": "Soát xét dấu hiệu rủi ro bất thường trước khi nộp",
      "actions": [
        "Kiểm tra không để xảy ra âm quỹ tiền mặt, âm kho hàng hóa, hoặc dư Có/Nợ bất thường trên các tài khoản không lưỡng tính.",
        "Xuất XML Bộ BCTC nộp qua eTax (kèm file Word/Excel Thuyết minh BCTC) đúng hạn."
      ]
    }
  ],
  "rules": [
    "Đẳng thức B01: Tổng Tài sản (Mã 270) = Tổng Nguồn vốn (Mã 440).",
    "Đẳng thức B03: Tiền và tương đương tiền cuối kỳ (Mã 70 trên B03) = Tiền và tương đương tiền (Mã 110 trên B01).",
    "Đẳng thức B02 vs B01: Lợi nhuận sau thuế năm nay (Mã 60 trên B02) = Lợi nhuận sau thuế chưa phân phối kỳ này (Mã 421b trên B01) nếu chưa tạm chia cổ tức/trích quỹ trong năm."
  ],
  "pitfalls": [
    "Báo cáo Lưu chuyển tiền tệ (B03) bị lệch với chỉ tiêu Tiền (Mã 110) trên Bảng cân đối kế toán do bù trừ sai luồng tiền hoặc quên loại trừ ảnh hưởng tỷ giá (Mã 61).",
    "Quên đánh giá lại các khoản mục có gốc ngoại tệ tại ngày 31/12 (hoặc quên tách riêng phần lãi/lỗ tỷ giá chưa thực hiện của tiền/phải thu khi tính thuế TNDN).",
    "Tồn tại tình trạng quỹ tiền mặt ảo quá lớn (hàng tỷ đồng) trong khi doanh nghiệp vẫn đi vay ngân hàng trả lãi."
  ],
  "checklist": [
    "Bộ BCTC hoàn chỉnh (B01, B02, B03, B09 và Bảng cân đối tài khoản).",
    "Bộ Biên bản kiểm kê quỹ, sao kê ngân hàng 31/12, kiểm kê kho và thư xác nhận công nợ.",
    "Bảng kiểm tra chéo 15 chỉ tiêu cân đối giữa BCTC và các Tờ khai thuế năm.",
    "Thông báo tiếp nhận hồ sơ BCTC điện tử thành công từ Tổng cục Thuế."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
