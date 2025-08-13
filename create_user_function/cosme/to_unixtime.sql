-- to_unixtime( DATE ) => UNIXTIME
CREATE FUNCTION [dbo].[to_unixtime]( @date DATETIME )
RETURNS INT
AS
BEGIN
RETURN DATEDIFF( ss, '1970-01-01', DATEADD( hour, -9, @date ) )
END;