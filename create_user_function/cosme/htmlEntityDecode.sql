CREATE FUNCTION [dbo].[htmlEntityDecode](@string VARCHAR(8000))
RETURNS VARCHAR(8000) AS
BEGIN
RETURN
REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(
REPLACE(REPLACE(REPLACE(REPLACE(@string COLLATE Japanese_CI_AS,
'&amp;', '&'), '&quot;', '"'),
'&nbsp;', ' '), '&#160;', ' '),
'&lt;', '<'), '&gt;', '>'),
'<br/>', CHAR(13) + CHAR(10)), '<br />', CHAR(13) + CHAR(10)),
'<br>', CHAR(13) + CHAR(10))
END