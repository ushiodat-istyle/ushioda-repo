-- =============================================
-- Author:        enomotot
-- Create date:        2018-12-03
-- Description:        BFC管理メール配信対象抽出条件：購買ユーザ絞込み
-- 条件に合わせて購買ユーザで絞り込むクエリ返す
-- =============================================
CREATE FUNCTION [dbo].[mailPurchaseUser](
@p_brand_id int,
@p_purchase_place varchar(20)=NULL,
@p_purchase_product varchar(330)=NULL,
@p_purchase_period varchar(20)=NULL
)
RETURNS VARCHAR(1024)
AS
BEGIN
DECLARE @query varchar(2048) = ''
DECLARE @brand_id varchar(10) = CAST(@p_brand_id AS varchar(10))
-- @cosme shopping TODO：安全策で未実装の@cosme storeの定義値（:2）も含めておく
IF @p_purchase_place IS NULL OR CHARINDEX('1', @p_purchase_place) > 0 OR CHARINDEX('2', @p_purchase_place) > 0 BEGIN
SET @query+= 'SELECT'
+' h.istyle_id '
+'FROM'
+' brand_ec_purchase_histories h '
+'WHERE'
+' h.product_id IN (SELECT p.id FROM products p WHERE p.brand_id='+@brand_id+' AND p.deleted_flag=0) '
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
SET @query+= ' AND h.purchase_at >= DATEADD(YEAR, -2 ,CONVERT(char(8), GETDATE(), 112))'
+' AND h.arrival_flag = 1'
+' AND h.deleted_flag = 0'
END
RETURN @query
END