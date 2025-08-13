-- =============================================
-- Author:        <Author,,Name>
-- Create date: <Create Date, ,>
-- Description:        <Description, ,>
-- =============================================
CREATE FUNCTION getFormCd
(
@ITEM_ID        BIGINT
)
RETURNS VARCHAR(1024)
BEGIN
DECLARE        @FORM_CD        VARCHAR(1024),
@MODEL_TYPE        VARCHAR(256),
@FEELING        VARCHAR(256),
@TASTE        VARCHAR(256),
@SCENT        VARCHAR(256),
@PACKAGE_QUANTITY        VARCHAR(256)
-- 変更前、変更後の型番関連属性を取得
SELECT        @MODEL_TYPE = COALESCE(i.model_type, ''),
@FEELING = COALESCE(i.feeling, ''),
@TASTE = COALESCE(i.taste, ''),
@SCENT = COALESCE(i.scent, ''),
@PACKAGE_QUANTITY = COALESCE(i.PACKAGE_QUANTITY, '')
FROM        item i
WHERE        i.ITEM_ID = @ITEM_ID
-- 型番/使用感/味/香り/入数として表示型番を更新する
SET @FORM_CD = ''
IF @MODEL_TYPE <> '' BEGIN
SET        @FORM_CD = @FORM_CD + @MODEL_TYPE + '/'
END
IF @FEELING <> '' BEGIN
SET        @FORM_CD = @FORM_CD + @FEELING + '/'
END
IF @TASTE <> '' BEGIN
SET        @FORM_CD = @FORM_CD + @TASTE + '/'
END
IF @SCENT <> '' BEGIN
SET        @FORM_CD = @FORM_CD + @SCENT + '/'
END
IF @PACKAGE_QUANTITY <> '' BEGIN
SET        @FORM_CD = @FORM_CD + @PACKAGE_QUANTITY + '/'
END
--        PRINT @FORM_CD
IF @FORM_CD <> '' BEGIN
SET        @FORM_CD = SUBSTRING(@FORM_CD, 1, LEN(@FORM_CD)-1)
END
RETURN @FORM_CD
END