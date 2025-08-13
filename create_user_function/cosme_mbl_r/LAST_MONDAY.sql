CREATE FUNCTION LAST_MONDAY(@DATE datetime)
RETURNS datetime
AS
BEGIN
DECLARE @LAST_MONDAY        datetime
DECLARE @TODAY        datetime
DECLARE @WEEKDAY        int
SET @TODAY        = @DATE
SET @WEEKDAY        = DATEPART(dw, @TODAY)
SET @LAST_MONDAY        = DATEADD(day,
2 - case
when @WEEKDAY = 1 then 8
when @WEEKDAY = 2 then 9
else @WEEKDAY end, @TODAY)
RETURN @LAST_MONDAY
END