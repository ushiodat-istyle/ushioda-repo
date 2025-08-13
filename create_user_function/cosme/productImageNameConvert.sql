/*
* 商品画像名生成
*/
CREATE FUNCTION [dbo].[productImageNameConvert](
@productId INT, @imageUpdateDate DATETIME, @saleNo INT)
RETURNS VARCHAR(8000)
BEGIN
RETURN 'pdt' + CASE
WHEN @imageUpdateDate IS NULL THEN NULL
WHEN DATALENGTH(CAST(@productId AS VARCHAR)) > 6
THEN CAST(@productId AS VARCHAR)
ELSE RIGHT('000000' + CAST(@productId AS VARCHAR), 6)
END +
CASE
WHEN @saleNo IS NOT NULL
THEN '_' + RIGHT('0000' + CAST(@saleNo AS VARCHAR), 4)
ELSE ''
END
+ '.jpg'
END