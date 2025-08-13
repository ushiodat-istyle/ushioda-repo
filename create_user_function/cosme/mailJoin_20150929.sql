CREATE FUNCTION [dbo].[mailJoin_20150929]
(
@sex varchar(16), -- 性別(view_profiles)
@prefecture varchar(256), -- 居住地域(view_profiles)
@job varchar(64), -- 職業(view_profiles)
@cosme_type varchar(64), -- 嗜好性(at_members_cosmetic_preferences)
@recommend_from varchar(16), -- 評価点から(reviews)
@recommend_to varchar(16), -- 評価点まで(reviews)
@recommend_flag varchar(16), -- 評価しないを含む(reviews)
@review_period varchar(24), -- クチコミ投稿時期(reviews)
@review_category_l int, --クチコミ履歴(大カテゴリ)(reviews)
@review_category_m int, --クチコミ履歴(中カテゴリ)(reviews)
@review_category_s int, --クチコミ履歴(小カテゴリ)(reviews)
@review_brand_id int, --クチコミ履歴(ブランド)(reviews)
@review_product_id int, --クチコミ履歴(商品)(reviews)
@thanks_count varchar(16), -- 被クチコミ感謝数(reviews)
@blog_use varchar(4) -- ブログ(at_members_blog_informations)
)
RETURNS VARCHAR(4096)
AS
BEGIN
DECLARE @join varchar(4096)
DECLARE @join_size int
SET @join_size = 0
SET @join = ''
-- クチコミ履歴(ブランド+カテゴリ指定)(reviews)
IF @review_brand_id IS NOT NULL AND (@review_category_s IS NOT NULL OR @review_category_m IS NOT NULL OR @review_category_l IS NOT NULL) BEGIN
/*#32975
SET @join = @join + ' INNER JOIN (SELECT * FROM reviews WHERE deleted_flag = 0) AS r ON ( r.at_member_id = am.id )'*/
SET @join = @join + ' INNER JOIN (SELECT * FROM reviews WHERE description_existence = 1 AND draft_flag = 0 AND deleted_flag = 0) AS r ON ( r.at_member_id = am.id )'
SET @join = @join + ' INNER JOIN (SELECT * FROM products WHERE deleted_flag = 0) AS p ON ( p.id = r.product_id ) '
SET @join = @join + ' INNER JOIN products_item_categories pic ON ( pic.product_id = p.id ) '
SET @join = @join + ' INNER JOIN view_item_category_keys vick ON ( vick.item_id = pic.item_category_id ) '
-- クチコミ履歴(カテゴリのみ)(reviews)
END ELSE IF @review_category_s IS NOT NULL OR @review_category_m IS NOT NULL OR @review_category_l IS NOT NULL BEGIN
/*#32975
SET @join = @join + ' INNER JOIN (SELECT * FROM reviews WHERE deleted_flag = 0) AS r ON ( r.at_member_id = am.id )'*/
SET @join = @join + ' INNER JOIN (SELECT * FROM reviews WHERE description_existence = 1 AND draft_flag = 0 AND deleted_flag = 0) AS r ON ( r.at_member_id = am.id )'
SET @join = @join + ' INNER JOIN products_item_categories pic ON ( pic.product_id = r.product_id ) '
SET @join = @join + ' INNER JOIN view_item_category_keys vick ON ( vick.item_id = pic.item_category_id ) '
-- クチコミ履歴(商品・ブランドのみ)・感謝数(reviews)
END ELSE IF @review_product_id IS NOT NULL OR @review_brand_id IS NOT NULL OR @thanks_count IS NOT NULL OR @review_period IS NOT NULL OR @recommend_from IS NOT NULL OR @recommend_to IS NOT NULL BEGIN
/*#32975
SET @join = @join + ' INNER JOIN (SELECT * FROM reviews WHERE deleted_flag = 0) AS r ON ( r.at_member_id = am.id )'*/
SET @join = @join + ' INNER JOIN (SELECT * FROM reviews WHERE description_existence = 1 AND draft_flag = 0 AND deleted_flag = 0) AS r ON ( r.at_member_id = am.id )'
END
-- 性別、居住地域、職業
-- [緊急対応] 特定都道府県除外 2011.03.30
-- IF @sex IS NOT NULL OR @prefecture IS NOT NULL OR @job IS NOT NULL BEGIN
SET @join = @join + ' INNER JOIN view_service_entries vse ON ( vm.id = vse.member_id ) '
SET @join = @join + ' INNER JOIN view_profiles vp ON ( vse.profile_id = vp.id AND vse.service_id = 1) '
-- END
-- 嗜好性
IF @cosme_type IS NOT NULL BEGIN
SET @join = @join + ' INNER JOIN (SELECT DISTINCT amcp.at_member_id FROM at_members_cosmetic_preferences amcp WHERE amcp.cosmetic_preference_id IN (' + @cosme_type + ') ) AS cp ON cp.at_member_id = am.id '
END
-- ブログ
IF @blog_use = '1' BEGIN
SET @join = @join + ' INNER JOIN at_member_profiles amp ON ( amp.at_member_id = am.id ) '
END
RETURN @join
END