/* ============================================================
   MEDNEX - SQL Server Database + Stored Procedures
   Theo UML Class Diagram Level 2 (7 class)
   Chay toan bo script trong SQL Server Management Studio (SSMS)
   Script khong xoa bang/du lieu da co.
   ============================================================ */

IF DB_ID(N'MEDNEX') IS NULL
    CREATE DATABASE MEDNEX;
GO
USE MEDNEX;
GO

-- 1. BENH NHAN
IF OBJECT_ID(N'dbo.BenhNhan', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.BenhNhan (
        maBN INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_BenhNhan PRIMARY KEY,
        hoTen NVARCHAR(100) NOT NULL,
        ngaySinh DATE NULL,
        gioiTinh NVARCHAR(10) NULL,
        soDienThoai VARCHAR(15) NULL,
        email VARCHAR(150) NULL,
        diaChi NVARCHAR(255) NULL
    );
END;
GO

-- 2. BAC SI
IF OBJECT_ID(N'dbo.BacSi', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.BacSi (
        maBS INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_BacSi PRIMARY KEY,
        hoTen NVARCHAR(100) NOT NULL,
        chuyenKhoa NVARCHAR(100) NOT NULL,
        soDienThoai VARCHAR(15) NULL,
        email VARCHAR(150) NULL,
        trangThai NVARCHAR(30) NOT NULL CONSTRAINT DF_BacSi_TrangThai DEFAULT N'Hoạt động'
    );
END;
GO

-- 3. NHAN VIEN
IF OBJECT_ID(N'dbo.NhanVien', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.NhanVien (
        maNV INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_NhanVien PRIMARY KEY,
        hoTen NVARCHAR(100) NOT NULL,
        email VARCHAR(150) NULL,
        soDienThoai VARCHAR(15) NULL,
        chucVu NVARCHAR(100) NOT NULL,
        trangThai NVARCHAR(30) NOT NULL CONSTRAINT DF_NhanVien_TrangThai DEFAULT N'Hoạt động'
    );
END;
GO

-- 4. DICH VU
IF OBJECT_ID(N'dbo.DichVu', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.DichVu (
        maDV INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_DichVu PRIMARY KEY,
        tenDV NVARCHAR(150) NOT NULL,
        moTa NVARCHAR(500) NULL,
        donGia DECIMAL(18,2) NOT NULL,
        trangThai NVARCHAR(30) NOT NULL CONSTRAINT DF_DichVu_TrangThai DEFAULT N'Hoạt động',
        CONSTRAINT CK_DichVu_DonGia CHECK (donGia >= 0)
    );
END;
GO

-- 5. LICH KHAM
IF OBJECT_ID(N'dbo.LichKham', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.LichKham (
        maLK INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_LichKham PRIMARY KEY,
        maBN INT NOT NULL,
        maBS INT NOT NULL,
        maNV INT NULL, -- co the chua co nhan vien xu ly
        ngayKham DATE NOT NULL,
        gioKham TIME(0) NOT NULL,
        lyDoKham NVARCHAR(500) NULL,
        trangThai NVARCHAR(30) NOT NULL CONSTRAINT DF_LichKham_TrangThai DEFAULT N'Chờ xác nhận',
        CONSTRAINT FK_LichKham_BenhNhan FOREIGN KEY (maBN) REFERENCES dbo.BenhNhan(maBN),
        CONSTRAINT FK_LichKham_BacSi FOREIGN KEY (maBS) REFERENCES dbo.BacSi(maBS),
        CONSTRAINT FK_LichKham_NhanVien FOREIGN KEY (maNV) REFERENCES dbo.NhanVien(maNV),
        CONSTRAINT CK_LichKham_TrangThai CHECK (trangThai IN
            (N'Chờ xác nhận', N'Đã xác nhận', N'Đã hủy', N'Hoàn thành'))
    );
END;
GO

-- 6. HOA DON: moi lich kham toi da 1 hoa don
IF OBJECT_ID(N'dbo.HoaDon', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.HoaDon (
        maHD INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_HoaDon PRIMARY KEY,
        maLK INT NOT NULL CONSTRAINT UQ_HoaDon_maLK UNIQUE,
        ngayLap DATETIME2(0) NOT NULL CONSTRAINT DF_HoaDon_NgayLap DEFAULT SYSDATETIME(),
        tongTien DECIMAL(18,2) NOT NULL CONSTRAINT DF_HoaDon_TongTien DEFAULT 0,
        trangThaiThanhToan NVARCHAR(30) NOT NULL
            CONSTRAINT DF_HoaDon_ThanhToan DEFAULT N'Chưa thanh toán',
        CONSTRAINT FK_HoaDon_LichKham FOREIGN KEY (maLK) REFERENCES dbo.LichKham(maLK),
        CONSTRAINT CK_HoaDon_TongTien CHECK (tongTien >= 0),
        CONSTRAINT CK_HoaDon_ThanhToan CHECK (trangThaiThanhToan IN
            (N'Chưa thanh toán', N'Đã thanh toán'))
    );
END;
GO

-- 7. CHI TIET HOA DON
IF OBJECT_ID(N'dbo.ChiTietHoaDon', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.ChiTietHoaDon (
        maCTHD INT IDENTITY(1,1) NOT NULL CONSTRAINT PK_ChiTietHoaDon PRIMARY KEY,
        maHD INT NOT NULL,
        maDV INT NOT NULL,
        soLuong INT NOT NULL,
        donGia DECIMAL(18,2) NOT NULL, -- luu gia tai thoi diem lap hoa don
        thanhTien AS (CONVERT(DECIMAL(18,2), soLuong * donGia)) PERSISTED,
        CONSTRAINT FK_ChiTietHoaDon_HoaDon FOREIGN KEY (maHD) REFERENCES dbo.HoaDon(maHD),
        CONSTRAINT FK_ChiTietHoaDon_DichVu FOREIGN KEY (maDV) REFERENCES dbo.DichVu(maDV),
        CONSTRAINT UQ_ChiTietHoaDon_maHD_maDV UNIQUE (maHD, maDV),
        CONSTRAINT CK_ChiTietHoaDon_SoLuong CHECK (soLuong > 0),
        CONSTRAINT CK_ChiTietHoaDon_DonGia CHECK (donGia >= 0)
    );
END;
GO

/* ============================================================
   STORED PROCEDURES
   ============================================================ */

-- 1. Dat lich kham, tra maLK moi
CREATE OR ALTER PROCEDURE dbo.usp_DatLich
    @maBN INT,
    @maBS INT,
    @ngayKham DATE,
    @gioKham TIME(0),
    @lyDoKham NVARCHAR(500) = NULL,
    @maLK INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET @maLK = NULL;

    BEGIN TRY
        BEGIN TRANSACTION;
        IF NOT EXISTS (SELECT 1 FROM dbo.BenhNhan WHERE maBN = @maBN)
            THROW 50001, N'Bệnh nhân không tồn tại.', 1;
        IF NOT EXISTS (SELECT 1 FROM dbo.BacSi WHERE maBS = @maBS AND trangThai = N'Hoạt động')
            THROW 50002, N'Bác sĩ không tồn tại hoặc không hoạt động.', 1;
        IF EXISTS (
            SELECT 1 FROM dbo.LichKham WITH (UPDLOCK, HOLDLOCK)
            WHERE maBS = @maBS AND ngayKham = @ngayKham AND gioKham = @gioKham
              AND trangThai <> N'Đã hủy'
        )
            THROW 50003, N'Bác sĩ đã có lịch khám vào thời gian này.', 1;

        INSERT INTO dbo.LichKham (maBN, maBS, ngayKham, gioKham, lyDoKham)
        VALUES (@maBN, @maBS, @ngayKham, @gioKham, @lyDoKham);
        SET @maLK = CONVERT(INT, SCOPE_IDENTITY());
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

-- 2. Nhan vien xac nhan lich kham
CREATE OR ALTER PROCEDURE dbo.usp_XacNhanLichKham
    @maLK INT,
    @maNV INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.NhanVien WHERE maNV = @maNV AND trangThai = N'Hoạt động')
        THROW 50004, N'Nhân viên không tồn tại hoặc không hoạt động.', 1;

    UPDATE dbo.LichKham
    SET maNV = @maNV, trangThai = N'Đã xác nhận'
    WHERE maLK = @maLK AND trangThai = N'Chờ xác nhận';

    IF @@ROWCOUNT = 0
        THROW 50005, N'Lịch khám không tồn tại hoặc không ở trạng thái chờ xác nhận.', 1;
END;
GO

-- 3. Huy lich kham (khong duoc huy neu da co hoa don)
CREATE OR ALTER PROCEDURE dbo.usp_HuyLich
    @maLK INT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRY
        BEGIN TRANSACTION;
        IF EXISTS (SELECT 1 FROM dbo.HoaDon WITH (UPDLOCK, HOLDLOCK) WHERE maLK = @maLK)
            THROW 50006, N'Không thể hủy lịch khám đã có hóa đơn.', 1;

        UPDATE dbo.LichKham
        SET trangThai = N'Đã hủy'
        WHERE maLK = @maLK AND trangThai IN (N'Chờ xác nhận', N'Đã xác nhận');
        IF @@ROWCOUNT = 0
            THROW 50007, N'Lịch khám không tồn tại hoặc không thể hủy.', 1;
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

-- 4. Doi ngay gio kham
CREATE OR ALTER PROCEDURE dbo.usp_DoiLich
    @maLK INT,
    @ngayKham DATE,
    @gioKham TIME(0)
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    BEGIN TRY
        BEGIN TRANSACTION;
        DECLARE @maBS INT;
        SELECT @maBS = maBS FROM dbo.LichKham WITH (UPDLOCK, HOLDLOCK)
        WHERE maLK = @maLK AND trangThai IN (N'Chờ xác nhận', N'Đã xác nhận');
        IF @maBS IS NULL
            THROW 50008, N'Lịch khám không tồn tại hoặc không thể đổi.', 1;
        IF EXISTS (SELECT 1 FROM dbo.HoaDon WHERE maLK = @maLK)
            THROW 50009, N'Lịch khám đã có hóa đơn nên không thể đổi.', 1;
        IF EXISTS (
            SELECT 1 FROM dbo.LichKham WITH (UPDLOCK, HOLDLOCK)
            WHERE maBS = @maBS AND ngayKham = @ngayKham AND gioKham = @gioKham
              AND trangThai <> N'Đã hủy' AND maLK <> @maLK
        )
            THROW 50010, N'Khung giờ mới đã có lịch khám.', 1;

        UPDATE dbo.LichKham
        SET ngayKham = @ngayKham, gioKham = @gioKham, trangThai = N'Chờ xác nhận', maNV = NULL
        WHERE maLK = @maLK;
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

-- 5. Danh dau hoan thanh kham
CREATE OR ALTER PROCEDURE dbo.usp_HoanThanhLichKham
    @maLK INT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.LichKham SET trangThai = N'Hoàn thành'
    WHERE maLK = @maLK AND trangThai = N'Đã xác nhận';
    IF @@ROWCOUNT = 0
        THROW 50011, N'Chỉ lịch đã xác nhận mới được hoàn thành.', 1;
END;
GO

-- 6. Tao hoa don cho lich da xac nhan/hoan thanh
CREATE OR ALTER PROCEDURE dbo.usp_TaoHoaDon
    @maLK INT,
    @maHD INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    SET @maHD = NULL;
    IF NOT EXISTS (SELECT 1 FROM dbo.LichKham
                   WHERE maLK = @maLK AND trangThai IN (N'Đã xác nhận', N'Hoàn thành'))
        THROW 50012, N'Lịch khám chưa được xác nhận hoặc không tồn tại.', 1;
    IF EXISTS (SELECT 1 FROM dbo.HoaDon WHERE maLK = @maLK)
        THROW 50013, N'Lịch khám đã có hóa đơn.', 1;

    INSERT INTO dbo.HoaDon (maLK) VALUES (@maLK);
    SET @maHD = CONVERT(INT, SCOPE_IDENTITY());
END;
GO

-- 7. Them dich vu vao hoa don (tu lay gia, tinh lai tong)
CREATE OR ALTER PROCEDURE dbo.usp_ThemDichVuVaoHoaDon
    @maHD INT,
    @maDV INT,
    @soLuong INT = 1
AS
BEGIN
    SET NOCOUNT ON;
    SET XACT_ABORT ON;
    IF @soLuong IS NULL OR @soLuong <= 0
        THROW 50014, N'Số lượng phải lớn hơn 0.', 1;

    BEGIN TRY
        BEGIN TRANSACTION;
        IF NOT EXISTS (SELECT 1 FROM dbo.HoaDon WITH (UPDLOCK, HOLDLOCK)
                       WHERE maHD = @maHD AND trangThaiThanhToan = N'Chưa thanh toán')
            THROW 50015, N'Hóa đơn không tồn tại hoặc đã thanh toán.', 1;

        DECLARE @donGia DECIMAL(18,2);
        SELECT @donGia = donGia FROM dbo.DichVu
        WHERE maDV = @maDV AND trangThai = N'Hoạt động';
        IF @donGia IS NULL
            THROW 50016, N'Dịch vụ không tồn tại hoặc không hoạt động.', 1;

        IF EXISTS (SELECT 1 FROM dbo.ChiTietHoaDon WHERE maHD = @maHD AND maDV = @maDV)
            UPDATE dbo.ChiTietHoaDon
            SET soLuong = soLuong + @soLuong
            WHERE maHD = @maHD AND maDV = @maDV;
        ELSE
            INSERT INTO dbo.ChiTietHoaDon (maHD, maDV, soLuong, donGia)
            VALUES (@maHD, @maDV, @soLuong, @donGia);

        UPDATE dbo.HoaDon
        SET tongTien = (SELECT COALESCE(SUM(thanhTien), 0)
                        FROM dbo.ChiTietHoaDon WHERE maHD = @maHD)
        WHERE maHD = @maHD;
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
        THROW;
    END CATCH;
END;
GO

-- 8. Tinh / dong bo lai tong tien hoa don
CREATE OR ALTER PROCEDURE dbo.usp_TinhTongTien
    @maHD INT
AS
BEGIN
    SET NOCOUNT ON;
    IF NOT EXISTS (SELECT 1 FROM dbo.HoaDon WHERE maHD = @maHD)
        THROW 50017, N'Hóa đơn không tồn tại.', 1;

    UPDATE dbo.HoaDon
    SET tongTien = (SELECT COALESCE(SUM(thanhTien), 0)
                    FROM dbo.ChiTietHoaDon WHERE maHD = @maHD)
    WHERE maHD = @maHD AND trangThaiThanhToan = N'Chưa thanh toán';

    SELECT maHD, tongTien FROM dbo.HoaDon WHERE maHD = @maHD;
END;
GO

-- 9. Cap nhat thanh toan hoa don
CREATE OR ALTER PROCEDURE dbo.usp_CapNhatThanhToan
    @maHD INT,
    @trangThai NVARCHAR(30)
AS
BEGIN
    SET NOCOUNT ON;
    IF @trangThai NOT IN (N'Chưa thanh toán', N'Đã thanh toán') OR @trangThai IS NULL
        THROW 50018, N'Trạng thái thanh toán không hợp lệ.', 1;
    IF @trangThai = N'Đã thanh toán' AND NOT EXISTS
        (SELECT 1 FROM dbo.ChiTietHoaDon WHERE maHD = @maHD)
        THROW 50019, N'Hóa đơn chưa có dịch vụ.', 1;

    UPDATE dbo.HoaDon SET trangThaiThanhToan = @trangThai
    WHERE maHD = @maHD AND trangThaiThanhToan = N'Chưa thanh toán';
    IF @@ROWCOUNT = 0
        THROW 50020, N'Hóa đơn không tồn tại hoặc đã thanh toán.', 1;
END;
GO

-- 10. Cap nhat don gia dich vu (khong doi gia hoa don cu)
CREATE OR ALTER PROCEDURE dbo.usp_CapNhatGiaDichVu
    @maDV INT,
    @gia DECIMAL(18,2)
AS
BEGIN
    SET NOCOUNT ON;
    IF @gia IS NULL OR @gia < 0
        THROW 50021, N'Đơn giá không hợp lệ.', 1;
    UPDATE dbo.DichVu SET donGia = @gia WHERE maDV = @maDV;
    IF @@ROWCOUNT = 0
        THROW 50022, N'Dịch vụ không tồn tại.', 1;
END;
GO

/* ============================================================
   DU LIEU MAU + HUONG DAN THU NGHIEM (DA COMMENT)
   Bo dau -- o cac lenh duoi de thu nghiem.
   KHONG chay lai INSERT nhieu lan neu khong muon du lieu trung.
   ============================================================

INSERT INTO dbo.BenhNhan (hoTen, ngaySinh, gioiTinh, soDienThoai, email, diaChi)
VALUES (N'Nguyễn Văn An', '2000-05-10', N'Nam', '0901234567', 'an@example.com', N'TP. Hồ Chí Minh');

INSERT INTO dbo.BacSi (hoTen, chuyenKhoa, soDienThoai, email)
VALUES (N'Trần Minh Hà', N'Nội tổng quát', '0912345678', 'ha@example.com');

INSERT INTO dbo.NhanVien (hoTen, email, soDienThoai, chucVu)
VALUES (N'Lê Thu Mai', 'mai@example.com', '0987654321', N'Điều phối');

INSERT INTO dbo.DichVu (tenDV, moTa, donGia)
VALUES (N'Khám tổng quát', N'Khám sức khỏe tổng quát', 200000),
       (N'Xét nghiệm máu', N'Xét nghiệm cơ bản', 150000);

DECLARE @maLK INT;
EXEC dbo.usp_DatLich @maBN = 1, @maBS = 1,
     @ngayKham = '2026-12-01', @gioKham = '09:00',
     @lyDoKham = N'Khám sức khỏe', @maLK = @maLK OUTPUT;
SELECT @maLK AS MaLichKhamMoi;

EXEC dbo.usp_XacNhanLichKham @maLK = 1, @maNV = 1;

DECLARE @maHD INT;
EXEC dbo.usp_TaoHoaDon @maLK = 1, @maHD = @maHD OUTPUT;
SELECT @maHD AS MaHoaDonMoi;

EXEC dbo.usp_ThemDichVuVaoHoaDon @maHD = 1, @maDV = 1, @soLuong = 1;
EXEC dbo.usp_ThemDichVuVaoHoaDon @maHD = 1, @maDV = 2, @soLuong = 1;
EXEC dbo.usp_TinhTongTien @maHD = 1;
EXEC dbo.usp_CapNhatThanhToan @maHD = 1, @trangThai = N'Đã thanh toán';

SELECT * FROM dbo.LichKham;
SELECT * FROM dbo.HoaDon;
SELECT * FROM dbo.ChiTietHoaDon;
*/



/* 8. TAI KHOAN: đăng ký BENH_NHAN, quản trị ADMIN (chỉ cấp quyền thủ công) */
IF OBJECT_ID(N'dbo.TaiKhoan', N'U') IS NULL
BEGIN
 CREATE TABLE dbo.TaiKhoan (
   maTK INT IDENTITY(1,1) PRIMARY KEY,
   hoTen NVARCHAR(100) NOT NULL,
   email VARCHAR(150) NOT NULL,
   matKhauHash VARCHAR(255) NOT NULL,
   vaiTro VARCHAR(20) NOT NULL CONSTRAINT DF_TaiKhoan_VaiTro DEFAULT 'BENH_NHAN',
   maBN INT NULL,
   trangThai NVARCHAR(30) NOT NULL CONSTRAINT DF_TaiKhoan_TrangThai DEFAULT N'Hoạt động',
   ngayTao DATETIME2 NOT NULL CONSTRAINT DF_TaiKhoan_NgayTao DEFAULT SYSDATETIME(),
   CONSTRAINT UQ_TaiKhoan_Email UNIQUE(email),
   CONSTRAINT UQ_TaiKhoan_BenhNhan UNIQUE(maBN),
   CONSTRAINT FK_TaiKhoan_BenhNhan FOREIGN KEY(maBN) REFERENCES dbo.BenhNhan(maBN),
   CONSTRAINT CK_TaiKhoan_VaiTro CHECK (vaiTro IN ('BENH_NHAN','ADMIN')),
   CONSTRAINT CK_TaiKhoan_TrangThai CHECK (trangThai IN (N'Hoạt động', N'Khóa'))
 );
END;
GO

-- Phần quản lý thuốc từ project cũ, đưa về chung database MEDNEX:
/* MEDNEX - SQL Server schema
   Run this script in SQL Server Management Studio.
*/
USE MEDNEX;
GO
IF OBJECT_ID('dbo.Medicines','U') IS NULL
BEGIN
 CREATE TABLE dbo.Medicines(
  id INT IDENTITY(1,1) PRIMARY KEY,
  code NVARCHAR(30) NOT NULL UNIQUE,
  name NVARCHAR(180) NOT NULL,
  category NVARCHAR(100) NOT NULL,
  manufacturer NVARCHAR(150) NOT NULL,
  unit NVARCHAR(30) NOT NULL,
  quantity INT NOT NULL CONSTRAINT DF_Medicines_quantity DEFAULT 0,
  min_stock INT NOT NULL CONSTRAINT DF_Medicines_min_stock DEFAULT 10,
  purchase_price DECIMAL(18,2) NOT NULL,
  sale_price DECIMAL(18,2) NOT NULL,
  expiry_date DATE NULL,
  status NVARCHAR(20) NOT NULL CONSTRAINT DF_Medicines_status DEFAULT 'ACTIVE',
  created_at DATETIME2 NOT NULL CONSTRAINT DF_Medicines_created DEFAULT SYSDATETIME()
 );
END;
GO
IF OBJECT_ID('dbo.Sales','U') IS NULL
BEGIN
 CREATE TABLE dbo.Sales(
  id BIGINT IDENTITY(1,1) PRIMARY KEY,
  medicine_id INT NOT NULL,
  quantity INT NOT NULL,
  unit_price DECIMAL(18,2) NOT NULL,
  total_amount DECIMAL(18,2) NOT NULL,
  sold_at DATETIME2 NOT NULL,
  CONSTRAINT FK_Sales_Medicines FOREIGN KEY(medicine_id) REFERENCES dbo.Medicines(id)
 );
END;
GO
IF NOT EXISTS(SELECT 1 FROM dbo.Medicines)
BEGIN
 INSERT INTO dbo.Medicines(code,name,category,manufacturer,unit,quantity,min_stock,purchase_price,sale_price,expiry_date) VALUES
 (N'MED001',N'Paracetamol 500mg',N'Giảm đau - hạ sốt',N'DHG Pharma',N'Hộp',240,30,12000,25000,'2027-08-18'),
 (N'MED002',N'Amoxicillin 500mg',N'Kháng sinh',N'Imexpharm',N'Hộp',18,25,55000,85000,'2027-03-12'),
 (N'MED003',N'Vitamin C 1000mg',N'Vitamin',N'DHG Pharma',N'Tuýp',156,20,26000,42000,'2027-11-20'),
 (N'MED004',N'Oresol',N'Bù điện giải',N'Bidiphar',N'Hộp',8,20,9000,18000,'2027-01-15'),
 (N'MED005',N'Loratadin 10mg',N'Chống dị ứng',N'Pymepharco',N'Hộp',92,20,18000,32000,'2027-09-04'),
 (N'MED006',N'Cefixim 200mg',N'Kháng sinh',N'Traphaco',N'Hộp',64,15,68000,96000,'2026-12-28'),
 (N'MED007',N'Natri Clorid 0,9%',N'Dung dịch',N'Pharmedic',N'Chai',195,30,7000,12000,'2027-10-10');
END;
GO
