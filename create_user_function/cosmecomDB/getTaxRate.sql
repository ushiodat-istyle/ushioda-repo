-- =============================================
-- Author:        Yasunori Kikuchi
-- Create date: 2014-03-10
-- Description:        指定日時の消費税率を取得
-- =============================================
CREATE FUNCTION [dbo].[getTaxRate]
(
@SYSDATE        DATETIME
)
RETURNS DECIMAL(6, 2)
AS
BEGIN
DECLARE        @TAX_RATE        DECIMAL(6, 2)
SELECT        TOP 1
@TAX_RATE = tr.rate
FROM        tax_rate tr
WHERE        tr.tax_type = 1
AND        tr.delete_flag = 0
AND        tr.valid_from_date <= @SYSDATE
ORDER BY        tr.valid_from_date DESC
RETURN        @TAX_RATE
END