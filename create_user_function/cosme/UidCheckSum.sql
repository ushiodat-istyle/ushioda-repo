CREATE FUNCTION [dbo].[UidCheckSum]
(
@uid BIGINT
)
RETURNS char(3)
AS
BEGIN
DECLARE @uid_len INT = (SELECT LEN(@uid))
DECLARE @max_len INT = 3
DECLARE @char_uid CHAR(10)
DECLARE @result INT = 0
SET @char_uid = CAST( @uid AS VARCHAR )
DECLARE @i INT = 1
WHILE (@i <= @uid_len)
BEGIN
SET @result = @result + CAST(SUBSTRING(@char_uid, @i, 1) AS INT)
SET @i = (@i + 1)
END
RETURN (SELECT REPLICATE('0', @max_len-(SELECT LEN(@result))) + CAST( @result AS VARCHAR ))
END