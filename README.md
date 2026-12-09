# Hospital-HIS-SQL-Practice

Repo lưu lại các bài tập tự thực hành thiết kế bảng và viết truy vấn SQL mô phỏng nghiệp vụ quản lý bệnh viện (HIS - LIS - EMR - PACS) để chuẩn bị cho kỳ thực tập vị trí Triển khai phần mềm.

## Cấu trúc các bảng chính
Mô phỏng 4 bảng dữ liệu cơ bản trong một lượt khám bệnh:
- `BENH_NHAN`: Thông tin hành chính (Mã BN, họ tên, năm sinh, giới tính, số thẻ BHYT).
- `HO_SO_KHAM`: Lưu từng lần bệnh nhân vào khám (Mã HS, mã BN, ngày khám, khoa khám, trạng thái).
- `CHI_DINH_DV`: Các dịch vụ bác sĩ kê như xét nghiệm, chụp X-quang (ID chỉ định, mã HS, tên dịch vụ, đơn giá, trạng thái thực hiện).
- `HOA_DON`: Thông tin thu viện phí (Mã HĐ, mã HS, tổng tiền, trạng thái thanh toán).

## Nội dung các file trong repo
- `01_tao_bang_va_du_lieu_mau.sql`: Code tạo 4 bảng kèm khóa chính, khóa ngoại và dữ liệu test.
- `02_truy_van_xu_ly_su_co.sql`: Tổng hợp các câu lệnh SQL hay dùng khi hỗ trợ vận hành phần mềm:
  - Dùng `INNER JOIN`, `LEFT JOIN` để tìm bệnh nhân bị kẹt kết quả xét nghiệm hoặc chưa tạo hóa đơn.
  - Dùng `GROUP BY`, `HAVING`, `COUNT`, `SUM` để kiểm tra hóa đơn bị xuất trùng 2 lần và cộng doanh thu cuối ngày.
  - Thực hành quy trình sửa lỗi dữ liệu an toàn (`SELECT` kiểm tra đúng ID trước khi chạy `UPDATE`).
