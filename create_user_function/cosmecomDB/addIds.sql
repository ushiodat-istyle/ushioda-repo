CREATE FUNCTION addIds(@IDS varchar(1000) , @ID varchar(256)) RETURNS varchar(1000) AS
/*
IDの追加
IDをカンマ区切りで追加していく
*/
BEGIN
IF        @IDS <> '' BEGIN
SET        @IDS = @IDS + ','
END
SET        @IDS = @IDS + @ID
RETURN @IDS
END