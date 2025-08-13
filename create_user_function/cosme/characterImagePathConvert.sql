CREATE FUNCTION [dbo].[characterImagePathConvert](@userId INT)
RETURNS VARCHAR(8000)
BEGIN
RETURN '/media/collection/' +
CAST(@userId / 4096 AS VARCHAR) + '/' +
CAST(@userId % 4096 AS VARCHAR)
END