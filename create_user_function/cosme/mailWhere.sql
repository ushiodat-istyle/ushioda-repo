CREATE FUNCTION [dbo].[mailWhere] (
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
@favorite_period varchar(24),-- お気に入り登録時期(at_members_brands)
@review_category_l varchar(24), --クチコミ履歴(大カテゴリ)(reviews)
@review_category_m varchar(24), --クチコミ履歴(中カテゴリ)(reviews)
@review_category_s varchar(24), --クチコミ履歴(小カテゴリ)(reviews)
@review_brand_id varchar(24), --クチコミ履歴(ブランド)(reviews)
@review_product_id varchar(24), --クチコミ履歴(商品)(reviews)
@favorite_count varchar(16), -- 被お気に入り登録件数(at_members)
@thanks_count varchar(16), -- 被クチコミ感謝数(reviews)
@blog_use varchar(4), -- ブログ(at_members_blog_informations)
@review_count_from varchar(16),        -- クチコミ件数FROM
@review_count_to varchar(16),        -- クチコミ件数TO
@product_target int,        -- 商品絞込対象
@review_product varchar(256), -- ブランドの商品ID
@brand_product_like int,        -- ブランドの商品にLike
@brand_product_have int        -- ブランドの商品にHave
)
RETURNS VARCHAR(4096)
AS
BEGIN
DECLARE @join varchar(4096)
-- 基本(お気に入り登録＆メール受信設定、生きPCメアド)
SET @join = ' WHERE amb.brand_id = ' + @brand_id + ' AND amb.receive_mail = 1 AND amb.deleted_flag = 0 AND am.deleted_flag = 0 AND ISNULL(vm.pc_email, '''') <> '''' AND vm.pc_undelivered_flag <> 1 AND vm.delete_flag = 0 AND vm.delivery_stop_flag = 0 '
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
/* -- クチコミ評価履歴(上限)
IF @recommend_to IS NOT NULL BEGIN
SET @join = @join + ' AND r.recommend <= ' + @recommend_to
END
-- クチコミ評価履歴(評価しない)
IF (@recommend_from IS NOT NULL OR @recommend_to IS NOT NULL) AND @recommend_flag = '0' BEGIN
SET @join = @join + ' AND r.recommend IS NOT NULL '
END ELSE IF (@recommend_from IS NOT NULL OR @recommend_to IS NOT NULL) AND @recommend_flag = '1' BEGIN
SET @join = @join + ' OR r.recommend IS NOT NULL '
END
*/
-- クチコミ投稿時期
IF @review_period IS NOT NULL BEGIN
SET @join = @join + ' AND ( ' + dbo.mailReviewPeriod(@review_period)
END
-- お気に入り登録時期
IF @favorite_period IS NOT NULL BEGIN
SET @join = @join + ' AND ( ' + dbo.mailFavoritePeriod(@favorite_period)
END
-- クチコミ履歴(商品)
IF @review_product_id IS NOT NULL BEGIN
SET @join = @join + ' AND r.product_id = ' + @review_product_id
-- クチコミ履歴(ブランド、カテゴリ)
END ELSE
IF @review_brand_id IS NOT NULL AND (@review_category_s IS NOT NULL OR @review_category_m IS NOT NULL OR @review_category_l IS NOT NULL) BEGIN
SET @join = @join + ' AND p.brand_id = ' + @brand_id
-- 正しくは以下だが、旧設定の抽出結果を変更しないよう@brand_idで絞り込む
-- （2015/09以降は自ブランド以外のブランドIDが@review_brand_idに入ることはないので、このままでも問題ないはず・・・）
-- SET @join = @join + ' AND p.brand_id = ' + @review_brand_id
END
IF @review_category_s IS NOT NULL BEGIN
SET @join = @join + ' AND vick.item_key = ' + @review_category_s
END ELSE IF @review_category_m IS NOT NULL BEGIN
SET @join = @join + ' AND vick.item_key = ' + @review_category_m
END ELSE IF @review_category_l IS NOT NULL BEGIN
SET @join = @join + ' AND vick.item_key = ' + @review_category_l
END
-- 被お気に入り登録数
IF @favorite_count IS NOT NULL BEGIN
SET @join = @join + ' AND am.supporter_count >= ' + @favorite_count
END
-- 被クチコミ感謝数
IF @thanks_count IS NOT NULL BEGIN
SET @join = @join + ' AND r.favorite_points >= ' + @thanks_count
END
-- ブログ利用
IF @blog_use = '1' BEGIN
SET @join = @join + ' AND amp.url_id = 1 '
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