-- to_age_category( AGE ) => AGE
CREATE FUNCTION [dbo].[to_age_category]( @age INT )
RETURNS INT
AS
BEGIN
RETURN CASE WHEN @age > 59 THEN 59 ELSE @age END;
END;