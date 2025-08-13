-- =============================================
-- Author:        Yoko Saito
-- Create date: 2017-10-23
-- Description:        アットコスメアフィリエイトリンク設置対象商品検索（掲載開始日判定）
-- =============================================
CREATE FUNCTION [dbo].[checkItemAffiliate](@ITEM_ID bigInt , @NUM int , @PC_FLAG tinyint , @MBL_FLAG tinyint , @SMP_FLAG tinyint , @SYSDATE datetime) RETURNS int AS
/*
商品のチェック
@ITEM_ID        商品ID
@NUM        購入個数
@PC_FLAG        PC取り扱いフラグ（1のときのみチェック）
@MBL_FLAG        モバイル取り扱いフラグ（1のときのみチェック）
@SMP_FLAG        スマホ取り扱いフラグ（1のときのみチェック）
@SYSDATE        現在の時間
1：OK
以下エラー
-11：商品が存在しない
-12：販売期間開始より前
-13：販売期間終了より後
-14：ステータス欠品（品切れ、メーカー）
-15：ステータス廃番（メーカ、コム）
-16：限定品欠品
-17：在庫なし（限定品のみ）
-20：PC取り扱いなし
-21：モバイル取り扱いなし
-22：スマホ取り扱いなし
-23：購入制限の上限越え
-24：掲載開始日より前
-25：闇市専用商品
*/
BEGIN
DECLARE        @ID        bigint
DECLARE        @ITEM_TYPE        int
DECLARE        @ITEM_STATUS        int
DECLARE        @PUBLICATION_DATE datetime
DECLARE        @ST_DATE        datetime
DECLARE        @END_DATE        datetime
DECLARE        @SEL_PC_FLAG        tinyint
DECLARE        @SEL_MBL_FLAG        tinyint
DECLARE        @SEL_SMP_FLAG        tinyint
DECLARE        @PC_DISP_STOCK        int
DECLARE        @MBL_DISP_STOCK        int
DECLARE        @SMP_DISP_STOCK        int
DECLARE        @SKU_QUANTITY_LIMIT        int
DECLARE        @BRAND_AMOUNT_LIMIT        int
DECLARE        @SECRET_FLAG        tinyint
SET        @ID = 0
SELECT        @ID = item_id,
@ITEM_TYPE = it.item_type,
@ITEM_STATUS = it.item_status,
@PUBLICATION_DATE = it.publication_from_date,
@ST_DATE = it.com_sales_term_from_date,
@END_DATE = it.com_sales_term_to_date,
@SEL_PC_FLAG = it.pc_flg,
@SEL_MBL_FLAG = it.mobile_flg,
@SEL_SMP_FLAG = it.smp_flg,
@SKU_QUANTITY_LIMIT = b.sku_quantity_limit,
@BRAND_AMOUNT_LIMIT = b.brand_amount_limit,
@SECRET_FLAG = it.secret_flag
FROM        item it
LEFT JOIN        BRAND b
ON        b.BRAND_ID = it.BRAND_ID
AND        b.DELETE_FLAG = 0
WHERE        it.item_id = @ITEM_ID
AND        it.delete_flag = 0
--現在の在庫数を取得する
SELECT        @PC_DISP_STOCK = itds.pc_disp_stock + itds.disp_stock,
@MBL_DISP_STOCK = itds.mbl_disp_stock + itds.disp_stock,
@SMP_DISP_STOCK = itds.pc_disp_stock + itds.disp_stock        -- 一旦PCの在庫を見るように設定しておく 20110622 murayamad
FROM        item_disp_stock itds
WHERE        itds.item_id = @ITEM_ID
IF @ID = 0 BEGIN
-- 商品が存在しない場合
RETURN -11
END
IF @PUBLICATION_DATE IS NULL AND @ST_DATE > @SYSDATE BEGIN
-- 掲載開始日がNULLかつ販売開始日より前の場合
RETURN -12
END
IF @PUBLICATION_DATE IS NOT NULL AND @PUBLICATION_DATE > @SYSDATE BEGIN
-- 掲載開始日がNULLでなくかつ掲載開始日前の場合
RETURN -24
END
IF @END_DATE < @SYSDATE BEGIN
-- 販売期間終了より後の場合
RETURN -13
END
IF @SECRET_FLAG = 1 BEGIN
-- 闇市専用商品の場合
RETURN -25
END
IF @ITEM_STATUS = 2 OR @ITEM_STATUS = 4 BEGIN
-- 品切れ、メーカ欠品の場合
RETURN -14
END
IF @ITEM_STATUS = 6 OR @ITEM_STATUS = 8 BEGIN
-- 廃番の場合
RETURN -15
END
IF @ITEM_TYPE = 2 AND @ITEM_STATUS = 2 BEGIN
-- 限定品欠品の場合
RETURN -16
END
IF @PC_FLAG = 1 BEGIN
-- PC取り扱いをチェックする場合
IF @SEL_PC_FLAG <> 1 BEGIN
-- PC取り扱いがない場合
RETURN -20
END
ELSE IF @ITEM_TYPE = 2 AND @PC_DISP_STOCK < @NUM BEGIN
-- 限定品で在庫不足の場合
RETURN -17
END
ELSE IF @ITEM_STATUS = 3 AND @PC_DISP_STOCK < @NUM BEGIN
-- メーカー欠品予約で在庫不足の場合
RETURN -17
END
ELSE IF @ITEM_STATUS = 5 AND @PC_DISP_STOCK < @NUM BEGIN
-- メーカー廃盤予約で在庫不足の場合
RETURN -17
END
ELSE IF @ITEM_STATUS = 7 AND @PC_DISP_STOCK < @NUM BEGIN
-- コム廃盤予約で在庫不足の場合
RETURN -17
END
END
IF @MBL_FLAG = 1 BEGIN
-- モバイル取り扱いをチェックする場合
IF @SEL_MBL_FLAG <> 1 BEGIN
-- MBL取り扱いがない場合
RETURN -21
END
ELSE IF @ITEM_TYPE = 2 AND @MBL_DISP_STOCK < @NUM BEGIN
-- 限定品で在庫不足の場合
RETURN -17
END
ELSE IF @ITEM_STATUS = 3 AND @MBL_DISP_STOCK < @NUM BEGIN
-- メーカー欠品予約で在庫不足の場合
RETURN -17
END
ELSE IF @ITEM_STATUS = 5 AND @MBL_DISP_STOCK < @NUM BEGIN
-- メーカー廃盤予約で在庫不足の場合
RETURN -17
END
ELSE IF @ITEM_STATUS = 7 AND @MBL_DISP_STOCK < @NUM BEGIN
-- コム廃盤予約で在庫不足の場合
RETURN -17
END
END
IF @SMP_FLAG = 1 BEGIN
-- スマホ取り扱いをチェックする場合
IF @SEL_SMP_FLAG <> 1 BEGIN
-- SMP取り扱いがない場合
RETURN -22
END
ELSE IF @ITEM_TYPE = 2 AND @SMP_DISP_STOCK < @NUM BEGIN
-- 限定品で在庫不足の場合
RETURN -17
END
ELSE IF @ITEM_STATUS = 3 AND @SMP_DISP_STOCK < @NUM BEGIN
-- メーカー欠品予約で在庫不足の場合
RETURN -17
END
ELSE IF @ITEM_STATUS = 5 AND @SMP_DISP_STOCK < @NUM BEGIN
-- メーカー廃盤予約で在庫不足の場合
RETURN -17
END
ELSE IF @ITEM_STATUS = 7 AND @SMP_DISP_STOCK < @NUM BEGIN
-- コム廃盤予約で在庫不足の場合
RETURN -17
END
END
IF @SKU_QUANTITY_LIMIT <> 0 BEGIN
-- 購入制限をチェックする場合
IF @NUM > @SKU_QUANTITY_LIMIT BEGIN
RETURN -23
END
END
RETURN 1
END