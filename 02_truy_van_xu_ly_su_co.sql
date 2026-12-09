-- TÌNH HUỐNG 1: Tra cứu thông tin bệnh nhân và dịch vụ đang bị kẹt kết quả (JOIN 3 bảng)
SELECT bn.HO_TEN, cd.ID_CD, cd.TEN_DICH_VU, cd.TRANG_THAI_THUC_HIEN
FROM CHI_DINH_DV cd
INNER JOIN HO_SO_KHAM hs ON cd.MA_HS = hs.MA_HS
INNER JOIN BENH_NHAN bn ON hs.MA_BN = bn.MA_BN
WHERE cd.MA_HS = 'HS005'
  AND cd.TRANG_THAI_THUC_HIEN = 0;

-- TÌNH HUỐNG 2: Tìm các hồ sơ khám chưa được xuất hóa đơn (LEFT JOIN bắt lỗi thiếu dữ liệu)
SELECT hs.MA_HS, hs.NGAY_KHAM, hd.MA_HD
FROM HO_SO_KHAM hs
LEFT JOIN HOA_DON hd ON hs.MA_HS = hd.MA_HS
WHERE hd.MA_HD IS NULL;

-- TÌNH HUỐNG 3: Đối soát cuối ngày - Phát hiện hồ sơ bị xuất trùng hóa đơn (GROUP BY & HAVING)
SELECT MA_HS, COUNT(MA_HD) AS SO_LUONG_HD
FROM HOA_DON
GROUP BY MA_HS
HAVING COUNT(MA_HD) >= 2;

-- TÌNH HUỐNG 4: Thống kê tổng doanh thu dịch vụ theo từng hồ sơ khám
SELECT MA_HS, SUM(DON_GIA) AS TONG_TIEN_DV
FROM CHI_DINH_DV
GROUP BY MA_HS
HAVING SUM(DON_GIA) > 100000;

-- TÌNH HUỐNG 5: Quy trình sửa lỗi kẹt trạng thái kết quả an toàn (Kiểm tra trước -> Cập nhật sau)
-- Bước 1: Kiểm tra chính xác bản ghi theo khóa chính
SELECT * FROM CHI_DINH_DV WHERE ID_CD = 508;

-- Bước 2: Cập nhật trạng thái sang đã có kết quả
UPDATE CHI_DINH_DV
SET TRANG_THAI_THUC_HIEN = 1
WHERE ID_CD = 508;
