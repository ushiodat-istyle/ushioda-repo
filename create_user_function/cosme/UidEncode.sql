CREATE FUNCTION [dbo].[UidEncode]
(
@uid BIGINT
)
RETURNS char(13)
AS
BEGIN
DECLARE @uid_len INT = (SELECT LEN(@uid))
DECLARE @max_len INT = 10
DECLARE @char_uid CHAR(10)
DECLARE @result VARCHAR(10) = ''
DECLARE @cs CHAR(3)
DECLARE @st INT
DECLARE @t TABLE(tid INT, rid INT, code CHAR(1), PRIMARY KEY(tid, rid))
INSERT INTO @t(tid, rid, code) VALUES
(0, 0, 'A'),(0, 1, '3'),(0, 2, 'J'),(0, 3, 'R'),(0, 4, '4'),(0, 5, 'D'),(0, 6, 'M'),(0, 7, 'N'),(0, 8, 'X'),(0, 9, 'Q')
,(1, 0, '0'),(1, 1, 'R'),(1, 2, '2'),(1, 3, 'Y'),(1, 4, '4'),(1, 5, 'H'),(1, 6, 'K'),(1, 7, 'L'),(1, 8, 'W'),(1, 9, 'Q')
,(2, 0, '8'),(2, 1, '1'),(2, 2, '9'),(2, 3, '2'),(2, 4, '0'),(2, 5, '5'),(2, 6, '4'),(2, 7, '6'),(2, 8, '7'),(2, 9, '3')
,(3, 0, '0'),(3, 1, '4'),(3, 2, 'G'),(3, 3, 'N'),(3, 4, 'E'),(3, 5, 'W'),(3, 6, 'K'),(3, 7, 'Y'),(3, 8, 'R'),(3, 9, '9')
,(4, 0, '2'),(4, 1, '3'),(4, 2, '4'),(4, 3, 'E'),(4, 4, 'A'),(4, 5, 'S'),(4, 6, 'D'),(4, 7, 'F'),(4, 8, 'G'),(4, 9, 'H')
SET @cs = dbo.UidCheckSum(@uid)
SET @st = CAST(@cs AS INT) % 5
SET @char_uid = REPLICATE('0', @max_len - @uid_len) + CAST( @uid AS VARCHAR )
DECLARE @i INT = 0
WHILE (@i < @max_len)
BEGIN
SELECT @result = (@result + code) FROM @t WHERE tid = ((@st + @i) % 5) AND rid = SUBSTRING(@char_uid, @i+1, 1)
SET @i = @i + 1
END
RETURN @cs + @result
END