/*
効果IDを効果値に変換する
Toshinori Ishibashi
*/
CREATE FUNCTION [dbo].[calcEffectVal](
@EFFECT_ID        int ,        -- 効果ID
@INDEX        int        -- 効果値番号
)
RETURNS bigint
AS
BEGIN
DECLARE        @VAL        bigint
DECLARE        @MIN        int
DECLARE        @MAX        int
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
IF (@EFFECT_ID - @MIN - @BASE < 31) AND (@EFFECT_ID - @MIN - @BASE > -1) BEGIN
SET @VAL = POWER(CONVERT(bigint,2),@EFFECT_ID - @MIN - @BASE)
END
RETURN @VAL
END