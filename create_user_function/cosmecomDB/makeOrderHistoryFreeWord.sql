-- =============================================
-- Author:        Yasunori Kikuchi
-- Create date: 2012/12/10
-- Description:        購入履歴フリーワード検索の対象文字列を作成
-- =============================================
CREATE FUNCTION [dbo].[makeOrderHistoryFreeWord]
(
@ORDER_ID        INT
)
RETURNS NVARCHAR(4000)
AS
BEGIN
DECLARE @FREE_WORD_TARGET        NVARCHAR(4000)
SET @FREE_WORD_TARGET = ''
-- １注文に１件存在する項目
SELECT        @FREE_WORD_TARGET =
@FREE_WORD_TARGET +
o.order_no + '|' +
s.shipping_last_name + s.shipping_first_name + '|' +
s.shipping_last_name_kana + s.shipping_first_name_kana + '|' +
s.shipping_zip + '|' +
SUBSTRING(s.shipping_zip, 1, 3) + '-' + SUBSTRING(s.shipping_zip, 4, 4) + '|' +
p.pref + s.shipping_address + '|' +
s.shipping_phone + '|'
FROM        orders o
JOIN        (        SELECT        DISTINCT
od.order_id,
od.shipping_id
FROM        order_detail od
WHERE        od.order_id = @ORDER_ID
AND        od.delete_flag = 0
) sod
ON        sod.order_id = o.order_id
LEFT JOIN shipping s
ON        sod.shipping_id = s.shipping_id
AND        (o.request_id IS NULL OR o.request_id = 0)
JOIN        mst_prefecture p
ON        p.pref_id = s.shipping_pref_id
WHERE        o.order_id = @ORDER_ID
-- １注文に複数件存在する項目
SELECT        @FREE_WORD_TARGET =
@FREE_WORD_TARGET +
i.item_name + '|' +
i.item_name_kana + '|' +
b.brand_name + '|' +
b.brand_name_kana + '|' +
c.category_name + '|' +
pc.category_name + '|' +
i.form_cd + '|' +
i.color_cd + '|'
FROM        orders o,
order_detail od,
item i,
brand b,
category c,
category pc
WHERE        o.order_id = @ORDER_ID
AND        o.order_id = od.order_id
AND        od.delete_flag = 0
AND        od.detail_cancel_flg = 0
AND        od.item_id = i.item_id
AND        i.brand_id = b.brand_id
AND        i.category_id = c.category_id
AND        c.parent_category_id = pc.category_id
RETURN @FREE_WORD_TARGET
END