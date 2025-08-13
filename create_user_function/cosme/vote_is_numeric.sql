CREATE FUNCTION [dbo].[vote_is_numeric](
@string VARCHAR(1024)
)
RETURNS INT
AS
BEGIN
-- そもそもデータがない
IF @string IS NULL OR @string = '' BEGIN
RETURN NULL
END ELSE BEGIN
-- 空白の除去
SET @string = REPLACE(@string, ' ', '')
END
-- 先頭 or 末尾に数字以外が含まれる場合はエラー
IF UNICODE(@string) NOT BETWEEN 48 AND 57
OR UNICODE(REVERSE(@string)) not BETWEEN 48 AND 57 BEGIN
RETURN NULL
END
WHILE LEN(@string) > 0 BEGIN
-- [0-9]の場合
IF UNICODE(@string) BETWEEN 48 AND 57 BEGIN
--select @string as 'string' --, @char as 'char'
SET @string = SUBSTRING(@string, 2, LEN(@string) )
-- ,(カンマ)の場合
END ELSE IF UNICODE(@string) = 44 begin
--select @string as 'string' --, @char as 'char'
SET @string = SUBSTRING(@string, 2, LEN(@string) )
-- カンマの後が数字[1-9]以外ならエラー
IF UNICODE(@string) NOT BETWEEN 49 AND 57 begin
RETURN NULL
END
-- それ以外の文字列
END ELSE BEGIN
RETURN NULL
END
END
RETURN 1
END