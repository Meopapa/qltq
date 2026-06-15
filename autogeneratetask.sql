USE QLTQ;
GO

CREATE OR ALTER PROCEDURE sp_GenerateTasks
    @DaysAhead INT = 7
AS
BEGIN
    SET NOCOUNT ON;
    SET DATEFIRST 1;

    DECLARE @CurrentDate DATETIME = CONVERT(DATE, GETDATE());
    DECLARE @EndDate DATETIME = DATEADD(DAY, @DaysAhead, @CurrentDate);
    DECLARE @TargetDate DATETIME = @CurrentDate;

    WHILE @TargetDate <= @EndDate
    BEGIN
        DECLARE @DayOfWeekStr VARCHAR(2) = 
            CASE DATEPART(WEEKDAY, @TargetDate)
                WHEN 1 THEN 'MO' WHEN 2 THEN 'TU' WHEN 3 THEN 'WE' 
                WHEN 4 THEN 'TH' WHEN 5 THEN 'FR' WHEN 6 THEN 'SA' WHEN 7 THEN 'SU'
            END;

        INSERT INTO Task (MaThoiQuen, ThoiGianBatDau, ThoiGianKetThuc, TrangThaiHoanThanh)
        SELECT 
            t.MaThoiQuen,
            @TargetDate,
            DATEADD(DAY, 1, @TargetDate),
            0
        FROM ThoiQuen t
        WHERE t.LoaiLap = 'DAILY'
          AND (t.NgayKetThucLap IS NULL OR t.NgayKetThucLap >= @TargetDate)
      
          AND NOT EXISTS (
              SELECT 1 FROM Task tk 
              WHERE tk.MaThoiQuen = t.MaThoiQuen 
                AND CONVERT(DATE, tk.ThoiGianBatDau) = CONVERT(DATE, @TargetDate)
          );

        INSERT INTO Task (MaThoiQuen, ThoiGianBatDau, ThoiGianKetThuc, TrangThaiHoanThanh)
        SELECT 
            t.MaThoiQuen,
            @TargetDate,
            DATEADD(DAY, 1, @TargetDate),
            0
        FROM ThoiQuen t
        WHERE t.LoaiLap = 'WEEKLY'
          AND t.NgayTrongTuan LIKE '%' + @DayOfWeekStr + '%'
          AND (t.NgayKetThucLap IS NULL OR t.NgayKetThucLap >= @TargetDate)
          AND NOT EXISTS (
              SELECT 1 FROM Task tk 
              WHERE tk.MaThoiQuen = t.MaThoiQuen 
                AND CONVERT(DATE, tk.ThoiGianBatDau) = CONVERT(DATE, @TargetDate)
          );

        SET @TargetDate = DATEADD(DAY, 1, @TargetDate);
    END
END;
GO