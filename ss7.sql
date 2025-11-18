create database sp;
use sp;
create table san_pham(
san_pham_id int primary key,
san_pham_ten_san_pham varchar(155),
san_pham_danh_muc varchar(100),
san_pham_gia_ban int,
san_pham_so_luong_ton int
);
INSERT INTO san_pham VALUES
(1, 'Laptop Dell XPS 13', 'Laptop', 28000000, 15),
(2, 'iPhone 14 Pro Max', 'Điện thoại', 32000000, 30),
(3, 'Bàn phím cơ Logitech', 'Phụ kiện', 2500000, 50),
(4, 'Laptop MacBook Air M2', 'Laptop', 29500000, 20),
(5, 'Samsung Galaxy S23 Ultra', 'Điện thoại', 26000000, 25),
(6, 'Chuột không dây Fuhlen', 'Phụ kiện', 450000, 100),
(7, 'Tai nghe Sony WH-1000XM5', 'Phụ kiện', 8500000, 40),
(8, 'Laptop HP Envy 15', 'Laptop', 24000000, 18);
SELECT * FROM san_pham 
WHERE gia_ban BETWEEN 20000000 AND 30000000;
SELECT * FROM san_pham 
WHERE ten_san_pham LIKE '%Laptop%';
SELECT COUNT(*) AS so_luong_phu_kien 
FROM san_pham 
WHERE danh_muc = 'Phụ kiện';
SELECT * FROM san_pham 
ORDER BY gia_ban DESC 
LIMIT 3;
SELECT * FROM san_pham 
ORDER BY id;
SELECT * FROM san_pham 
ORDER BY danh_muc, gia_ban DESC;


CREATE TABLE sach (
    id INT PRIMARY KEY,
    tieu_de VARCHAR(255),
    tac_gia VARCHAR(255),
    the_loai VARCHAR(100),
    nam_xuat_ban INT,
    trang_thai VARCHAR(50)
);
INSERT INTO sach VALUES
(1, 'Dế Mèn phiêu lưu ký', 'Tô Hoài', 'Văn học', 1941, 'Có sẵn'),
(2, 'Cho tôi xin một vé đi tuổi thơ', 'Nguyễn Nhật Ánh', 'Văn học', 2008, 'Đã mượn'),
(3, 'Số đỏ', 'Vũ Trọng Phụng', 'Tiểu thuyết', 1936, 'Có sẵn'),
(4, 'Nhà giả kim', 'Paulo Coelho', 'Tiểu thuyết', 1988, 'Có sẵn'),
(5, 'Mắt biếc', 'Nguyễn Nhật Ánh', 'Văn học', 1990, 'Đã mượn'),
(6, 'Trên đường băng', 'Tony Buổi Sáng', 'Kỹ năng sống', 2015, 'Có sẵn'),
(7, 'Đắc nhân tâm', 'Dale Carnegie', 'Kỹ năng sống', 1936, 'Có sẵn');
SELECT * FROM sach 
WHERE tac_gia = 'Nguyễn Nhật Ánh';
SELECT * FROM sach 
WHERE the_loai IN ('Văn học', 'Tiểu thuyết');
SELECT COUNT(*) AS so_sach_da_muon 
FROM sach 
WHERE trang_thai = 'Đã mượn';
SELECT * FROM sach 
ORDER BY nam_xuat_ban ASC 
LIMIT 2;


CREATE TABLE phim (
    id INT PRIMARY KEY,
    tieu_de VARCHAR(255),
    dao_dien VARCHAR(255),
    nam_phat_hanh INT,
    the_loai VARCHAR(100),
    diem_danh_gia DECIMAL(3, 1)
);
INSERT INTO phim VALUES
(1, 'Inception', 'Christopher Nolan', 2010, 'Khoa học viễn tưởng', 8.8),
(2, 'The Dark Knight', 'Christopher Nolan', 2008, 'Hành động', 9.0),
(3, 'Parasite', 'Bong Joon Ho', 2019, 'Tâm lý', 8.5),
(4, 'Mắt Biếc', 'Victor Vũ', 2019, 'Lãng mạn', 7.8),
(5, 'Interstellar', 'Christopher Nolan', 2014, 'Khoa học viễn tưởng', 8.6),
(6, 'Avengers: Endgame', 'Anthony Russo', 2019, 'Hành động', 8.4),
(7, 'Joker', 'Todd Phillips', 2019, 'Tâm lý', 8.4);
SELECT * FROM phim 
WHERE dao_dien = 'Christopher Nolan';
SELECT * FROM phim 
WHERE nam_phat_hanh BETWEEN 2010 AND 2019;
SELECT AVG(diem_danh_gia) AS diem_trung_binh 
FROM phim;
SELECT * FROM phim 
ORDER BY diem_danh_gia DESC 
LIMIT 3;


CREATE TABLE mon_an (
    id INT PRIMARY KEY,
    ten_mon VARCHAR(255),
    danh_muc VARCHAR(100),
    gia_tien INT,
    trang_thai_phuc_vu VARCHAR(50)
);
INSERT INTO mon_an VALUES
(1, 'Phở Bò Tái', 'Món chính', 50000, 'Đang phục vụ'),
(2, 'Cơm Gà Xối Mỡ', 'Món chính', 45000, 'Đang phục vụ'),
(3, 'Gỏi Cuốn Tôm Thịt', 'Khai vị', 30000, 'Đang phục vụ'),
(4, 'Bún Bò Huế', 'Món chính', 55000, 'Tạm ngưng'),
(5, 'Nước Cam Ép', 'Đồ uống', 25000, 'Đang phục vụ'),
(6, 'Chè Hạt Sen', 'Tráng miệng', 20000, 'Đang phục vụ'),
(7, 'Cà Phê Sữa Đá', 'Đồ uống', 22000, 'Đang phục vụ'),
(8, 'Bò Lúc Lắc', 'Món chính', 70000, 'Đang phục vụ');
SELECT * FROM mon_an 
WHERE danh_muc IN ('Món chính', 'Khai vị');
SELECT * FROM mon_an 
WHERE trang_thai_phuc_vu = 'Đang phục vụ' 
ORDER BY gia_tien ASC 
LIMIT 1;
SELECT * FROM mon_an 
WHERE ten_mon LIKE '%Bò%';
SELECT * FROM mon_an 
ORDER BY gia_tien ASC 
LIMIT 3;


