CREATE FUNCTION [dbo].[relate_tag] (
@target_type INT,
@target_id INT
)
RETURNS @rel_table TABLE(target_type INT , target_id INT,cnt INT,name VARCHAR(100))
AS
BEGIN
DECLARE @temp_table TABLE(review_id nvarchar(40) not null, product_id nvarchar(40) not null)
IF @target_type = 1 BEGIN
INSERT INTO @temp_table SELECT DISTINCT fr.id as review_id, fr.product_id
FROM item_category_keys as ick
INNER JOIN products_item_categories as pic WITH(NOLOCK)
ON pic.item_category_id = ick.item_category_id
AND pic.deleted_flag = 0
INNER JOIN filtered_reviews as fr WITH(NOLOCK)
ON fr.product_id = pic.product_id
AND fr.draft_flag = 0 AND fr.display_date IS NOT NULL
WHERE ick.item_category_key = @target_id AND ick.deleted_flag = 0
AND DATEADD(month, -3, SYSDATETIME()) <= fr.display_date
END
IF @target_type = 2 BEGIN
INSERT INTO @temp_table SELECT DISTINCT fr.id as review_id, fr.product_id
FROM ingredients as i WITH(NOLOCK)
INNER JOIN products_ingredients as pi WITH(NOLOCK)
ON pi.ingredient_id = i.id
AND pi.deleted_flag = 0
INNER JOIN filtered_reviews as fr WITH(NOLOCK)
ON fr.product_id = pi.product_id
AND fr.draft_flag = 0 AND fr.display_date IS NOT NULL
WHERE i.id = @target_id AND i.deleted_flag = 0
AND DATEADD(month, -3, SYSDATETIME()) <= fr.display_date
END
IF @target_type = 3 BEGIN
INSERT INTO @temp_table SELECT DISTINCT fr.id as review_id, fr.product_id
FROM reviews_effects as re
INNER JOIN filtered_reviews as fr
ON fr.id = re.review_id
AND fr.draft_flag = 0 AND fr.display_date IS NOT NULL
WHERE re.effect_id = @target_id AND re.deleted_flag = 0
AND DATEADD(month, -3, SYSDATETIME()) <= fr.display_date
END
IF @target_type = 4 BEGIN
INSERT INTO @temp_table SELECT DISTINCT fr.id as review_id, fr.product_id
FROM reviews_tags as rt WITH(NOLOCK)
INNER JOIN filtered_reviews as fr WITH(NOLOCK)
ON fr.id = rt.review_id
AND fr.draft_flag = 0 AND fr.display_date IS NOT NULL
WHERE rt.tag_id = @target_id AND rt.deleted_flag = 0
AND DATEADD(month, -3, SYSDATETIME()) <= fr.display_date
END
IF @target_type = 5 BEGIN
INSERT INTO @temp_table SELECT DISTINCT fr.id as review_id, fr.product_id
FROM pickup_keywords as p WITH(NOLOCK)
INNER JOIN products_pickup_keywords as ppk WITH(NOLOCK)
ON ppk.pickup_keyword_id = p.id
AND ppk.deleted_flag = 0
INNER JOIN filtered_reviews as fr WITH(NOLOCK)
ON fr.product_id = ppk.product_id
AND fr.draft_flag = 0 AND fr.display_date IS NOT NULL
WHERE p.id = @target_id AND p.deleted_flag = 0
AND DATEADD(month, -3, SYSDATETIME()) <= fr.display_date
END
INSERT INTO @rel_table
SELECT 4 as target_type,
rtg.tag_id as id,
COUNT(rtg.tag_id) as cnt,
tg.name
FROM reviews_tags rtg
inner join tags tg
on rtg.tag_id = tg.id and tg.deleted_flag = 0
inner join @temp_table as tr
on tr.review_id = rtg.review_id
GROUP BY rtg.tag_id, tg.name
INSERT INTO @rel_table
SELECT 3 as target_type,
rvef.effect_id as id,
COUNT(rvef.effect_id) as cnt,
ef.name as effect_name
FROM reviews_effects as rvef
inner join effects as ef
on ef.id = rvef.effect_id and rvef.deleted_flag = 0
inner join @temp_table as tr
on tr.review_id = rvef.review_id
GROUP BY rvef.effect_id, ef.name
INSERT INTO @rel_table
SELECT 2 as target_type,
ping.ingredient_id as id,
COUNT(ping.ingredient_id) as cnt,
ing.name as ingredient_name
FROM products_ingredients as ping
inner join ingredients as ing
on ing.id = ping.ingredient_id and ping.deleted_flag = 0
inner join @temp_table as tr
on tr.product_id = ping.product_id
GROUP BY ping.ingredient_id, ing.name
INSERT INTO @rel_table
SELECT 1 as target_type,
pic.item_category_id as id,
COUNT(pic.item_category_id) as cnt,
ic.name
FROM products_item_categories as pic
inner join item_categories as ic
on ic.id = pic.item_category_id
inner join @temp_table as tr
on tr.product_id = pic.product_id
GROUP BY pic.item_category_id, ic.name
delete @rel_table where target_type = @target_type AND target_id = @target_id
RETURN
END;