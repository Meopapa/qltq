USE QLTQ;

GO

CREATE OR ALTER TRIGGER trg_UpdateTaskStats
ON Task
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF UPDATE(TrangThaiHoanThanh)
    BEGIN
        UPDATE ThoiQuen
        SET SoLanHoanThanh = SoLanHoanThanh + 1
        FROM ThoiQuen t
        JOIN inserted i ON t.MaThoiQuen = i.MaThoiQuen
        JOIN deleted d ON i.MaTask = d.MaTask
        WHERE i.TrangThaiHoanThanh = 1 AND d.TrangThaiHoanThanh = 0;

        UPDATE ThongKeThoiQuen
        SET Streak = Streak + 1,
            ThoiGianCapNhat = GETDATE()
        FROM ThongKeThoiQuen tk
        JOIN inserted i ON tk.MaThoiQuen = i.MaThoiQuen
        JOIN deleted d ON i.MaTask = d.MaTask
        WHERE i.TrangThaiHoanThanh = 1 AND d.TrangThaiHoanThanh = 0;

        WITH UserRealtimeStats AS (
            SELECT 
                t.MaNguoiDung,
                COUNT(CASE WHEN tk.TrangThaiHoanThanh = 1 THEN 1 END) * 100.0 / COUNT(*) AS NewRate
            FROM Task tk
            JOIN ThoiQuen t ON tk.MaThoiQuen = t.MaThoiQuen
            WHERE CONVERT(DATE, tk.ThoiGianBatDau) = CONVERT(DATE, GETDATE())
            GROUP BY t.MaNguoiDung
        )
        UPDATE ThongKeNguoiDung
        SET TiLeHoanThanhTrongNgay = s.NewRate
        FROM ThongKeNguoiDung tknd
        JOIN UserRealtimeStats s ON tknd.MaNguoiDung = s.MaNguoiDung;
    END
END;
GO