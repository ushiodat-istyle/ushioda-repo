CREATE FUNCTION bc_review_ranking_build_startdate(
@date DATETIME, -- 基準日
@report_start_date DATETIME, -- 期間指定集計開始日
@frequency INT -- 集計頻度
)
RETURNS DATETIME
AS
BEGIN
DECLARE @res_date DATETIME
SET @res_date = CAST(CONVERT(VARCHAR, @date, 23) AS DATETIME)
RETURN CASE WHEN 1 = @frequency THEN DATEADD(month, -3, @res_date)
WHEN 2 = @frequency THEN DATEADD( month,
-3,
CAST( (CAST(YEAR(@res_date) AS VARCHAR(4)) + '-' +
CAST(MONTH(@res_date) AS VARCHAR(2)) + '-1'
) AS DATETIME ) )
WHEN 3 = @frequency THEN CAST(CONVERT(VARCHAR,
@report_start_date,
23) AS DATETIME) END;
END;