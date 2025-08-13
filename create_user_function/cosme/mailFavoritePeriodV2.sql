-- =============================================
-- Author:        enomotot
-- Create date:        2018-12-03
-- Description:        BFC管理メール配信対象抽出条件：お気に入り（フォロー）登録時期
-- 購入ユーザー配信条件の対応で利用するVersion
-- =============================================
CREATE FUNCTION [dbo].[mailFavoritePeriodV2](
@str varchar(24)
)
RETURNS VARCHAR(1024)
AS
BEGIN
DECLARE @join varchar(1024)
DECLARE @join_size int
SET @join_size = 0
SET @join = ''
IF CHARINDEX('1', @str) <> 0 BEGIN
SET @join = @join + '( amb.created_at > DATEADD(week, - 1, GETDATE()) ) '
END
IF CHARINDEX('2', @str) <> 0 BEGIN
IF LEN(@join) > @join_size BEGIN
SET @join = @join + ' OR'
END
SET @join = @join + ' ( amb.created_at BETWEEN DATEADD(month, - 1, GETDATE()) AND DATEADD(week, - 1, GETDATE()) ) '
END
IF CHARINDEX('3', @str) <> 0 BEGIN
IF LEN(@join) > @join_size BEGIN
SET @join = @join + ' OR'
END
SET @join = @join + ' ( amb.created_at BETWEEN DATEADD(month, - 3, GETDATE()) AND DATEADD(month, - 1, GETDATE()) )'
END
IF CHARINDEX('4', @str) <> 0 BEGIN
IF LEN(@join) > @join_size BEGIN
SET @join = @join + ' OR'
END
SET @join = @join + ' ( amb.created_at BETWEEN DATEADD(month, - 6, GETDATE()) AND DATEADD(month, - 3, GETDATE()) ) '
END
IF CHARINDEX('5', @str) <> 0 BEGIN
IF LEN(@join) > @join_size BEGIN
SET @join = @join + ' OR'
END
SET @join = @join + ' ( amb.created_at BETWEEN DATEADD(year, - 1, GETDATE()) AND DATEADD(month, - 6, GETDATE()) ) '
END
IF CHARINDEX('6', @str) <> 0 BEGIN
IF LEN(@join) > @join_size BEGIN
SET @join = @join + ' OR'
END
SET @join = @join + ' ( amb.created_at <= DATEADD(year, - 1, GETDATE()) ) '
END
SET @join = @join + ' ) '
RETURN @join
END