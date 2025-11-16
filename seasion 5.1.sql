create database BTTH_ss5;
use BTTH_ss5;

CREATE TABLE KhachHang (
    CustomerID INT PRIMARY KEY,
    HoTen VARCHAR(255),
    Email VARCHAR(255),
    NgayDangKy DATE,
    ThanhPho VARCHAR(100),
    TrangThai VARCHAR(50)  -- 'Hoạt động', 'Không hoạt động', 'Tiềm năng'
);


INSERT INTO KhachHang (CustomerID, HoTen, Email, NgayDangKy, ThanhPho, TrangThai) VALUES
(1, 'Nguyễn Văn An', 'an.nguyen@email.com', '2023-01-15', 'Hồ Chí Minh', 'Hoạt động'),
(2, 'Trần Thị Ba', 'ba.tran@email.com', '2023-02-20', 'Hà Nội', 'Hoạt động'),
(3, 'Lê Văn Cường', 'cường.le@email.com', '2023-02-25', 'Đà Nẵng', 'Không hoạt động'),
(4, 'Phạm Thị Dung', 'dung.pham@email.com', '2023-03-10', 'Hà Nội', 'Tiềm năng'),
(5, 'Hoàng Văn Em', 'em.hoang@email.com', '2023-04-01', 'Hồ Chí Minh', 'Hoạt động');

INSERT INTO KhachHang (CustomerID, HoTen, Email, NgayDangKy, ThanhPho, TrangThai)
VALUES (6, 'Lý Thị Giang', 'giang.ly@email.com', '2023-05-20', 'Cần Thơ', 'Tiềm năng');

SELECT HoTen, Email
FROM KhachHang;

SELECT DISTINCT ThanhPho
FROM KhachHang;

SELECT *
FROM KhachHang
ORDER BY NgayDangKy DESC;

SELECT *
FROM KhachHang
WHERE ThanhPho = 'Hà Nội';

SELECT *
FROM KhachHang
WHERE ThanhPho = 'Hồ Chí Minh' AND TrangThai = 'Hoạt động';

UPDATE KhachHang
SET TrangThai = 'Đang hoạt động'
WHERE CustomerID = 3;

SELECT CustomerID, HoTen, TrangThai
FROM KhachHang
WHERE CustomerID = 3;

DELETE FROM KhachHang
WHERE CustomerID = 4;

SELECT * FROM KhachHang ORDER BY CustomerID;