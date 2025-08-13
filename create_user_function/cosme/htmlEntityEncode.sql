CREATE FUNCTION [dbo].[htmlEntityEncode](@string VARCHAR(8000))
RETURNS VARCHAR(8000) AS
BEGIN
RETURN
REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(@string COLLATE Japanese_BIN,
'<', '&lt;'), '>', '&gt;'), CHAR(13), ''),
' ', '&nbsp;'), '"', '&quot;'), '|', '｜'), '''', '’'),
CHAR(9), '　'), CHAR(13) + CHAR(10), '<br />'), CHAR(10), '<br />')
END