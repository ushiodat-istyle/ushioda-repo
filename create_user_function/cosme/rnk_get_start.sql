-- rnk_get_start( DATETIME, TERM ) => DATETIME
CREATE FUNCTION [dbo].[rnk_get_start]( @date DATETIME, -- 集計日
@term INT ) -- 集計期間
RETURNS DATETIME -- 集計開始日
AS
BEGIN
RETURN CASE @term WHEN 1 THEN DATEADD( week, -1, @date )
WHEN 2 THEN DATEADD( month, -1, @date )
WHEN 3 THEN DATEADD( month, -3, @date )
WHEN 4 THEN DATEADD( month, -6, @date )
WHEN 5 THEN DATEADD( year, -1, @date )
WHEN 6 THEN DATEADD( year, -2, @date )
WHEN 7 THEN CONVERT( date, @date )
WHEN 11 THEN DATEADD( week, -4, @date ) END;
END;