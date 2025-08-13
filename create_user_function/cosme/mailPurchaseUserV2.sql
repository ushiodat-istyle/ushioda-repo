-- =============================================
-- Author:        enomotot
-- Create date:        2019-02-01
-- Description:        BFC管理メール配信対象抽出条件：購買ユーザ絞込み（@cosme shopping ∨ @cosme store）
-- 条件に合わせて購買ユーザで絞り込むクエリ返す
-- Parameter:        @p_brand_id        :ブランドID（購入商品をブランドで絞り込むための）
-- @p_purchase_place        :購入場所（@cosme shopping と store を分けて絞り込む必要がなくなったため現状未使用）
-- @p_purchase_product        :購入商品ID（複数カンマ区切り）
-- @p_purchase_period        :購入時期ID（複数カンマ区切り）
-- =============================================
CREATE FUNCTION [dbo].[mailPurchaseUserV2](
@p_brand_id int,
@p_purchase_place varchar(20)=NULL,
@p_purchase_product varchar(330)=NULL,
@p_purchase_period varchar(20)=NULL
)
RETURNS VARCHAR(2000)
AS
BEGIN
DECLARE @query varchar(2000) = ''
DECLARE @brand_id varchar(10) = CAST(@p_brand_id AS varchar(10))
SET @query+= 'SELECT h.istyle_id FROM ('
+'SELECT'
+' h.istyle_id'
+' ,h.product_id'
+' ,h.purchase_at '
+'FROM'
+' brand_ec_purchase_histories h'
+' INNER JOIN products p'
+' ON p.id = h.product_id'
+' AND p.brand_id = '+@brand_id
+' AND p.deleted_flag=0 '
+'WHERE h.purchase_at >= DATEADD(YEAR, -2 ,CONVERT(char(8), GETDATE(), 112))'
+' AND h.arrival_flag = 1'
+' AND h.deleted_flag = 0 '
+'UNION ALL '
+'SELECT'
+' h.istyle_id'
+' ,h.product_id'
+' ,h.purchase_at '
+'FROM'
+' brand_store_purchase_histories h'
+' INNER JOIN products p'
+' ON p.id = h.product_id'
+' AND p.brand_id = '+@brand_id
+' AND p.deleted_flag=0 '
+'WHERE h.purchase_at >= DATEADD(YEAR, -2 ,CONVERT(char(8), GETDATE(), 112))'
+' AND h.deleted_flag = 0'
+') h '
+'WHERE 1=1 '
-- 購入商品
IF LEN (ISNULL(@p_purchase_product, '')) > 0 BEGIN
SET @query+= 'AND h.product_id IN ('+@p_purchase_product+') '
END
-- 購入時期
IF LEN (ISNULL(@p_purchase_period, '')) > 0 BEGIN
SET @query+= 'AND (1!=1 '
-- ～1ヵ月
IF CHARINDEX('1', @p_purchase_period) > 0 BEGIN
SET @query+= 'OR h.purchase_at >= DATEADD(MONTH,-1,GETDATE()) '
END
-- 1ヵ月～3ヵ月
IF CHARINDEX('2', @p_purchase_period) > 0 BEGIN
SET @query+= 'OR h.purchase_at BETWEEN DATEADD(MONTH,-3,GETDATE()) AND DATEADD(MONTH,-1,GETDATE()) '
END
-- 3ヵ月～6ヵ月
IF CHARINDEX('3', @p_purchase_period) > 0 BEGIN
SET @query+= ' OR h.purchase_at BETWEEN DATEADD(MONTH,-6,GETDATE()) AND DATEADD(MONTH,-3,GETDATE())'
END
-- 6ヵ月～1年
IF CHARINDEX('4', @p_purchase_period) > 0 BEGIN
SET @query+= ' OR h.purchase_at BETWEEN DATEADD(YEAR,-1,GETDATE()) AND DATEADD(MONTH,-6,GETDATE())'
END
-- 1年～
IF CHARINDEX('5', @p_purchase_period) > 0 BEGIN
SET @query+= ' OR h.purchase_at <= DATEADD(YEAR,-1,GETDATE())'
END
SET @query+= ') '
END
RETURN @query
END