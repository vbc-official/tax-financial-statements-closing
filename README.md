# Quy trình khóa sổ cuối năm và lập Bộ Báo cáo tài chính hoàn chỉnh

> **Nhóm chuyên môn:** Thuế & Kế toán Doanh nghiệp 2026 | **Kho độc lập:** `vbc-official/tax-financial-statements-closing` | **Giấy phép:** MIT

Checklist và quy trình 6 bước khóa sổ kế toán cuối năm tài chính, kiểm tra chéo 15 chỉ tiêu cân đối giữa Bảng cân đối kế toán, Báo cáo KQKD, Lưu chuyển tiền tệ và Thuyết minh BCTC trước khi nộp cho cơ quan thuế.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Quy trình khóa sổ cuối năm và lập Bộ Báo cáo tài chính hoàn chỉnh** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Kết thúc năm tài chính cần thực hiện toàn bộ bút toán khóa sổ, kiểm kê, đánh giá lại tỷ giá và lập Bộ BCTC hoàn chỉnh.
- Kiểm tra tính nhất quán, cân đối và hợp lý của số liệu BCTC trước khi kiểm toán hoặc nộp qua eTax (hạn chậm nhất ngày cuối tháng thứ 3).
- Đối chiếu số liệu giữa Bộ BCTC và các Tờ khai quyết toán thuế (03/TNDN, 05/QTT-TNCN, 01/GTGT).

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `tax-financial-statements-closing` để thực hiện: Quy trình khóa sổ cuối năm và lập Bộ Báo cáo tài chính hoàn chỉnh."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Quy trình khóa sổ cuối năm và lập Bộ Báo cáo tài chính hoàn chỉnh."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Quy trình khóa sổ cuối năm và lập Bộ Báo cáo tài chính hoàn chỉnh."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Thông tư 99/2025/TT-BTC (áp dụng từ 01/01/2026) hoặc Thông tư 133/2016/TT-BTC (cho DNNVV) về hệ thống BCTC năm.
- Luật Kế toán 88/2015/QH13 và các Chuẩn mực kế toán Việt Nam (VAS 01, VAS 10, VAS 14, VAS 17, VAS 24).
- Luật Quản lý thuế 108/2025/QH15 về thời hạn nộp BCTC năm kèm Tờ khai quyết toán thuế TNDN.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Bảng cân đối tài khoản năm** | Số liệu phát sinh Nợ/Có và số dư cuối kỳ của toàn bộ tài khoản từ đầu 1 đến đầu 9. |
| **Biên bản kiểm kê cuối năm** | Kiểm kê quỹ tiền mặt (TK 111), xác nhận số dư ngân hàng (TK 112), kiểm kê hàng tồn kho (TK 15x), TSCĐ (TK 211) và đối chiếu công nợ (TK 131, 331). |
| **Bút toán điều chỉnh cuối kỳ** | Phân bổ 242, khấu hao 214, trích lập dự phòng, đánh giá lại chênh lệch tỷ giá cuối năm (TK 413). |
| **Số liệu thuế quyết toán** | Số thuế TNDN phải nộp (TK 3334), thuế TNCN (TK 3335) và thuế GTGT (TK 133/3331). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Bảng cân đối tài khoản năm": "<Số liệu phát sinh Nợ/Có và số dư cuối kỳ của toà>",
  "Biên bản kiểm kê cuối năm": "<Kiểm kê quỹ tiền mặt (TK 111), xác nhận số dư ng>",
  "Bút toán điều chỉnh cuối kỳ": "<Phân bổ 242, khấu hao 214, trích lập dự phòng, đ>",
  "Số liệu thuế quyết toán": "<Số thuế TNDN phải nộp (TK 3334), thuế TNCN (TK 3>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm kê thực tế và đối chiếu xác nhận số dư
  - Khớp số dư TK 111 với Biên bản kiểm kê quỹ tiền mặt 31/12; khớp 100% số dư TK 112 với Thư xác nhận/Sao kê ngân hàng tại ngày 31/12.
  - Gửi Thư xác nhận công nợ phải thu (TK 131), phải trả (TK 331) và đối chiếu Biên bản kiểm kê hàng tồn kho với Sổ chi tiết kho.

### Bước 2: Thực hiện đầy đủ các bút toán điều chỉnh cuối năm
  - Phân bổ hết chi phí trả trước (TK 242), trích khấu hao TSCĐ (TK 214) và ghi nhận doanh thu nhận trước (TK 3387) đúng kỳ.
  - Đánh giá lại các khoản mục tiền tệ có gốc ngoại tệ (tiền, phải thu, phải trả, vay) theo tỷ giá giao dịch thực tế cuối năm qua TK 413 và kết chuyển vào TK 515/635.

### Bước 3: Tính thuế TNDN hiện hành và kết chuyển xác định kết quả
  - Lập nháp Tờ khai 03/TNDN để xác định chi phí thuế TNDN hiện hành (Nợ TK 8211 / Có TK 3334).
  - Kết chuyển toàn bộ doanh thu (511, 515, 711) và chi phí (632, 635, 641, 642, 811, 821) sang TK 911 -> TK 4212 (Lợi nhuận sau thuế chưa phân phối năm nay).

### Bước 4: Lập Bộ BCTC và kiểm tra chéo các đẳng thức kế toán
  - Lập Bảng cân đối kế toán (B01), Báo cáo KQKD (B02), Báo cáo Lưu chuyển tiền tệ (B03) và Thuyết minh BCTC (B09).
  - Kiểm tra các đẳng thức vàng: Tổng Tài sản = Tổng Nguồn vốn; Tiền cuối kỳ trên B03 = Chỉ tiêu Tiền và tương đương tiền trên B01; Lợi nhuận sau thuế trên B02 khớp biến động TK 4212.

### Bước 5: Soát xét dấu hiệu rủi ro bất thường trước khi nộp
  - Kiểm tra không để xảy ra âm quỹ tiền mặt, âm kho hàng hóa, hoặc dư Có/Nợ bất thường trên các tài khoản không lưỡng tính.
  - Xuất XML Bộ BCTC nộp qua eTax (kèm file Word/Excel Thuyết minh BCTC) đúng hạn.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Đẳng thức B01: Tổng Tài sản (Mã 270) = Tổng Nguồn vốn (Mã 440).
- Đẳng thức B03: Tiền và tương đương tiền cuối kỳ (Mã 70 trên B03) = Tiền và tương đương tiền (Mã 110 trên B01).
- Đẳng thức B02 vs B01: Lợi nhuận sau thuế năm nay (Mã 60 trên B02) = Lợi nhuận sau thuế chưa phân phối kỳ này (Mã 421b trên B01) nếu chưa tạm chia cổ tức/trích quỹ trong năm.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Báo cáo Lưu chuyển tiền tệ (B03) bị lệch với chỉ tiêu Tiền (Mã 110) trên Bảng cân đối kế toán do bù trừ sai luồng tiền hoặc quên loại trừ ảnh hưởng tỷ giá (Mã 61).
- [!] Quên đánh giá lại các khoản mục có gốc ngoại tệ tại ngày 31/12 (hoặc quên tách riêng phần lãi/lỗ tỷ giá chưa thực hiện của tiền/phải thu khi tính thuế TNDN).
- [!] Tồn tại tình trạng quỹ tiền mặt ảo quá lớn (hàng tỷ đồng) trong khi doanh nghiệp vẫn đi vay ngân hàng trả lãi.

### Checklist đầu ra bắt buộc
- [ ] Bộ BCTC hoàn chỉnh (B01, B02, B03, B09 và Bảng cân đối tài khoản).
- [ ] Bộ Biên bản kiểm kê quỹ, sao kê ngân hàng 31/12, kiểm kê kho và thư xác nhận công nợ.
- [ ] Bảng kiểm tra chéo 15 chỉ tiêu cân đối giữa BCTC và các Tờ khai thuế năm.
- [ ] Thông báo tiếp nhận hồ sơ BCTC điện tử thành công từ Tổng cục Thuế.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/tax-financial-statements-closing.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\tax-financial-statements-closing` (Windows) hoặc `~/.gemini/config/plugins/tax-financial-statements-closing` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/tax-financial-statements-closing/` vào `.agents/skills/tax-financial-statements-closing` hoặc `.claude/skills/tax-financial-statements-closing`.

### Cấu trúc tệp trong Repository
```text
tax-financial-statements-closing/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/tax-financial-statements-closing/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
