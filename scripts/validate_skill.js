#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
