-- to_generation( AGE ) => GENERATION
CREATE FUNCTION [dbo].[to_generation]( @age INT )
RETURNS INT
AS
BEGIN
RETURN CASE WHEN 10 <= @age AND @age <= 19 THEN 1
WHEN 20 <= @age AND @age <= 24 THEN 2
WHEN 25 <= @age AND @age <= 29 THEN 3
WHEN 30 <= @age AND @age <= 34 THEN 4
WHEN 35 <= @age AND @age <= 39 THEN 5
WHEN 40 <= @age AND @age <= 49 THEN 6
WHEN 50 <= @age THEN 7 END;
END;