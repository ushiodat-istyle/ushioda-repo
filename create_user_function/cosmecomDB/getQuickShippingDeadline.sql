-- =============================================
-- Author:        Yasunori Kikuchi
-- Create date: 2014-08-11
-- Description:        当日発送の締切時間を取得
-- =============================================
CREATE FUNCTION [dbo].[getQuickShippingDeadline]
(
@MALL_TYPE        INT,
@SYSDATE        DATETIME
)
RETURNS DATETIME
AS
BEGIN
DECLARE        @DEADLINE        DATETIME
SELECT        TOP 1
@DEADLINE = qsd.deadline
FROM        mst_quick_shipping_deadline qsd
WHERE        qsd.delete_flag = 0
AND        qsd.mall_type = @MALL_TYPE
AND        qsd.st_date <= @SYSDATE
ORDER BY        qsd.st_date DESC
RETURN        @DEADLINE
END