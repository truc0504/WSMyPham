-- ==============================
-- CƠ SỞ DỮ LIỆU: WebMyPham
-- ==============================
create database QLMyPham
USE QLMyPham;

-- ==============================
-- 1. BẢNG ADMIN (quản trị viên)
-- ==============================
CREATE TABLE ADMIN (
    MaAdmin INT IDENTITY(1,1) PRIMARY KEY,
    TenDangNhap NVARCHAR(50) NOT NULL UNIQUE,
    MatKhau NVARCHAR(255) NOT NULL,
    HoTen NVARCHAR(100),
    Email NVARCHAR(100),
    SDT NVARCHAR(20),
    VaiTro NVARCHAR(50) DEFAULT N'Nhân viên',
    TrangThai BIT DEFAULT 1
);

--create table 

-- ==============================
-- 2. BẢNG KHACHHANG
-- ==============================
CREATE TABLE KHACHHANG (
    MaKH INT IDENTITY(1,1) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) UNIQUE,
    MatKhau NVARCHAR(255),
    SDT NVARCHAR(20),
    DiaChi NVARCHAR(255),
    NgayTao DATETIME DEFAULT GETDATE(),
    TrangThai BIT DEFAULT 1
);

-- ==============================
-- 3. BẢNG THUONGHIEU
-- ==============================
CREATE TABLE THUONGHIEU (
    MaTH INT IDENTITY(1,1) PRIMARY KEY,
    TenThuongHieu NVARCHAR(100) NOT NULL,
    MoTa NVARCHAR(500)
);

-- ==============================
-- 4. BẢNG LOAISANPHAM
-- ==============================
/*CREATE TABLE LOAISANPHAM (
    MaLoai INT IDENTITY(1,1) PRIMARY KEY,
    TenLoai NVARCHAR(100) NOT NULL,
    MoTa NVARCHAR(500)
);*/

CREATE TABLE DANHMUC (
    MaDM INT IDENTITY(1,1) PRIMARY KEY,          -- Mã danh mục
    TenDM NVARCHAR(100) NOT NULL,                -- Tên danh mục (VD: "Chăm sóc da", "Làm sạch")
    MaCha INT NULL,                              -- Danh mục cha (NULL nếu là cấp 1)
    MoTa NVARCHAR(255) NULL,                     -- Mô tả thêm nếu cần
    FOREIGN KEY (MaCha) REFERENCES DANHMUC(MaDM) -- Tự liên kết chính nó
);


-- ==============================
-- 5. BẢNG KHUYENMAI
-- ==============================
CREATE TABLE KHUYENMAI (
    MaKM INT IDENTITY(1,1) PRIMARY KEY,
    TenKhuyenMai NVARCHAR(100),
    MoTa NVARCHAR(500),
    PhanTramGiam FLOAT CHECK (PhanTramGiam >= 0 AND PhanTramGiam <= 100),
    NgayBatDau DATE,
    NgayKetThuc DATE,
    TrangThai BIT DEFAULT 1
);

-- ==============================
-- 6. BẢNG SANPHAM
-- ==============================
CREATE TABLE SANPHAM (
    MaSP INT IDENTITY(1,1) PRIMARY KEY,
    TenSP NVARCHAR(200) NOT NULL,
    MoTa NVARCHAR(MAX),
    MaDM INT NOT NULL,
    MaTH INT,
    MaKM INT NULL,
    NgayTao DATETIME DEFAULT GETDATE(),
    TrangThai BIT DEFAULT 1,
    FOREIGN KEY (MaTH) REFERENCES THUONGHIEU(MaTH),
    FOREIGN KEY (MaKM) REFERENCES KHUYENMAI(MaKM),
	FOREIGN KEY (MaDM) REFERENCES DANHMUC(MaDM)
);
/*ALTER TABLE SANPHAM
ADD MaDM INT,
FOREIGN KEY (MaDM) REFERENCES DANHMUC(MaDM);*/


-- ==============================
-- 7. BẢNG CHITIET_SANPHAM (biến thể)
-- ==============================
CREATE TABLE CHITIET_SANPHAM (
    MaCTSP INT IDENTITY(1,1) PRIMARY KEY,
    MaSP INT NOT NULL,
    TenBienThe NVARCHAR(100),     -- Ví dụ: "Màu 03 - Đỏ hồng", "Dung tích 50ml"
    Gia DECIMAL(18,2) NOT NULL,
    GiaKhuyenMai DECIMAL(18,2),
    SoLuongTon INT DEFAULT 0,
    FOREIGN KEY (MaSP) REFERENCES SANPHAM(MaSP)
);

-- ==============================
-- 8. BẢNG HINHANH (ảnh sản phẩm)
-- ==============================
CREATE TABLE HINHANH (
    MaHinh INT IDENTITY(1,1) PRIMARY KEY,
    MaCTSP INT NOT NULL,
    DuongDan NVARCHAR(255),
    FOREIGN KEY (MaCTSP) REFERENCES CHITIET_SANPHAM(MaCTSP)
);

-- ==============================
-- 9. BẢNG GIOHANG
-- ==============================
CREATE TABLE GIOHANG (
    MaGH INT IDENTITY(1,1) PRIMARY KEY,
    MaKH INT NOT NULL,
    NgayCapNhat DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (MaKH) REFERENCES KHACHHANG(MaKH)
);

-- ==============================
-- 10. BẢNG CHITIETGIOHANG
-- ==============================
CREATE TABLE CHITIETGIOHANG (
    MaGH INT,
    MaCTSP INT,
    SoLuong INT CHECK (SoLuong > 0),
    PRIMARY KEY (MaGH, MaCTSP),
    FOREIGN KEY (MaGH) REFERENCES GIOHANG(MaGH),
    FOREIGN KEY (MaCTSP) REFERENCES CHITIET_SANPHAM(MaCTSP)
);

-- ==============================
-- 11. BẢNG DONHANG
-- ==============================
CREATE TABLE DONHANG (
    MaDH INT IDENTITY(1,1) PRIMARY KEY,
    MaKH INT NOT NULL,
    NgayDat DATETIME DEFAULT GETDATE(),
    TongTien DECIMAL(18,2),
    TrangThai NVARCHAR(50) DEFAULT N'Chờ xác nhận',
    FOREIGN KEY (MaKH) REFERENCES KHACHHANG(MaKH)
);

-- ==============================
-- 12. BẢNG CHITIETDONHANG
-- ==============================
CREATE TABLE CHITIETDONHANG (
    MaDH INT,
    MaCTSP INT,
    SoLuong INT CHECK (SoLuong > 0),
    DonGia DECIMAL(18,2),
    PRIMARY KEY (MaDH, MaCTSP),
    FOREIGN KEY (MaDH) REFERENCES DONHANG(MaDH),
    FOREIGN KEY (MaCTSP) REFERENCES CHITIET_SANPHAM(MaCTSP)
);

-- ==============================
-- 13. BẢNG THANHTOAN
-- ==============================
CREATE TABLE THANHTOAN (
    MaTT INT IDENTITY(1,1) PRIMARY KEY,
    MaDH INT NOT NULL,
    PhuongThuc NVARCHAR(50),
    TrangThai NVARCHAR(50) DEFAULT N'Chưa thanh toán',
    NgayThanhToan DATETIME NULL,
    FOREIGN KEY (MaDH) REFERENCES DONHANG(MaDH)
);

-- ==============================
-- 14. BẢNG DANHGIA (review sản phẩm)
-- ==============================
CREATE TABLE DANHGIA (
    MaDG INT IDENTITY(1,1) PRIMARY KEY,
    MaKH INT,
    MaSP INT,
    SoSao INT CHECK (SoSao BETWEEN 1 AND 5),
    NoiDung NVARCHAR(500),
    NgayDanhGia DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (MaKH) REFERENCES KHACHHANG(MaKH),
    FOREIGN KEY (MaSP) REFERENCES SANPHAM(MaSP)
);

-- ==============================
-- 15. BẢNG TINNHAN (chat với AI)
-- ==============================
CREATE TABLE TINNHAN (
    MaTN INT IDENTITY(1,1) PRIMARY KEY,
    MaKH INT,
    NoiDung NVARCHAR(MAX),
    TraLoiAI NVARCHAR(MAX),
    ThoiGian DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (MaKH) REFERENCES KHACHHANG(MaKH)
);
------thêm dữ liệu----------

USE QLMyPham;
GO

-- ============================================
-- 1. ADMIN
-- ============================================
INSERT INTO ADMIN (TenDangNhap, MatKhau, HoTen, Email, SDT, VaiTro)
VALUES
(N'admin', N'123456', N'Nguyễn Gia Huy', N'admin@mypham.vn', '0909000000', N'Quản lý'),
(N'nhanvien1', N'123456', N'Lê Minh Thảo', N'thao@mypham.vn', '0909111222', N'Nhân viên');

-- ============================================
-- 2. KHACHHANG
-- ============================================
INSERT INTO KHACHHANG (HoTen, Email, MatKhau, SDT, DiaChi)
VALUES
(N'Nguyễn Thùy Trâm', N'tram@gmail.com', N'123456', '0987123456', N'Hà Nội'),
(N'Lê Thanh Tùng', N'tung@gmail.com', N'123456', '0978123456', N'Hồ Chí Minh'),
(N'Phạm Minh Anh', N'minh@gmail.com', N'123456', '0938123123', N'Đà Nẵng');

-- ============================================
-- 3. THUONGHIEU
-- ============================================
INSERT INTO THUONGHIEU (TenThuongHieu, MoTa)
VALUES
(N'L''Oreal', N'Thương hiệu mỹ phẩm nổi tiếng từ Pháp.'),
(N'Innisfree', N'Thương hiệu mỹ phẩm thiên nhiên Hàn Quốc.'),
(N'3CE', N'Thương hiệu trang điểm trẻ trung Hàn Quốc.'),
(N'Senka', N'Sữa rửa mặt và chăm sóc da đến từ Nhật Bản.'),
(N'Simple', N'Thương hiệu chăm sóc da dịu nhẹ từ Anh.');

-- ============================================
-- 4. DANHMUC (Cấp 1 & 2)
-- ============================================
INSERT INTO DANHMUC (TenDM, MaCha, MoTa)
VALUES
-- Cấp 1
(N'Chăm sóc da', NULL, N'Sản phẩm làm sạch, dưỡng da, chống nắng'),
(N'Trang điểm', NULL, N'Son, phấn, kem nền, kẻ mắt...'),
(N'Chăm sóc tóc', NULL, N'Dầu gội, dầu xả, dưỡng tóc'),
(N'Chăm sóc cơ thể', NULL, N'Sữa tắm, kem dưỡng, tẩy tế bào chết'),

-- Cấp 2
(N'Làm sạch', 1, N'Tẩy trang, sữa rửa mặt'),
(N'Nước cân bằng', 1, N'Toner giúp cân bằng da'),
(N'Dưỡng ẩm', 1, N'Kem dưỡng, serum dưỡng ẩm'),
(N'Chống nắng', 1, N'Kem chống nắng các loại'),

(N'Trang điểm nền', 2, N'Kem nền, kem lót, che khuyết điểm'),
(N'Trang điểm môi', 2, N'Son thỏi, son kem, son dưỡng');
GO

-- ============================================
-- 5. KHUYENMAI
-- ============================================
INSERT INTO KHUYENMAI (TenKhuyenMai, MoTa, PhanTramGiam, NgayBatDau, NgayKetThuc)
VALUES
(N'Giảm 20% mùa hè', N'Áp dụng cho các sản phẩm chống nắng', 20, '2025-05-01', '2025-08-31'),
(N'Khuyến mãi khai trương', N'Giảm giá toàn bộ sản phẩm', 15, '2025-01-01', '2025-12-31');

-- ============================================
-- 6. SANPHAM
-- ============================================
INSERT INTO SANPHAM (TenSP, MoTa, MaDM, MaTH, MaKM)
VALUES
(N'Sữa rửa mặt Senka Perfect Whip', N'Tạo bọt mịn, làm sạch sâu', 5, 4, NULL),
(N'Nước hoa hồng Simple Toner', N'Cân bằng da, không cồn', 6, 5, NULL),
(N'Son kem lì 3CE Velvet Lip Tint', N'Mịn môi, lâu trôi', 10, 3, NULL),
(N'Kem chống nắng Innisfree SPF50+', N'Chống nắng tốt, không nhờn rít', 8, 2, 1),
(N'Kem dưỡng ẩm L''Oreal Hydra Fresh', N'Cấp ẩm chuyên sâu', 7, 1, 2);

-- ============================================
-- 7. CHITIET_SANPHAM
-- ============================================
INSERT INTO CHITIET_SANPHAM (MaSP, TenBienThe, Gia, GiaKhuyenMai, SoLuongTon)
VALUES
(1, N'Tuýp 100g', 120000, NULL, 50),
(1, N'Tuýp 50g', 70000, NULL, 40),
(2, N'200ml', 180000, NULL, 60),
(3, N'Màu Đỏ Cam', 320000, NULL, 30),
(3, N'Màu Hồng Đất', 320000, NULL, 25),
(4, N'50ml', 250000, 200000, 40),
(5, N'Hũ 50ml', 350000, 297500, 20);
GO

-- ============================================
-- 8. HINHANH
-- ============================================
INSERT INTO HINHANH (MaCTSP, DuongDan)
VALUES
(1, N'/images/products/Cham-soc-da/taytrang/Senka/ddau/dd.jpg'),
(2, N'/images/products/Cham-soc-da/srm/Senka/ddau/dd-50g.jpg'),
(3, N'/images/products/Cham-soc-da/srm/Simple/ddau/1.jpg'),
(4, N'/images/products/Trang-diem/son/3CE/bong/3.jpg'),
(5, N'/images/products/Trang-diem/son/3CE/kem-li/3.jpg'),
(6, N'/images/products/Cham-soc-da/kcn/Innisfree/ddau/1.jpg'),
(7, N'/images/products/Cham-soc-da/srm/L''Oreal/capam/1.jpg');
GO

-- ============================================
-- 9. GIOHANG
-- ============================================
INSERT INTO GIOHANG (MaKH)
VALUES (1), (2);

-- ============================================
-- 10. CHITIETGIOHANG
-- ============================================
INSERT INTO CHITIETGIOHANG (MaGH, MaCTSP, SoLuong)
VALUES
(1, 4, 1),
(1, 6, 1),
(2, 2, 2);
GO

-- ============================================
-- 11. DONHANG
-- ============================================
INSERT INTO DONHANG (MaKH, TongTien, TrangThai)
VALUES
(1, 570000, N'Đang xử lý'),
(2, 80000, N'Hoàn thành');

-- ============================================
-- 12. CHITIETDONHANG
-- ============================================
INSERT INTO CHITIETDONHANG (MaDH, MaCTSP, SoLuong, DonGia)
VALUES
(1, 4, 1, 320000),
(1, 6, 1, 250000),
(2, 2, 2, 40000);
GO

-- ============================================
-- 13. THANHTOAN
-- ============================================
INSERT INTO THANHTOAN (MaDH, PhuongThuc, TrangThai, NgayThanhToan)
VALUES
(1, N'Chuyển khoản', N'Chưa thanh toán', NULL),
(2, N'Thanh toán khi nhận hàng', N'Đã thanh toán', GETDATE());
GO

-- ============================================
-- 14. DANHGIA
-- ============================================
INSERT INTO DANHGIA (MaKH, MaSP, SoSao, NoiDung)
VALUES
(1, 1, 5, N'Sữa rửa mặt tạo bọt mịn, dùng thích lắm!'),
(2, 3, 4, N'Son màu đẹp, hơi khô môi chút.'),
(3, 5, 5, N'Kem dưỡng ẩm rất tốt, mùi dễ chịu.');
GO

-- ============================================
-- 15. TINNHAN (chat AI)
-- ============================================
INSERT INTO TINNHAN (MaKH, NoiDung, TraLoiAI)
VALUES
(1, N'Tư vấn giúp tôi kem chống nắng phù hợp da dầu', 
    N'Bạn nên chọn Innisfree SPF50+ vì nhẹ, kiềm dầu tốt.'),
(2, N'Tôi nên chọn son nào hợp da ngăm?', 
    N'Màu đỏ đất hoặc đỏ cam 3CE sẽ rất hợp.'),
(3, N'Tôi muốn dưỡng ẩm ban đêm', 
    N'Dùng L’Oreal Hydra Fresh, cấp ẩm sâu cho da khô.');
GO

------PHẦN MỞ RỘNG THÊM ----

--PROCEDURE---------


-- Lấy danh sách sản phẩm theo danh mục
CREATE PROCEDURE sp_LaySanPhamTheoDanhMuc
    @MaDM INT
AS
BEGIN
    SELECT sp.MaSP, sp.TenSP, sp.MoTa, ct.Gia, ct.GiaKhuyenMai
    FROM SANPHAM sp
    JOIN CHITIET_SANPHAM ct ON sp.MaSP = ct.MaSP
    WHERE sp.MaDM = @MaDM AND sp.TrangThai = 1;
END
-----------------------------------------
-- Tìm kiếm sản phẩm theo tên
CREATE PROCEDURE sp_TimKiemSanPham
    @TuKhoa NVARCHAR(100)
AS
BEGIN
    SELECT sp.MaSP, sp.TenSP, th.TenThuongHieu, ct.Gia
    FROM SANPHAM sp
    JOIN THUONGHIEU th ON sp.MaTH = th.MaTH
    JOIN CHITIET_SANPHAM ct ON sp.MaSP = ct.MaSP
    WHERE sp.TenSP LIKE N'%' + @TuKhoa + '%';
END

------------------TRIGGER---------------------
CREATE TRIGGER trg_CapNhatSoLuongTonSauKhiDatHang
ON CHITIETDONHANG
AFTER INSERT
AS
BEGIN
    UPDATE ct
    SET ct.SoLuongTon = ct.SoLuongTon - i.SoLuong
    FROM CHITIET_SANPHAM ct
    JOIN inserted i ON ct.MaCTSP = i.MaCTSP;
END

----------------------------------------------
CREATE TRIGGER trg_HoanSoLuongTonKhiHuyDon
ON DONHANG
AFTER UPDATE
AS
BEGIN
    IF EXISTS (SELECT * FROM inserted WHERE TrangThai = N'Đã hủy')
    BEGIN
        UPDATE ct
        SET ct.SoLuongTon = ct.SoLuongTon + ctdh.SoLuong
        FROM CHITIET_SANPHAM ct
        JOIN CHITIETDONHANG ctdh ON ct.MaCTSP = ctdh.MaCTSP
        JOIN inserted dh ON dh.MaDH = ctdh.MaDH
        WHERE dh.TrangThai = N'Đã hủy';
    END
END

-------vIEW-----------
CREATE VIEW vw_SanPhamDayDu AS
SELECT 
    sp.MaSP, sp.TenSP, th.TenThuongHieu, dm.TenDM,
    ct.TenBienThe, ct.Gia, ct.GiaKhuyenMai, h.DuongDan AS HinhAnh
FROM SANPHAM sp
JOIN THUONGHIEU th ON sp.MaTH = th.MaTH
JOIN DANHMUC dm ON sp.MaDM = dm.MaDM
JOIN CHITIET_SANPHAM ct ON sp.MaSP = ct.MaSP
LEFT JOIN HINHANH h ON h.MaCTSP = ct.MaCTSP;

-------FUNCTION-----------------
CREATE FUNCTION fn_TinhGiaSauGiam (@Gia DECIMAL(18,2), @PhanTramGiam FLOAT)
RETURNS DECIMAL(18,2)
AS
BEGIN
    RETURN @Gia * (1 - @PhanTramGiam / 100);
END

