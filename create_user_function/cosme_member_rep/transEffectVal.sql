/*
クチコミの効果IDを効果値に変換する
Toshinori Ishibashi
*/
CREATE FUNCTION [dbo].[transEffectVal](
@REVIEW_ID        int ,        -- クチコミID
@INDEX        int        -- 効果値番号
)
RETURNS bigint
AS
BEGIN
DECLARE        @VAL        bigint
DECLARE        @MIN        int
DECLARE        @MAX        int
DECLARE        @EFFECT_ID        int
DECLARE        @BASE        int
SET @VAL = 0
SET @BASE = 1000
IF        @INDEX = 1 BEGIN
-- effect1の場合
SET        @MIN = 1
SET        @MAX = 31
END
ELSE IF @INDEX = 2 BEGIN
-- effect2の場合
SET        @MIN = 32
SET        @MAX = 63
END
ELSE IF @INDEX = 3 BEGIN
-- effect3の場合
SET        @MIN = 64
SET        @MAX = 96
END
DECLARE csr CURSOR FOR SELECT DISTINCT effect_id FROM reviews_effects WHERE review_id = @REVIEW_ID AND effect_id >= @MIN + @BASE AND effect_id <= @MAX + @BASE AND effect_id <= 61 + @BASE AND deleted_flag = 0
OPEN csr
FETCH NEXT FROM csr INTO @EFFECT_ID
WHILE @@FETCH_STATUS = 0 BEGIN
SET @VAL = @VAL + POWER(CONVERT(bigint,2),@EFFECT_ID - @MIN - @BASE)
FETCH NEXT FROM csr INTO @EFFECT_ID
END
CLOSE csr
DEALLOCATE csr
RETURN @VAL
END