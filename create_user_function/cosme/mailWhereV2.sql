-- =============================================
-- Author: enomotot
-- Create date: 2018-12-03
-- Description: BFC管理メール配信対象抽出条件：絞込み条件に応じてWhere句の文字列を作る
-- 購入ユーザー配信条件の対応で利用するVersion
-- =============================================
CREATE FUNCTION [dbo].[mailWhereV2] (
@brand_id varchar(24), -- ブランドID
@age_from varchar(16), -- 年齢から(at_members)
@age_to varchar(16), -- 年齢まで(at_members)
@sex varchar(16), -- 性別(view_profiles)
@prefecture varchar(256), -- 居住地域(view_profiles)
@job varchar(64), -- 職業(view_profiles)
@skin_type varchar(24), -- 肌質(at_members)
@hair_type varchar(16), -- 髪質(at_members)
@hair_volume varchar(16), -- 髪量(at_members)
@cosme_type varchar(64), -- 嗜好性(at_members_cosmetic_preferences)
@review_count varchar(16), -- クチコミ件数(at_members)
@recommend_from varchar(16), -- 評価点から(reviews)
@recommend_to varchar(16), -- 評価点まで(reviews)
@recommend_flag varchar(16), -- 評価しないを含む(reviews)
@review_period varchar(24), -- クチコミ投稿時期(reviews)
@favorite_period varchar(24), -- お気に入り登録時期(at_members_brands)
@review_category_l varchar(24), -- クチコミ履歴(大カテゴリ)(reviews)
@review_category_m varchar(24), -- クチコミ履歴(中カテゴリ)(reviews)
@review_category_s varchar(24), -- クチコミ履歴(小カテゴリ)(reviews)
@review_brand_id varchar(24), -- クチコミ履歴(ブランド)(reviews)
@review_count_from varchar(16), -- クチコミ件数FROM
@review_count_to varchar(16), -- クチコミ件数TO
@product_target int, -- 商品絞込対象
@review_product varchar(256), -- ブランドの商品ID
@brand_product_like int, -- ブランドの商品にLike
@brand_product_have int -- ブランドの商品にHave
)
RETURNS VARCHAR(4096)
AS
BEGIN
DECLARE @join varchar(4096) = ' '
-- 年齢 年齢(下限)
IF @age_from IS NOT NULL BEGIN
SET @join = @join + ' AND am.age >= ' + @age_from
END
-- 年齢 年齢(上限)
IF @age_to IS NOT NULL BEGIN
SET @join = @join + ' AND am.age <= ' + @age_to
END
-- 性別
IF @sex IS NOT NULL BEGIN
SET @join = @join + ' AND vp.sex IN (' + @sex + ')'
END
-- 居住地域
IF @prefecture IS NOT NULL BEGIN
SET @join = @join + ' AND vp.prefecture_id IN (' + @prefecture + ')'
END
-- 職業
IF @job IS NOT NULL BEGIN
SET @join = @join + ' AND vp.job_id IN (' + @job + ')'
END
-- 肌質
IF @skin_type IS NOT NULL BEGIN
SET @join = @join + ' AND am.skin_type_id IN (' + @skin_type + ')'
END
-- 髪質
IF @hair_type IS NOT NULL BEGIN
SET @join = @join + ' AND am.hair_type_id IN (' + @hair_type + ')'
END
-- 髪量
IF @hair_volume IS NOT NULL BEGIN
SET @join = @join + ' AND am.hair_volume_id IN (' + @hair_volume + ')'
END
-- クチコミ投稿件数
IF @review_count IS NOT NULL BEGIN
SET @join = @join + ' AND am.review_count >= ' + @review_count
END
IF @product_target = 1 BEGIN
-- 全商品
IF @review_count_from IS NOT NULL BEGIN
SET @join = @join + ' AND am.review_count >= ' + @review_count_from
END
IF @review_count_to IS NOT NULL BEGIN
SET @join = @join + ' AND am.review_count <= ' + @review_count_to
END
END ELSE IF @product_target = 2 AND (@review_count_from IS NOT NULL OR @review_count_to IS NOT NULL) BEGIN
-- ブランドの商品
-- クチコミ投稿件数
IF @review_count_from = '0' AND @review_count_to = '0' BEGIN
SET @join = @join + ' AND rc.review_count IS NULL '
END ELSE BEGIN
IF @review_count_from IS NOT NULL BEGIN
SET @join = @join + ' AND rc.review_count >= ' + @review_count_from
END
IF @review_count_to IS NOT NULL BEGIN
SET @join = @join + ' AND rc.review_count <= ' + @review_count_to
END
END
END
-- クチコミ評価履歴
IF (@recommend_from IS NOT NULL OR @recommend_to IS NOT NULL) AND @recommend_flag = '0' BEGIN
SET @join = @join + ' AND ( r.recommend >= ISNULL(' + @recommend_from + ',0) AND r.recommend <= ISNULL(' + @recommend_to + ',7))'
END ELSE IF (@recommend_from IS NOT NULL OR @recommend_to IS NOT NULL) AND @recommend_flag = '1' BEGIN
SET @join = @join + ' AND (( r.recommend >= ISNULL(' + @recommend_from + ',0) AND r.recommend <= ISNULL(' + @recommend_to + ',7))'
SET @join = @join + ' OR r.recommend IS NULL ) '
END
-- クチコミ投稿時期
IF @review_period IS NOT NULL BEGIN
SET @join = @join + ' AND ( ' + dbo.mailReviewPeriodV2(@review_period)
END
-- お気に入り登録時期
IF @favorite_period IS NOT NULL BEGIN
SET @join = @join + ' AND ( ' + dbo.mailFavoritePeriodV2(@favorite_period)
END
IF @review_brand_id IS NOT NULL AND (@review_category_s IS NOT NULL OR @review_category_m IS NOT NULL OR @review_category_l IS NOT NULL) BEGIN
SET @join = @join + ' AND p.brand_id = ' + @review_brand_id
END
IF @review_category_s IS NOT NULL BEGIN
SET @join = @join + ' AND vick.item_key = ' + @review_category_s
END ELSE IF @review_category_m IS NOT NULL BEGIN
SET @join = @join + ' AND vick.item_key = ' + @review_category_m
END ELSE IF @review_category_l IS NOT NULL BEGIN
SET @join = @join + ' AND vick.item_key = ' + @review_category_l
END
-- 自ブランドの商品
IF @review_product IS NOT NULL BEGIN
SET @join = @join + ' AND p.id IN (' + @review_product + ') '
END
-- Like
IF @brand_product_like != 0 BEGIN
IF @brand_product_like = 1 BEGIN
SET @join = @join + ' AND at_members_products.product_id IS NOT NULL '
END ELSE IF @brand_product_like = 2 BEGIN
SET @join = @join + ' AND at_members_products.product_id IS NULL '
END
END
-- Have
IF @brand_product_have != 0 BEGIN
IF @brand_product_have = 1 BEGIN
SET @join = @join + ' AND at_members_have_products.product_id IS NOT NULL '
END ELSE IF @brand_product_have = 2 BEGIN
SET @join = @join + ' AND at_members_have_products.product_id IS NULL '
END
END
-- JOIN Condition Return
RETURN @join
END