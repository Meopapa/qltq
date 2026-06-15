USE QLTQ;
GO

CREATE TABLE NguoiDung (
    MaNguoiDung INT IDENTITY(1,1) PRIMARY KEY,
    Ten NVARCHAR(100) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
    AnhDaiDien VARCHAR(500),
    MatKhau VARCHAR(255) NOT NULL
);

CREATE TABLE ThoiQuen (
    MaThoiQuen INT IDENTITY(1,1) PRIMARY KEY,
    MaNguoiDung INT NOT NULL,
    TenThoiQuen NVARCHAR(255) NOT NULL,
    Diem INT DEFAULT 0,
    SoLanHoanThanh INT DEFAULT 0,
    
    
    LoaiLap VARCHAR(20) DEFAULT 'DAILY', 
    KhoangCachLap INT DEFAULT 1,          
    NgayTrongTuan VARCHAR(50),          
    NgayKetThucLap DATETIME,            
    
    CONSTRAINT FK_ThoiQuen_NguoiDung FOREIGN KEY (MaNguoiDung) 
        REFERENCES NguoiDung(MaNguoiDung) ON DELETE CASCADE
);

CREATE TABLE Task (
    MaTask INT IDENTITY(1,1) PRIMARY KEY,
    MaThoiQuen INT NOT NULL,
    GhiChu NVARCHAR(MAX),
    ThoiGianBatDau DATETIME,             
    ThoiGianKetThuc DATETIME,            
    TrangThaiHoanThanh BIT DEFAULT 0,   
    ThoiGianNhacNho DATETIME,
    
    CONSTRAINT FK_Task_ThoiQuen FOREIGN KEY (MaThoiQuen) 
        REFERENCES ThoiQuen(MaThoiQuen) ON DELETE CASCADE
);

CREATE TABLE ThongKeNguoiDung (
    MaNguoiDung INT PRIMARY KEY,
    TiLeHoanThanhTrongNgay DECIMAL(5,2) DEFAULT 0.00,
    ThanhTich NVARCHAR(MAX),
    
    CONSTRAINT FK_ThongKeND_NguoiDung FOREIGN KEY (MaNguoiDung) 
        REFERENCES NguoiDung(MaNguoiDung) ON DELETE CASCADE
);

CREATE TABLE ThongKeThoiQuen (
    MaThoiQuen INT PRIMARY KEY,
    Streak INT DEFAULT 0,
    ThoiGianCapNhat DATETIME DEFAULT GETDATE(),
    
    CONSTRAINT FK_ThongKeTQ_ThoiQuen FOREIGN KEY (MaThoiQuen) 
        REFERENCES ThoiQuen(MaThoiQuen) ON DELETE CASCADE
);