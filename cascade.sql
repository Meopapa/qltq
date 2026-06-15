USE QLTQ;
GO

IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_ThoiQuen_NguoiDung')
    ALTER TABLE ThoiQuen DROP CONSTRAINT FK_ThoiQuen_NguoiDung;
ALTER TABLE ThoiQuen ADD CONSTRAINT FK_ThoiQuen_NguoiDung 
    FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung) ON DELETE CASCADE;

IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_Task_ThoiQuen')
    ALTER TABLE Task DROP CONSTRAINT FK_Task_ThoiQuen;
ALTER TABLE Task ADD CONSTRAINT FK_Task_ThoiQuen 
    FOREIGN KEY (MaThoiQuen) REFERENCES ThoiQuen(MaThoiQuen) ON DELETE CASCADE;

IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_ThongKeND_NguoiDung')
    ALTER TABLE ThongKeNguoiDung DROP CONSTRAINT FK_ThongKeND_NguoiDung;
ALTER TABLE ThongKeNguoiDung ADD CONSTRAINT FK_ThongKeND_NguoiDung 
    FOREIGN KEY (MaNguoiDung) REFERENCES NguoiDung(MaNguoiDung) ON DELETE CASCADE;

IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_ThongKeTQ_ThoiQuen')
    ALTER TABLE ThongKeThoiQuen DROP CONSTRAINT FK_ThongKeTQ_ThoiQuen;
ALTER TABLE ThongKeThoiQuen ADD CONSTRAINT FK_ThongKeTQ_ThoiQuen 
    FOREIGN KEY (MaThoiQuen) REFERENCES ThoiQuen(MaThoiQuen) ON DELETE CASCADE;
GO