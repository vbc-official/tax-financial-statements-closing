#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="049"
SKILL_SLUG="tax-financial-statements-closing"
REPO_URL="https://github.com/vbc-official/tax-financial-statements-closing.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Bảng cân đối tài khoản năm" "Số liệu phát sinh Nợ/Có và số dư cuối kỳ của toàn bộ tài khoản từ đầu 1 đến đầu 9."
  printf '  - %s: %s\n' "Biên bản kiểm kê cuối năm" "Kiểm kê quỹ tiền mặt (TK 111), xác nhận số dư ngân hàng (TK 112), kiểm kê hàng tồn kho (TK 15x), TSCĐ (TK 211) và đối chiếu công nợ (TK 131, 331)."
  printf '  - %s: %s\n' "Bút toán điều chỉnh cuối kỳ" "Phân bổ 242, khấu hao 214, trích lập dự phòng, đánh giá lại chênh lệch tỷ giá cuối năm (TK 413)."
  printf '  - %s: %s\n' "Số liệu thuế quyết toán" "Số thuế TNDN phải nộp (TK 3334), thuế TNCN (TK 3335) và thuế GTGT (TK 133/3331)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bộ BCTC hoàn chỉnh (B01, B02, B03, B09 và Bảng cân đối tài khoản)."
  printf '%s\n' "2. [ ] Bộ Biên bản kiểm kê quỹ, sao kê ngân hàng 31/12, kiểm kê kho và thư xác nhận công nợ."
  printf '%s\n' "3. [ ] Bảng kiểm tra chéo 15 chỉ tiêu cân đối giữa BCTC và các Tờ khai thuế năm."
  printf '%s\n' "4. [ ] Thông báo tiếp nhận hồ sơ BCTC điện tử thành công từ Tổng cục Thuế."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Kiểm kê thực tế và đối chiếu xác nhận số dư"
  printf '   - %s\n' "Khớp số dư TK 111 với Biên bản kiểm kê quỹ tiền mặt 31/12; khớp 100% số dư TK 112 với Thư xác nhận/Sao kê ngân hàng tại ngày 31/12."
  printf '   - %s\n' "Gửi Thư xác nhận công nợ phải thu (TK 131), phải trả (TK 331) và đối chiếu Biên bản kiểm kê hàng tồn kho với Sổ chi tiết kho."
  printf '%s\n' "2. Thực hiện đầy đủ các bút toán điều chỉnh cuối năm"
  printf '   - %s\n' "Phân bổ hết chi phí trả trước (TK 242), trích khấu hao TSCĐ (TK 214) và ghi nhận doanh thu nhận trước (TK 3387) đúng kỳ."
  printf '   - %s\n' "Đánh giá lại các khoản mục tiền tệ có gốc ngoại tệ (tiền, phải thu, phải trả, vay) theo tỷ giá giao dịch thực tế cuối năm qua TK 413 và kết chuyển vào TK 515/635."
  printf '%s\n' "3. Tính thuế TNDN hiện hành và kết chuyển xác định kết quả"
  printf '   - %s\n' "Lập nháp Tờ khai 03/TNDN để xác định chi phí thuế TNDN hiện hành (Nợ TK 8211 / Có TK 3334)."
  printf '   - %s\n' "Kết chuyển toàn bộ doanh thu (511, 515, 711) và chi phí (632, 635, 641, 642, 811, 821) sang TK 911 -> TK 4212 (Lợi nhuận sau thuế chưa phân phối năm nay)."
  printf '%s\n' "4. Lập Bộ BCTC và kiểm tra chéo các đẳng thức kế toán"
  printf '   - %s\n' "Lập Bảng cân đối kế toán (B01), Báo cáo KQKD (B02), Báo cáo Lưu chuyển tiền tệ (B03) và Thuyết minh BCTC (B09)."
  printf '   - %s\n' "Kiểm tra các đẳng thức vàng: Tổng Tài sản = Tổng Nguồn vốn; Tiền cuối kỳ trên B03 = Chỉ tiêu Tiền và tương đương tiền trên B01; Lợi nhuận sau thuế trên B02 khớp biến động TK 4212."
  printf '%s\n' "5. Soát xét dấu hiệu rủi ro bất thường trước khi nộp"
  printf '   - %s\n' "Kiểm tra không để xảy ra âm quỹ tiền mặt, âm kho hàng hóa, hoặc dư Có/Nợ bất thường trên các tài khoản không lưỡng tính."
  printf '   - %s\n' "Xuất XML Bộ BCTC nộp qua eTax (kèm file Word/Excel Thuyết minh BCTC) đúng hạn."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Đẳng thức B01: Tổng Tài sản (Mã 270) = Tổng Nguồn vốn (Mã 440)."
  printf '  * %s\n' "Đẳng thức B03: Tiền và tương đương tiền cuối kỳ (Mã 70 trên B03) = Tiền và tương đương tiền (Mã 110 trên B01)."
  printf '  * %s\n' "Đẳng thức B02 vs B01: Lợi nhuận sau thuế năm nay (Mã 60 trên B02) = Lợi nhuận sau thuế chưa phân phối kỳ này (Mã 421b trên B01) nếu chưa tạm chia cổ tức/trích quỹ trong năm."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
