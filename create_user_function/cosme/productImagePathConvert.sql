/*
* 商品画像パス生成
*/
CREATE FUNCTION [dbo].[productImagePathConvert](@productId INT, @imageUpdateDate DATETIME)
RETURNS VARCHAR(8000)
BEGIN
RETURN CASE WHEN @imageUpdateDate IS NULL
THEN NULL
ELSE 'product_photo/' + CAST(FLOOR(@productId / 1000) AS VARCHAR)
END
END