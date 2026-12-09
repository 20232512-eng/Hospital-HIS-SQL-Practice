# 🏥 Hospital-HIS-SQL-Practice
**Mô phỏng Thiết kế Cơ sở dữ liệu & Thực hành Truy vấn SQL Nghiệp vụ Bệnh viện (HIS - LIS - EMR - PACS)**

## 1. Mục tiêu dự án
Dự án thực hành nhằm rèn luyện tư duy phân tích dữ liệu y tế và kỹ năng viết câu lệnh SQL phục vụ công tác **Triển khai, Vận hành và Xử lý sự cố phần mềm Bệnh viện**.

## 2. Luồng dữ liệu nghiệp vụ mô phỏng
`Tiếp đón bệnh nhân (HIS)` ➔ `Khám & Chỉ định cận lâm sàng (HIS)` ➔ `Thực hiện Xét nghiệm / Chẩn đoán hình ảnh (LIS / PACS)` ➔ `Trả kết quả về Bệnh án điện tử (EMR)` ➔ `Thanh toán viện phí (HIS)`

## 3. Cấu trúc 4 bảng dữ liệu cốt lõi
* **`BENH_NHAN`**: Lưu trữ thông tin hành chính gốc của bệnh nhân (`MA_BN`, `HO_TEN`, `NAM_SINH`, `GIOI_TINH`, `SO_THE_BHYT`).
* **`HO_SO_KHAM`**: Quản lý từng lượt bệnh nhân đến khám (`MA_HS`, `MA_BN`, `NGAY_KHAM`, `MA_KHOA`, `TRANG_THAI`).
* **`CHI_DINH_DV`**: Lưu danh sách dịch vụ cận lâm sàng bác sĩ chỉ định (`ID_CD`, `MA_HS`, `MA_DICH_VU`, `TEN_DICH_VU`, `DON_GIA`, `TRANG_THAI_THUC_HIEN`).
* **`HOA_DON`**: Quản lý thông tin thanh toán viện phí (`MA_HD`, `MA_HS`, `TONG_TIEN`, `TRANG_THAI_TT`).

## 4. Danh sách kịch bản SQL thực hành
* **`01_tao_bang_va_du_lieu_mau.sql`**: Khởi tạo cấu trúc 4 bảng với đầy đủ Khóa chính (Primary Key), Khóa ngoại (Foreign Key) và dữ liệu mẫu.
* **`02_truy_van_xu_ly_su_co.sql`**:
  * Truy vấn đa bảng (`INNER JOIN`, `LEFT JOIN`) phát hiện hồ sơ bị kẹt trạng thái kết quả hoặc thiếu hóa đơn.
  * Thống kê lượt khám theo khoa và đối soát hóa đơn trùng lặp (`GROUP BY`, `HAVING`, `COUNT`, `SUM`).
  * Quy trình cập nhật dữ liệu an toàn (`SELECT` kiểm tra trước ➔ `UPDATE` theo khóa chính) xử lý sự cố vận hành.
