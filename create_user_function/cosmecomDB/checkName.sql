CREATE FUNCTION [dbo].[checkName](@NAME varchar(256)) RETURNS int AS
/*
名前のチェック
OK：1　NG：0
*/
BEGIN
DECLARE        @FL        int
DECLARE        @TMP1        varchar(8)
DECLARE        @TMP2        varchar(8)
SET @FL = 0
SET @FL = @FL + CHARINDEX('?',@NAME)
SET @FL = @FL + CHARINDEX('!',@NAME)
SET @FL = @FL + CHARINDEX('"',@NAME)
SET @FL = @FL + CHARINDEX('”',@NAME)
SET @FL = @FL + CHARINDEX('#',@NAME)
SET @FL = @FL + CHARINDEX('$',@NAME)
SET @FL = @FL + CHARINDEX('%',@NAME)
SET @FL = @FL + CHARINDEX('&',@NAME)
IF @FL > 0 BEGIN
-- 記号が入っている場合
RETURN 0
END
RETURN 1
END