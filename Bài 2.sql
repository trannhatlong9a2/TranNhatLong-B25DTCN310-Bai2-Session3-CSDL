
-- 1. TẠO BẢNG
CREATE TABLE SHIPPERS (
    ShipperID INT PRIMARY KEY AUTO_INCREMENT,
    ShipperName VARCHAR(255),
    Phone VARCHAR(20)
);
-- INSERT INTO SHIPPERS (ShipperName, Phone)
-- VALUES ('Giao Hàng Nhanh, '0901234567');
-- Lỗi:
-- Thiếu dấu nháy đơn (') sau "Giao Hàng Nhanh"
-- => SQL hiểu sai chuỗi → báo lỗi cú pháp
-- 3. LỖI 2: THIẾU DỮ LIỆU
INSERT INTO SHIPPERS
VALUES ('Viettel Post');

-- ❌ Lỗi:
-- Không chỉ định cột
-- SQL cố gán:
--   ShipperID = 'Viettel Post' -> sai
--   ShipperName = NULL
--   Phone = NULL
-- => Dữ liệu bị thiếu / lệch cột
-- 4. CODE ĐÚNG
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hàng Nhanh', '0901234567');
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Viettel Post', '0987654321');