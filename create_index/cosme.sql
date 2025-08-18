USE [cosme]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_point_passbook_balances_src]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_point_passbook_balances_src]
(
	[point_passbook_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_at_member_point_balances]'))
EXEC dbo.sp_executesql @statement = N'
-- ビューティポイント集計ビュー
CREATE VIEW [dbo].[view_at_member_point_balances] (at_member_id, point_passbook_id,
                                           balance)
AS
SELECT m.id, h.id, src.bp_sum + h.rebalanced_bp + h.expired_bp
    FROM at_members m
        INNER JOIN point_passbooks h
            ON m.id = h.at_member_id AND h.deleted_flag = 0
        INNER JOIN view_point_passbook_balances_src src WITH (NOEXPAND)
            ON h.id = src.point_passbook_id
    WHERE m.deleted_flag = 0
      AND h.suspend_flag = 0;
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_at_member_profiles]'))
EXEC dbo.sp_executesql @statement = N'
CREATE VIEW [dbo].[view_at_member_profiles]
AS
SELECT                  am.id AS at_member_id, p.birthday, p.sex, p.name_kanji1, p.name_kanji2, p.name_kana1, p.name_kana2, p.zip_code1, p.zip_code2, p.address1, 
                                  p.address2, p.telephone, p.job_id, p.prefecture_id
FROM                     is_member.dbo.profiles AS p INNER JOIN
                                  dbo.at_members AS am INNER JOIN
                                  is_member.dbo.members AS m ON am.istyle_id = m.user_id INNER JOIN
                                  is_member.dbo.service_entries AS se ON m.id = se.member_id ON p.id = se.profile_id
WHERE                   (se.service_id = 1) AND (se.delete_flag = 0) AND (m.delete_flag = 0) AND (am.deleted_flag = 0) AND (ISNULL(p.name_kanji1, '''') <> '''')

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_at_member_supporter_counts]'))
EXEC dbo.sp_executesql @statement = N'
-- fan数を集計する表
CREATE VIEW [dbo].[view_at_member_supporter_counts]
    --WITH SCHEMABINDING
AS
    SELECT
        am.id AS at_member_id,
        COUNT_BIG(*) AS count
    FROM dbo.at_members am
    INNER JOIN dbo.at_members_at_members AS amam
        ON amam.favorite_at_member_id = am.id AND amam.deleted_flag = 0
    INNER JOIN dbo.at_members AS fan
        ON amam.at_member_id = fan.id AND fan.deleted_flag = 0
    WHERE am.deleted_flag = 0
    GROUP BY am.id
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_boards_summaries]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_at_members_boards_summaries] AS
SELECT
    amb.board_id, COUNT(amb.board_id) AS count
FROM dbo.at_members_boards amb
INNER JOIN dbo.at_members am ON
    amb.at_member_id = am.id
    AND am.deleted_flag = 0
WHERE
    amb.deleted_flag = 0
GROUP BY
    amb.board_id
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_brands_summaries]'))
EXEC dbo.sp_executesql @statement = N'

CREATE VIEW [dbo].[view_at_members_brands_summaries]
    WITH SCHEMABINDING
AS
select brand_id, COUNT_BIG(*) as count
from dbo.at_members_brands amb
inner join dbo.at_members am
ON amb.at_member_id = am.id AND am.deleted_flag = 0
where amb.deleted_flag = 0
group by amb.brand_id;


' 
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_brands_summaries]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_at_members_brands_summaries]
(
	[brand_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_concerns_summaries_for_beautist]'))
EXEC dbo.sp_executesql @statement = N'
-- キーワード別クリップ件数集計ビュー(indexed)
CREATE VIEW [dbo].[view_at_members_concerns_summaries_for_beautist]
    WITH SCHEMABINDING
AS
    SELECT 
        concern_id, 
        COUNT_BIG(*) AS count
    FROM dbo.at_members_concerns amc
    INNER JOIN dbo.at_members am
        ON amc.at_member_id = am.id AND am.deleted_flag = 0
    INNER JOIN dbo.at_member_post_stats amps
        ON amps.at_member_id = am.id AND amps.post_type = 0 
    WHERE amc.deleted_flag = 0
    GROUP BY amc.concern_id
' 
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_concerns_summaries_for_beautist]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_at_members_concerns_summaries_for_beautist]
(
	[concern_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_products_summaries]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_at_members_products_summaries]
    WITH SCHEMABINDING
AS
SELECT product_id, COUNT_BIG(*) AS count
    FROM dbo.at_members_products amp
        INNER JOIN dbo.at_members am
            ON amp.at_member_id = am.id AND am.deleted_flag = 0
    WHERE amp.deleted_flag = 0
    GROUP BY amp.product_id;
' 
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_products_summaries]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_at_members_products_summaries]
(
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER OFF
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_review_effects]'))
EXEC dbo.sp_executesql @statement = N'
CREATE VIEW [dbo].[view_at_members_review_effects] AS 
SELECT
	r.at_member_id
	, re.effect_id
FROM reviews r
INNER JOIN reviews_effects re
		ON re.review_id = r.id
	   AND re.deleted_flag = 0
WHERE 
	  r.deleted_flag = 0
  AND r.description_existence = 1
  AND r.site_type = 0
GROUP BY r.at_member_id, re.effect_id

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_review_item_categories]'))
EXEC dbo.sp_executesql @statement = N'


CREATE VIEW [dbo].[view_at_members_review_item_categories]
  
AS
  SELECT
    r.at_member_id
    , pic.item_category_id
  FROM dbo.reviews r
  INNER JOIN dbo.products_item_categories pic
    ON pic.product_id = r.product_id
    AND pic.deleted_flag = 0
  WHERE
    r.deleted_flag = 0
    AND r.site_type = 0
    AND r.description_existence = 1
  GROUP BY r.at_member_id, pic.item_category_id



' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_black_alliance_members]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_black_alliance_members] AS SELECT * FROM [is_member].[dbo].[black_alliance_members]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_black_members]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_black_members] AS SELECT * FROM [is_member].[dbo].[black_members]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_board_category_tags_summaries]'))
EXEC dbo.sp_executesql @statement = N'


CREATE VIEW [dbo].[view_board_category_tags_summaries]
    ( board_category_id,                -- chieco カテゴリ ID
      tag_id,                           -- タグ ID
      tag_name,                         -- タグ名
      use_count,                        -- 使用回数
      display_order )                   -- 表示順  (小さいものほど頻出タグ)
 AS
    WITH base (category_id, board_id)
    AS (SELECT c.id, b.id
            FROM board_categories c
                INNER JOIN boards_board_categories bbc ON c.id = bbc.board_category_id 
                                                    AND bbc.deleted_flag = 0
                INNER JOIN boards b ON bbc.board_id = b.id 
                                    AND b.deleted_flag = 0
            WHERE c.parent_id <> 0 
            AND c.deleted_flag = 0),
    extract_base (board_category_id, tag_id, tag_name) 
    AS (SELECT base.category_id, t.id, t.name
            FROM base
            INNER JOIN boards_tags bt ON base.board_id = bt.board_id 
                                    AND bt.deleted_flag = 0
            INNER JOIN tags t ON bt.tag_id = t.id 
                            AND t.deleted_flag = 0
    UNION ALL
    SELECT base.category_id, t.id, t.name
        FROM base
        INNER JOIN board_replies br ON base.board_id = br.board_id 
                                AND br.deleted_flag = 0
        INNER JOIN board_replies_tags btr ON br.id = btr.board_reply_id 
                            AND btr.deleted_flag = 0
        INNER JOIN tags t ON btr.tag_id = t.id 
                        AND t.deleted_flag = 0)
    SELECT board_category_id, 
        tag_id, 
        tag_name, 
        use_count,
       ROW_NUMBER()
        OVER ( PARTITION BY board_category_id
               ORDER BY use_count DESC , tag_id )
    FROM
    (SELECT *, COUNT(*) use_count
        FROM extract_base
        GROUP BY board_category_id, tag_id, tag_name) extract

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_boards_for_search]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_boards_for_search]( id, date, generation, age_category )
    WITH SCHEMABINDING
AS
SELECT id, created_at,
       CASE WHEN 10 <= then_age AND then_age <= 19 THEN 1
            WHEN 20 <= then_age AND then_age <= 24 THEN 2
            WHEN 25 <= then_age AND then_age <= 29 THEN 3
            WHEN 30 <= then_age AND then_age <= 34 THEN 4
            WHEN 35 <= then_age AND then_age <= 39 THEN 5
            WHEN 40 <= then_age AND then_age <= 49 THEN 6
            WHEN 50 <= then_age                    THEN 7 END,
       CASE WHEN then_age > 59 THEN 59 ELSE then_age END
    FROM dbo.boards
    WHERE subject_type = 1 AND deleted_flag = 0;
' 
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_boards_for_search]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_boards_for_search]
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_careers]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_careers] AS SELECT * FROM [is_member].[dbo].[careers]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_category_crosses_products]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_category_crosses_products]( master_id, slave_id, product_id )
    WITH SCHEMABINDING
 AS SELECT master_id, slave_id, pic1.product_id
        FROM dbo.item_categories_item_categories cc
            INNER JOIN dbo.products_item_categories pic1
                ON cc.master_id = pic1.item_category_id AND
                   pic1.deleted_flag = 0
            INNER JOIN dbo.products_item_categories pic2
                ON cc.slave_id = pic2.item_category_id AND
                   pic2.deleted_flag = 0
        WHERE pic1.product_id = pic2.product_id
          AND cc.deleted_flag = 0;
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_cosmecom_mobileuser]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_cosmecom_mobileuser] AS SELECT * FROM [is_member].[dbo].[cosmecom_mobileuser]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_domains]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_domains] AS SELECT * FROM [is_member].[dbo].[domains]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_his_logins]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_his_logins] AS SELECT * FROM [is_member].[dbo].[his_logins]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_item_category_keys]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_item_category_keys]( item_key, item_id, misc_flag )
 AS SELECT id, id, misc_flag
        FROM dbo.item_categories
        WHERE deleted_flag = 0
    UNION
    SELECT ic_p.id, ic_c.id, ic_c.misc_flag
        FROM dbo.item_categories ic_c               -- 子カテゴリ
            INNER JOIN dbo.item_categories ic_p     -- 親カテゴリ
                ON ic_c.parent_id = ic_p.id AND ic_p.deleted_flag = 0
        WHERE ic_c.deleted_flag = 0
    UNION
    SELECT ic_g.id, ic_c.id, ic_c.misc_flag
        FROM dbo.item_categories ic_c               -- 子カテゴリ
            INNER JOIN dbo.item_categories ic_p     -- 親カテゴリ
                ON ic_c.parent_id = ic_p.id AND ic_p.deleted_flag = 0
            INNER JOIN dbo.item_categories ic_g     -- 親の親カテゴリ
                ON ic_p.parent_id = ic_g.id AND ic_g.deleted_flag = 0
        WHERE ic_c.deleted_flag = 0;
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_jobs]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_jobs] AS SELECT * FROM [is_member].[dbo].[jobs]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_maker_color_code_vote_histories_summaries]'))
EXEC dbo.sp_executesql @statement = N'/*
 * 色いいね集計VIEW
 */

CREATE VIEW [dbo].[view_maker_color_code_vote_histories_summaries]
  WITH SCHEMABINDING
AS
  SELECT
    product_grade_sku_id,
    COUNT_BIG(*) AS cnt
  FROM dbo.maker_color_code_vote_histories
  WHERE
    deleted_flag = 0
  GROUP BY product_grade_sku_id
' 
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_maker_color_code_vote_histories_summaries]') AND name = N'PK_view_maker_color_code_vote_histories_summaries')
CREATE UNIQUE CLUSTERED INDEX [PK_view_maker_color_code_vote_histories_summaries] ON [dbo].[view_maker_color_code_vote_histories_summaries]
(
	[product_grade_sku_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_mbl_mailmagazines]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_mbl_mailmagazines] AS SELECT * FROM [is_member].[dbo].[mbl_mailmagazines]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_members]'))
EXEC dbo.sp_executesql @statement = N'
CREATE VIEW [dbo].[view_members] AS SELECT * FROM [is_member].[dbo].[members]

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_pc_mailmagazines]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_pc_mailmagazines] AS SELECT * FROM [is_member].[dbo].[pc_mailmagazines]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_permissions]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_permissions] AS SELECT * FROM [is_member].[dbo].[permissions]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_pickup_ranking_details]'))
EXEC dbo.sp_executesql @statement = N'
CREATE VIEW [dbo].[view_pickup_ranking_details] AS
    SELECT
        pickup_ranking_details.*,
        c.category_name                 -- ランキング種別名
    FROM pickup_ranking_details
        LEFT OUTER JOIN (
          -- アイテムカテゴリー
            SELECT
                ''item'' category_type,
                id category_id,
                name category_name
            FROM item_categories
            WHERE
                deleted_flag = 0
                AND misc_flag = 0
            UNION
          -- 効果・機能
            SELECT
                ''effect'' category_type,
                id category_id,
                alias category_name
            FROM effects
            WHERE
                deleted_flag = 0
                AND misc_flag = 0
            UNION
          -- 肌質
            SELECT
                ''skin'' category_type,
                id category_id,
                name category_name
            FROM skin_types
            WHERE
                deleted_flag = 0
                AND misc_flag = 0
            UNION
          -- 購入場所
            SELECT
            ''pchannel'' category_type,
            id category_id,
            name category_name
            FROM purchase_channels
            WHERE
                deleted_flag = 0
                AND misc_flag = 0
            UNION
          -- 成分特徴
            SELECT
                ''ingredient'' category_type,
                id category_id,
                name category_name
            FROM ingredients
            WHERE
                deleted_flag = 0
                AND display_order = 1
            UNION
          -- pickupキーワード
            SELECT
                ''pickupkeyword'' category_type,
                id category_id,
                name category_name
            FROM pickup_keywords
            WHERE
                deleted_flag = 0
                AND display_type <> 0
        ) c
        ON pickup_ranking_details.category_type = c.category_type
        AND pickup_ranking_details.category_id = c.category_id
    WHERE
        pickup_ranking_details.deleted_flag = 0
        AND pickup_ranking_details.category_type != ''age''
        AND pickup_ranking_details.category_type != ''generation''
    UNION
  -- 年齢
    SELECT
        *,
        category_name = case category_id
            when 59 then ''59歳～''
            else cast(category_id as varchar) + ''歳''
        end
    FROM pickup_ranking_details
    WHERE
        deleted_flag = 0
        AND category_type = ''age''
    UNION
  -- 年代
    SELECT
        *,
        category_name = case category_id
            when 1 then ''10代''
            when 2 then ''20代前半''
            when 3 then ''20代後半''
            when 4 then ''30代前半''
            when 5 then ''30代後半''
            when 6 then ''40代''
            when 7 then ''50代～''
            else cast(category_id as varchar)
        end
    FROM pickup_ranking_details
    WHERE
        deleted_flag = 0
        AND category_type = ''generation''


' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_prefectures]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_prefectures] AS SELECT * FROM [is_member].[dbo].[prefectures]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_product_buyinfo]'))
EXEC dbo.sp_executesql @statement = N'

CREATE VIEW [dbo].[view_product_buyinfo] AS
SELECT
    product_id,
    buy_flag,
    mbl_buy_flag,
    sp_buy_flag,
    url,
    mbl_url,
    sp_url,
    start_date,
    end_date,
    comment,
    cosmecom_flag,
    create_date   AS created_at,
    create_person AS created_by,
    creater_type  AS created_type,
    update_date   AS updated_at,
    update_person AS updated_by,
    updater_type  AS updated_type,
    delete_flag   AS deleted_flag
FROM affiliate.dbo.product_buyinfo


' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_product_review_full_info]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_product_review_full_info]( product_id, point, recommend_avg,
                                           review_count, latest_review_id ) AS
WITH rvp( product_id, point ) AS                        -- ポイント
     ( SELECT product_id, ROUND( SUM( recommend - o.recommend_avg ), 1 )
            FROM reviews
                INNER JOIN at_cosme_outlines o
                    ON o.now = 1
            WHERE draft_flag = 0 AND site_type = 0
              AND description_existence = 1
              AND display_date >= DATEDIFF( year, -2, CURRENT_TIMESTAMP )
              AND deleted_flag = 0
            GROUP BY product_id ),
     rva( product_id, recommend_avg ) AS                -- 平均おすすめ度
     ( SELECT product_id, ROUND( AVG( recommend * 1.0 ), 2 )
            FROM reviews
            WHERE draft_flag = 0 AND site_type = 0
              AND display_date >= DATEDIFF( year, -2, CURRENT_TIMESTAMP )
              AND deleted_flag = 0
            GROUP BY product_id ),
     rvc( product_id, review_count ) AS                 -- クチコミ件数
     ( SELECT product_id, COUNT(*)
            FROM reviews
            WHERE draft_flag = 0 AND site_type = 0
              AND description_existence = 1
              AND deleted_flag = 0
            GROUP BY product_id ),
     rvl( product_id, review_id, row_number ) AS        -- クチコミ順
     ( SELECT product_id, id,
              ROW_NUMBER() OVER ( PARTITION BY product_id
                                  ORDER BY display_date DESC )
            FROM reviews
            WHERE draft_flag = 0 AND site_type = 0
              AND description_existence = 1
              AND deleted_flag = 0 )
SELECT products.id, rvp.point, rva.recommend_avg,
       COALESCE( rvc.review_count, 0 ),
       rvl.review_id
    FROM products
        LEFT JOIN rvp ON products.id = rvp.product_id
        LEFT JOIN rva ON products.id = rva.product_id
        LEFT JOIN rvc ON products.id = rvc.product_id
        LEFT JOIN rvl ON products.id = rvl.product_id AND rvl.row_number = 1
    WHERE products.deleted_flag = 0;
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_product_review_info]'))
EXEC dbo.sp_executesql @statement = N'
CREATE VIEW [dbo].[view_product_review_info]
                ( product_id,           -- 商品 ID
                  point,                -- ポイント
                  recommend_avg )       -- 平均おすすめ度
AS
SELECT 
	pr.product_id,
    pr.point,
    pr.recommend_avg
FROM product_review_info pr

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_product_review_info_src]'))
EXEC dbo.sp_executesql @statement = N'-- ソース表
CREATE VIEW [dbo].[view_product_review_info_src]
                ( product_id,           -- 商品ID
                  row_count,            -- 商品に対応する reviews の列数
                  point_target_count,   -- ポイント集計対象クチコミ数
                  point,                -- ポイント
                  recommend_count,      -- 評価件数
                  recommend_sum )       -- 評価和
    WITH SCHEMABINDING
AS
SELECT pro.id,
       COUNT_BIG(*),
       SUM( ISNULL( CASE WHEN recommend IS NOT NULL
                         THEN description_existence END, 0 ) ),
       SUM( ISNULL( recommend - CASE WHEN description_existence=1
                                     THEN ag.recommend_avg END, 0 ) ),
       COUNT_BIG( recommend ),
       SUM( ISNULL( recommend, 0 ) )
    FROM dbo.products pro, dbo.filtered_reviews rv, dbo.recommend_average ag
    WHERE pro.id = rv.product_id
      AND pro.deleted_flag = 0
      AND rv.draft_flag = 0
    GROUP BY pro.id;
' 
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_product_review_info_src]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_product_review_info_src]
(
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_product_selling_date]'))
EXEC dbo.sp_executesql @statement = N'
CREATE VIEW [dbo].[view_product_selling_date]( brand_id, product_id,
                                       selling_date, selling_date_index )
AS
WITH sdate( brand_id, product_id, selling_date, row_number ) AS
     ( SELECT b.id, pro.id, pgs.content,
              ROW_NUMBER()
                OVER ( PARTITION BY b.id, pro.id ORDER BY pgs.content DESC )
            FROM brands b
                INNER JOIN products pro
                    ON b.id = pro.brand_id AND pro.deleted_flag = 0
                INNER JOIN product_grades pg
                    ON pro.id = pg.product_id AND pg.deleted_flag = 0 AND
                       pg.available = 1 AND pg.display_order <> 0
                INNER JOIN product_grades_specifics pgs
                    ON pg.id = pgs.product_grade_id AND
                       pgs.deleted_flag = 0 AND
                       pgs.specific_id = 1000
            WHERE b.deleted_flag = 0 )
SELECT brand_id, product_id, CAST(selling_date AS DATE),
       ROW_NUMBER()
        OVER ( PARTITION BY brand_id
               ORDER BY selling_date DESC, product_id DESC )
    FROM sdate
    WHERE row_number = 1;

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_product_tags_summaries]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_product_tags_summaries]
    ( product_id,                       -- chieco カテゴリ商品 ID
      tag_id,                           -- タグ ID
      --
      tag_name,                         -- タグ名
      --
      use_count,                        -- 使用回数
      display_order )                   -- 表示順  (小さいものほど頻出タグ)
 AS
WITH stat( product_id, tag_id, tag_name, use_count )
     AS ( SELECT pro.id, t.id, t.name, COUNT(*)
            FROM products pro
                INNER JOIN reviews rv
                    ON pro.id = rv.product_id AND
                       rv.site_type = 0  AND rv.description_existence = 1 AND
                       rv.draft_flag = 0 AND rv.deleted_flag = 0
                INNER JOIN reviews_tags rt
                    ON rv.id = rt.review_id AND rt.deleted_flag = 0
                INNER JOIN tags t
                    ON rt.tag_id = t.id AND t.deleted_flag = 0
            WHERE pro.deleted_flag = 0
            GROUP BY pro.id, t.id, t.name )
SELECT product_id, tag_id, tag_name, use_count,
       ROW_NUMBER()
            OVER ( PARTITION BY product_id
                   ORDER BY use_count DESC, tag_id )
    FROM stat;
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_products_channels]'))
EXEC dbo.sp_executesql @statement = N'

CREATE VIEW [dbo].[view_products_channels]( product_id, id, name, use_count )
  WITH SCHEMABINDING
AS
    SELECT
        rv.product_id,
        pc.id,
        pc.name,
        COUNT_BIG(*)
    FROM dbo.reviews rv
    INNER JOIN dbo.purchase_channels pc
        ON rv.purchase_channel_id = pc.id AND pc.deleted_flag = 0
    WHERE rv.deleted_flag = 0
      AND rv.site_type = 0
      AND rv.draft_flag = 0
      AND rv.description_existence = 1
    GROUP BY rv.product_id, pc.id, pc.name;
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_products_effects]'))
EXEC dbo.sp_executesql @statement = N'
--
-- モバイルの改修に伴うビューの追加.
-- masterおよび全てのフロント参照系に追加.
--

CREATE VIEW [dbo].[view_products_effects]( product_id, effect_id, use_count )
  WITH SCHEMABINDING
AS
SELECT rv.product_id, e.id, COUNT_BIG(*)
    FROM dbo.reviews rv
        INNER JOIN dbo.reviews_effects re
            ON rv.id = re.review_id AND re.deleted_flag = 0
        INNER JOIN dbo.effects e
            ON re.effect_id = e.id AND e.deleted_flag = 0 AND
e.display_order <> 0
    WHERE rv.deleted_flag = 0
      AND rv.site_type = 0
      AND rv.draft_flag = 0
      AND rv.description_existence = 1
    GROUP BY rv.product_id, e.id;
' 
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_products_effects]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_products_effects]
(
	[product_id] ASC,
	[effect_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_profiles]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_profiles] AS SELECT * FROM [is_member].[dbo].[profiles]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_receive_mail_type]'))
EXEC dbo.sp_executesql @statement = N'

CREATE VIEW [dbo].[view_receive_mail_type] AS SELECT member_id,receive_mail_type FROM [is_member].[dbo].[receive_mail_types]

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_reviews]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_reviews]( review_id,            -- 評価 ID
                          review_content_id,   -- クチコミID(null:クチコミなし)
                          brand_id,
                          product_id,
                          at_member_id,
                          then_skin_type_id,
                          then_hair_type_id,
                          then_hair_volume_id,
                          purchase_channel_id,
                          then_age,
                          then_age_category,    -- キーワード用年齢
                          then_generation,
                          repeat_flag,
                          sample_flag,
                          black_flag,           -- 商品ﾗﾝｷﾝｸﾞ対象外(1)/通常(0)
                          date,                 -- 評価・クチコミ日
                          recommend,            -- おすすめ度
                          has_content,          -- クチコミがある(1)/ない(NULL)
                          favorite_points )     -- クチコミ感謝数
 AS SELECT rv.id,
           CASE WHEN description_existence = 1 THEN rv.id END,
           brand_id,
           product_id,
           at_member_id,
           then_skin_type_id,
           then_hair_type_id,
           then_hair_volume_id,
           purchase_channel_id,
           then_age,
           then_age_category,
           then_generation,
           repeat_flag,
           sample_flag,
           black_flag,
           display_date,
           recommend,
           CASE WHEN description_existence = 1 THEN 1 END,
           favorite_points
        FROM dbo.products pro
            INNER JOIN dbo.reviews rv
                ON pro.id = rv.product_id
        WHERE pro.deleted_flag = 0
          AND rv.deleted_flag = 0
          AND rv.site_type = 0
          AND rv.draft_flag = 0;
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_reviews_item_categories]'))
EXEC dbo.sp_executesql @statement = N'
CREATE VIEW [dbo].[view_reviews_item_categories]( review_id, item_category_id,
                                          display_date, _count )
    WITH SCHEMABINDING
AS SELECT rv.id, ick.item_category_key, rv.display_date, COUNT_BIG(*)
    FROM dbo.filtered_reviews rv
        INNER JOIN dbo.products pro
            ON rv.product_id = pro.id AND pro.deleted_flag = 0
        INNER JOIN dbo.products_item_categories pic
            ON pro.id = pic.product_id AND pic.deleted_flag = 0
        INNER JOIN dbo.item_category_keys ick
            ON pic.item_category_id = ick.item_category_id AND
               ick.deleted_flag = 0
    WHERE rv.draft_flag = 0 AND rv.description_existence = 1
    GROUP BY rv.id, ick.item_category_key, rv.display_date;
' 
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_reviews_item_categories]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_reviews_item_categories]
(
	[review_id] ASC,
	[item_category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_reviews_with_description]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_reviews_with_description]
                ( review_id,                -- クチコミ ID
                  brand_id,
                  product_id,
                  at_member_id,
                  then_skin_type_id,
                  then_hair_type_id,
                  then_hair_volume_id,
                  purchase_channel_id,
                  then_age,
                  then_age_category,        -- キーワード用年齢
                  then_generation,
                  repeat_flag,
                  sample_flag,
                  black_flag,               -- 商品ﾗﾝｷﾝｸﾞ対象外(1)/通常(0)
                  date,                     -- 評価・クチコミ日
                  recommend,                -- おすすめ度
                  favorite_points )         -- クチコミ感謝数
 AS SELECT rv.id,
           brand_id,
           product_id,
           at_member_id,
           then_skin_type_id,
           then_hair_type_id,
           then_hair_volume_id,
           purchase_channel_id,
           then_age,
           then_age_category,
           then_generation,
           repeat_flag,
           sample_flag,
           black_flag,
           display_date,
           recommend,
           favorite_points
        FROM dbo.products pro
            INNER JOIN dbo.reviews rv
                ON pro.id = rv.product_id
        WHERE pro.deleted_flag = 0
          AND rv.deleted_flag = 0
          AND rv.site_type = 0
          AND rv.draft_flag = 0
          AND description_existence = 1;
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_service_entries]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_service_entries] AS SELECT * FROM [is_member].[dbo].[service_entries]
' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_service_site]'))
EXEC dbo.sp_executesql @statement = N'





CREATE VIEW [dbo].[view_service_site] AS
SELECT
    [service_site_id],
    [service_id],
    [shop_name],
    [login_id],
    [password],
    [afl_kind],
    [site_url],
    [a8id],
    [a8pass],
    [a8mat],
    [aid],
    [linkshare],
    [comment],
    [pr_comment],
    [disp_no],
    [url_generation_id],
    create_date   AS created_at,
    create_person AS created_by,
    creater_type  AS created_type,
    update_date   AS updated_at,
    update_person AS updated_by,
    updater_type  AS updated_type,
    delete_flag   AS deleted_flag,
    mall_name     AS mall_name
FROM affiliate.dbo.service_site





' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_service_site_text]'))
EXEC dbo.sp_executesql @statement = N'
CREATE VIEW [dbo].[view_service_site_text] AS
SELECT
    [service_site_id],
	[start_date],
	[end_date],
	[comment_type],
	[comment],
	[url],
	[mbl_url],
	[create_date]   AS created_at,
	[create_person] AS created_by,
	[creater_type]  AS created_type,
	[update_date]   AS updated_at,
	[update_person] AS updated_by,
	[updater_type]  AS updated_type,
	[delete_flag]   AS deleted_flag,
	[sp_url]		AS sp_url
FROM affiliate.dbo.servicesite_text

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_servicesite_brand]'))
EXEC dbo.sp_executesql @statement = N'
CREATE VIEW [dbo].[view_servicesite_brand] AS
SELECT [service_site_id]
      ,[brand_id]
      ,[create_date]   AS created_at
      ,[create_person] AS created_by
      ,[creater_type]  AS created_type
      ,[update_date]   AS updated_at
      ,[update_person] AS updated_by
      ,[updater_type]  AS updated_type
      ,[delete_flag]   AS deleted_flag
FROM [affiliate].[dbo].[servicesite_brand]

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_servicesite_brand_text]'))
EXEC dbo.sp_executesql @statement = N'

CREATE VIEW [dbo].[view_servicesite_brand_text] AS
SELECT [service_site_id]
      ,[servicesite_brand_id]
      ,[start_date]
      ,[end_date]
      ,[comment_type]
      ,[comment]
      ,[url]
      ,[mbl_url]
      ,[create_date]   AS created_at
      ,[create_person] AS created_by
      ,[creater_type]  AS created_type
      ,[update_date]   AS updated_at
      ,[update_person] AS updated_by
      ,[updater_type]  AS updated_type
      ,[delete_flag]   AS deleted_flag
      ,[sp_url]		   AS sp_url
FROM [affiliate].[dbo].[servicesite_brand_text]


' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_servicesite_product]'))
EXEC dbo.sp_executesql @statement = N'

CREATE VIEW [dbo].[view_servicesite_product] AS
SELECT
    product_id,
    service_site_id,
    affiliate_id,
    start_date,
    end_date,
    link,
    buy_flag,
    comment,
    create_date   AS created_at,
    create_person AS created_by,
    creater_type  AS created_type,
    update_date   AS updated_at,
    update_person AS updated_by,
    updater_type  AS updated_type,
    delete_flag   AS deleted_flag
FROM affiliate.dbo.servicesite_product

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_tags_contents_from_external_articles]'))
EXEC dbo.sp_executesql @statement = N'

CREATE VIEW [dbo].[view_tags_contents_from_external_articles]
  WITH SCHEMABINDING
AS
SELECT
  ea.ext_article_id, 
  CASE
    WHEN ea.additional_item_1 = ''ct-feature''       THEN 1
    WHEN ea.additional_item_1 = ''ct-bijyoshi''      THEN 3
    WHEN ea.additional_item_1 = ''ct-matome''        THEN 7
    WHEN ea.additional_item_1 = ''ct-cchan''         THEN 8
    WHEN ea.additional_item_1 = ''ct-versatile''     THEN 9
    WHEN ea.additional_item_1 = ''ct-ispot-matome''  THEN 10
    WHEN ea.additional_item_1 = ''biche''            THEN 11
    WHEN ea.additional_item_1 = ''ct-abeauty''       THEN 12
    WHEN ea.additional_item_1 = ''ct-feat-contents'' THEN 14
    WHEN ea.additional_item_1 = ''ct-atdiet''        THEN 15
    WHEN ea.additional_item_1 = ''ct-howto''         THEN 16
    WHEN ea.additional_item_1 = ''ct-howtovideo''    THEN 17
    WHEN ea.additional_item_1 = ''ct-bestcosme''     THEN 18
    ELSE 0
  END as contentType,
  tt.tags_id, 
  ea.title, 
  ea.description, 
  ea.image_url, 
  ea.article_url, 
  ea.start_at, 
  ea.end_at
FROM
  dbo.tags_external_articles ea
INNER JOIN
  dbo.tags_external_articles_imports imp on imp.ext_article_type =ea.ext_article_type
AND
  ea.import_no =imp.latest_import_no  
AND
  imp.deleted_flag =0
INNER JOIN
  dbo.tags_external_articles_tags et on et.ext_article_id =ea.ext_article_id
AND
  et.ext_article_type =ea.ext_article_type
AND
  et.import_no =imp.latest_import_no
AND
  et.deleted_flag =0
INNER JOIN
  dbo.tags_to_external_tags tt on tt.external_tags_id =et.external_tags_id
AND
  tt.ext_article_type =ea.ext_article_type
AND
  tt.deleted_flag =0
WHERE
  ea.deleted_flag =0

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_total_brand_count]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_total_brand_count]( deleted_flag, brand_count )
    WITH SCHEMABINDING
AS
SELECT deleted_flag, COUNT_BIG(*)
    FROM dbo.brands b
    WHERE deleted_flag = 0
    GROUP BY deleted_flag
' 
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_total_brand_count]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_total_brand_count]
(
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_total_product_count]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_total_product_count]( deleted_flag, product_count )
    WITH SCHEMABINDING
AS
SELECT pro.deleted_flag, COUNT_BIG(*)
    FROM dbo.brands b
            INNER JOIN dbo.products pro
                ON b.id = pro.brand_id
    WHERE b.deleted_flag = 0 AND pro.deleted_flag = 0
    GROUP BY pro.deleted_flag
' 
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_total_product_count]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_total_product_count]
(
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_total_review_count]'))
EXEC dbo.sp_executesql @statement = N'CREATE VIEW [dbo].[view_total_review_count]( draft_flag, description_existence,
                                     review_count )
    WITH SCHEMABINDING
AS
SELECT draft_flag, description_existence, COUNT_BIG(*)
    FROM dbo.reviews rv
    WHERE draft_flag = 0 AND description_existence = 1
    GROUP BY draft_flag, description_existence;
' 
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_total_review_count]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_total_review_count]
(
	[draft_flag] ASC,
	[description_existence] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_appeal_products]') AND name = N'index_ad_id')
CREATE NONCLUSTERED INDEX [index_ad_id] ON [dbo].[ad_appeal_products]
(
	[ad_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_ebis_client]') AND name = N'index_brand_id')
CREATE NONCLUSTERED INDEX [index_brand_id] ON [dbo].[ad_ebis_client]
(
	[brand_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_enquetes]') AND name = N'index_ad_id_for_ad_enquetes')
CREATE NONCLUSTERED INDEX [index_ad_id_for_ad_enquetes] ON [dbo].[ad_enquetes]
(
	[ad_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_induction_schedules]') AND name = N'batch_updated')
CREATE NONCLUSTERED INDEX [batch_updated] ON [dbo].[ad_induction_schedules]
(
	[batch_updated] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_induction_schedules]') AND name = N'index_ad_id')
CREATE NONCLUSTERED INDEX [index_ad_id] ON [dbo].[ad_induction_schedules]
(
	[ad_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_induction_schedules]') AND name = N'index_deleted_flag')
CREATE NONCLUSTERED INDEX [index_deleted_flag] ON [dbo].[ad_induction_schedules]
(
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_induction_schedules]') AND name = N'index_replace_at')
CREATE NONCLUSTERED INDEX [index_replace_at] ON [dbo].[ad_induction_schedules]
(
	[replace_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_induction_schedules]') AND name = N'index_replace_at_batch_updated_deleted_flag')
CREATE NONCLUSTERED INDEX [index_replace_at_batch_updated_deleted_flag] ON [dbo].[ad_induction_schedules]
(
	[replace_at] ASC,
	[batch_updated] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_keywords]') AND name = N'by_keyword')
CREATE NONCLUSTERED INDEX [by_keyword] ON [dbo].[ad_keywords]
(
	[ad_id] ASC,
	[keyword] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_outside_banners]') AND name = N'index_ad_revision_id')
CREATE NONCLUSTERED INDEX [index_ad_revision_id] ON [dbo].[ad_outside_banners]
(
	[ad_revision_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_outside_contents]') AND name = N'index_ad_revision_id')
CREATE NONCLUSTERED INDEX [index_ad_revision_id] ON [dbo].[ad_outside_contents]
(
	[ad_revision_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_outside_contents]') AND name = N'index_upload_type')
CREATE NONCLUSTERED INDEX [index_upload_type] ON [dbo].[ad_outside_contents]
(
	[upload_type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_revisions]') AND name = N'_dta_index_ad_revisions_6_703341570__K2_K3D_K18_5')
CREATE NONCLUSTERED INDEX [_dta_index_ad_revisions_6_703341570__K2_K3D_K18_5] ON [dbo].[ad_revisions]
(
	[ad_id] ASC,
	[replace_at] DESC,
	[deleted_flag] ASC
)
INCLUDE([link_url]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_revisions]') AND name = N'available_revision')
CREATE NONCLUSTERED INDEX [available_revision] ON [dbo].[ad_revisions]
(
	[ad_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_revisions]') AND name = N'by_replace_at')
CREATE NONCLUSTERED INDEX [by_replace_at] ON [dbo].[ad_revisions]
(
	[ad_id] ASC,
	[replace_at] DESC,
	[id] DESC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_revisions]') AND name = N'index_outside_content_flag')
CREATE NONCLUSTERED INDEX [index_outside_content_flag] ON [dbo].[ad_revisions]
(
	[outside_content_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_socials]') AND name = N'_dta_index_ad_socials_6_2089214643__K19_K3_K2_K9_4_5_6_7_8')
CREATE NONCLUSTERED INDEX [_dta_index_ad_socials_6_2089214643__K19_K3_K2_K9_4_5_6_7_8] ON [dbo].[ad_socials]
(
	[deleted_flag] ASC,
	[brand_id] ASC,
	[ad_id] ASC,
	[favorite_lowest_number] ASC
)
INCLUDE([opened_at],[closed_at],[upload_id],[link_url],[text_s]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ads]') AND name = N'_dta_index_ads_6_463340715__K6_K1_K8')
CREATE NONCLUSTERED INDEX [_dta_index_ads_6_463340715__K6_K1_K8] ON [dbo].[ads]
(
	[brand_id] ASC,
	[id] ASC,
	[opened_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ads]') AND name = N'by_brand')
CREATE NONCLUSTERED INDEX [by_brand] ON [dbo].[ads]
(
	[brand_id] ASC,
	[opened_at] ASC
)
INCLUDE([closed_at]) 
WHERE ([induction_flag]=(1) AND [stop_flag]=(0) AND [deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ads]') AND name = N'by_date')
CREATE NONCLUSTERED INDEX [by_date] ON [dbo].[ads]
(
	[opened_at] ASC
)
INCLUDE([brand_id],[closed_at]) 
WHERE ([induction_flag]=(1) AND [stop_flag]=(0) AND [deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[alliance_enquete_tracking_infos]') AND name = N'index_alliance_enquete_tracking_infos')
CREATE NONCLUSTERED INDEX [index_alliance_enquete_tracking_infos] ON [dbo].[alliance_enquete_tracking_infos]
(
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[android_registration_ids]') AND name = N'IDX_android_registration_ids_001')
CREATE NONCLUSTERED INDEX [IDX_android_registration_ids_001] ON [dbo].[android_registration_ids]
(
	[device_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_cosme_store_stocks]') AND name = N'UQ_IDX_at_cosme_store_stocks_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_at_cosme_store_stocks_001] ON [dbo].[at_cosme_store_stocks]
(
	[original_store_id] ASC,
	[product_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_member_covers]') AND name = N'IDX_at_member_covers_001')
CREATE UNIQUE NONCLUSTERED INDEX [IDX_at_member_covers_001] ON [dbo].[at_member_covers]
(
	[istyle_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_member_mobile_auth_tokens]') AND name = N'IDX_at_member_mobile_auth_tokens_001')
CREATE NONCLUSTERED INDEX [IDX_at_member_mobile_auth_tokens_001] ON [dbo].[at_member_mobile_auth_tokens]
(
	[deleted_flag] ASC,
	[serial_no] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_member_post_stats]') AND name = N'IDX_at_member_post_stats_001')
CREATE NONCLUSTERED INDEX [IDX_at_member_post_stats_001] ON [dbo].[at_member_post_stats]
(
	[last_post_date] DESC,
	[post_type] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_member_post_stats]') AND name = N'_dta_index_at_member_post_stats_6_105155520__K3_K4_K2')
CREATE NONCLUSTERED INDEX [_dta_index_at_member_post_stats_6_105155520__K3_K4_K2] ON [dbo].[at_member_post_stats]
(
	[post_type] ASC,
	[last_post_date] ASC,
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_member_post_stats]') AND name = N'for_recent_members')
CREATE NONCLUSTERED INDEX [for_recent_members] ON [dbo].[at_member_post_stats]
(
	[last_post_date] DESC,
	[post_type] ASC,
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_member_post_stats]') AND name = N'for_recent_members2')
CREATE NONCLUSTERED INDEX [for_recent_members2] ON [dbo].[at_member_post_stats]
(
	[post_type] ASC,
	[at_member_id] ASC
)
INCLUDE([last_post_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_member_post_stats]') AND name = N'index_by_post_type')
CREATE NONCLUSTERED INDEX [index_by_post_type] ON [dbo].[at_member_post_stats]
(
	[post_type] ASC
)
INCLUDE([at_member_id],[last_post_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_member_profiles]') AND name = N'by_at_member')
CREATE NONCLUSTERED INDEX [by_at_member] ON [dbo].[at_member_profiles]
(
	[at_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_member_status]') AND name = N'UQ_IDX_at_member_status_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_at_member_status_001] ON [dbo].[at_member_status]
(
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'IDX_at_members_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_001] ON [dbo].[at_members]
(
	[deleted_flag] ASC
)
INCLUDE([id],[istyle_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'UQ_IDX_at_members_for_nickname')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_at_members_for_nickname] ON [dbo].[at_members]
(
	[nickname] ASC
)
WHERE ([nickname]<>'')
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'_dta_index_at_members_6_139147541__K1_3')
CREATE NONCLUSTERED INDEX [_dta_index_at_members_6_139147541__K1_3] ON [dbo].[at_members]
(
	[id] ASC
)
INCLUDE([nickname]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'_dta_index_at_members_6_139147541__K1_K23_3_4_10')
CREATE NONCLUSTERED INDEX [_dta_index_at_members_6_139147541__K1_K23_3_4_10] ON [dbo].[at_members]
(
	[id] ASC,
	[deleted_flag] ASC
)
INCLUDE([nickname],[birthday],[supporter_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'_dta_index_at_members_6_139147541__K2_K1_K23_K3_K7_K8_K6_4_9_10_11_12_25_27')
CREATE NONCLUSTERED INDEX [_dta_index_at_members_6_139147541__K2_K1_K23_K3_K7_K8_K6_4_9_10_11_12_25_27] ON [dbo].[at_members]
(
	[istyle_id] ASC,
	[id] ASC,
	[deleted_flag] ASC,
	[nickname] ASC,
	[hair_type_id] ASC,
	[hair_volume_id] ASC,
	[skin_type_id] ASC
)
INCLUDE([birthday],[review_count],[supporter_count],[message_order],[notification],[receive_community_mail],[notification_frequency]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'index_at_members')
CREATE NONCLUSTERED INDEX [index_at_members] ON [dbo].[at_members]
(
	[deleted_flag] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'index_at_members_for_member_recommend')
CREATE NONCLUSTERED INDEX [index_at_members_for_member_recommend] ON [dbo].[at_members]
(
	[skin_type_id] ASC,
	[hair_type_id] ASC,
	[hair_volume_id] ASC,
	[deleted_flag] ASC,
	[review_count] ASC
)
INCLUDE([id],[birthday]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'index_at_members_for_recommend_search_candidate')
CREATE NONCLUSTERED INDEX [index_at_members_for_recommend_search_candidate] ON [dbo].[at_members]
(
	[deleted_flag] ASC,
	[skin_type_id] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_at_members]') AND name = N'_dta_index_at_members_at_members_6_1547152557__K3_K8_K1_2')
CREATE NONCLUSTERED INDEX [_dta_index_at_members_at_members_6_1547152557__K3_K8_K1_2] ON [dbo].[at_members_at_members]
(
	[favorite_at_member_id] ASC,
	[updated_at] ASC,
	[id] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_at_members]') AND name = N'by_at_member')
CREATE NONCLUSTERED INDEX [by_at_member] ON [dbo].[at_members_at_members]
(
	[at_member_id] ASC,
	[favorite_at_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_boards]') AND name = N'by_at_member')
CREATE NONCLUSTERED INDEX [by_at_member] ON [dbo].[at_members_boards]
(
	[at_member_id] ASC,
	[board_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_brands]') AND name = N'IDX_at_members_brands_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_brands_001] ON [dbo].[at_members_brands]
(
	[brand_id] ASC
)
INCLUDE([at_member_id]) 
WHERE ([deleted_flag]=(0) AND [receive_mail]=(1))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_brands]') AND name = N'_dta_index_at_members_brands_6_2075154438__K2_K15_K3_K1_5')
CREATE NONCLUSTERED INDEX [_dta_index_at_members_brands_6_2075154438__K2_K15_K3_K1_5] ON [dbo].[at_members_brands]
(
	[at_member_id] ASC,
	[deleted_flag] ASC,
	[brand_id] ASC,
	[id] ASC
)
INCLUDE([receive_mail]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_brands]') AND name = N'by_at_member')
CREATE NONCLUSTERED INDEX [by_at_member] ON [dbo].[at_members_brands]
(
	[at_member_id] ASC,
	[brand_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_brands]') AND name = N'index_by_brand_id')
CREATE NONCLUSTERED INDEX [index_by_brand_id] ON [dbo].[at_members_brands]
(
	[brand_id] ASC,
	[at_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_clip_labels]') AND name = N'IDX_at_members_clip_labels_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_clip_labels_001] ON [dbo].[at_members_clip_labels]
(
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_concerns]') AND name = N'_dta_index_at_members_concerns_6_599061270__K2_K3_K1_K14')
CREATE NONCLUSTERED INDEX [_dta_index_at_members_concerns_6_599061270__K2_K3_K1_K14] ON [dbo].[at_members_concerns]
(
	[at_member_id] ASC,
	[concern_id] ASC,
	[id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_concerns]') AND name = N'index_at_members_concerns')
CREATE NONCLUSTERED INDEX [index_at_members_concerns] ON [dbo].[at_members_concerns]
(
	[concern_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_concerns]') AND name = N'index_by_concern_id')
CREATE NONCLUSTERED INDEX [index_by_concern_id] ON [dbo].[at_members_concerns]
(
	[concern_id] ASC,
	[at_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_cosmetic_preferences]') AND name = N'IDX_at_members_cosmetic_preferences_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_cosmetic_preferences_001] ON [dbo].[at_members_cosmetic_preferences]
(
	[deleted_flag] ASC,
	[cosmetic_preference_id] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_have_products]') AND name = N'index_by_istyle_id')
CREATE NONCLUSTERED INDEX [index_by_istyle_id] ON [dbo].[at_members_have_products]
(
	[istyle_id] ASC,
	[product_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_have_products]') AND name = N'index_by_product_id')
CREATE NONCLUSTERED INDEX [index_by_product_id] ON [dbo].[at_members_have_products]
(
	[product_id] ASC,
	[istyle_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_have_products_details]') AND name = N'IDX_at_members_have_products_details_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_have_products_details_001] ON [dbo].[at_members_have_products_details]
(
	[at_members_have_products_id] ASC,
	[clip_category_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_multiposts]') AND name = N'index_by_istyle_id')
CREATE NONCLUSTERED INDEX [index_by_istyle_id] ON [dbo].[at_members_multiposts]
(
	[istyle_id] ASC,
	[deleted_flag] ASC,
	[facebook] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_official_types]') AND name = N'index_unique_at_member')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_at_member] ON [dbo].[at_members_official_types]
(
	[at_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_pouch_campaigns]') AND name = N'IDX_at_members_pouch_campaigns_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_pouch_campaigns_001] ON [dbo].[at_members_pouch_campaigns]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_pouches]') AND name = N'IDX_at_members_pouches_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_pouches_001] ON [dbo].[at_members_pouches]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_products]') AND name = N'_dta_index_at_members_products_6_1371151930__K2_K4_K1_3')
CREATE NONCLUSTERED INDEX [_dta_index_at_members_products_6_1371151930__K2_K4_K1_3] ON [dbo].[at_members_products]
(
	[at_member_id] ASC,
	[publish] ASC,
	[id] ASC
)
INCLUDE([product_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_products]') AND name = N'index_by_at_member_id')
CREATE NONCLUSTERED INDEX [index_by_at_member_id] ON [dbo].[at_members_products]
(
	[at_member_id] ASC,
	[product_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_products]') AND name = N'index_by_product_id')
CREATE NONCLUSTERED INDEX [index_by_product_id] ON [dbo].[at_members_products]
(
	[product_id] ASC,
	[at_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_products_clip_labels]') AND name = N'IDX_at_members_products_clip_labels_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_products_clip_labels_001] ON [dbo].[at_members_products_clip_labels]
(
	[at_members_products_id] ASC,
	[clip_label_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_products_details]') AND name = N'IDX_at_members_products_details_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_products_details_001] ON [dbo].[at_members_products_details]
(
	[at_members_products_id] ASC,
	[clip_category_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_products_have_labels]') AND name = N'IDX_at_members_products_have_labels_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_products_have_labels_001] ON [dbo].[at_members_products_have_labels]
(
	[at_members_have_products_id] ASC,
	[clip_label_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_reviews]') AND name = N'_dta_index_at_members_reviews_6_1723153184__K3_K1_14')
CREATE NONCLUSTERED INDEX [_dta_index_at_members_reviews_6_1723153184__K3_K1_14] ON [dbo].[at_members_reviews]
(
	[review_id] ASC,
	[id] ASC
)
INCLUDE([deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_reviews]') AND name = N'by_at_member')
CREATE NONCLUSTERED INDEX [by_at_member] ON [dbo].[at_members_reviews]
(
	[at_member_id] ASC,
	[review_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_uploads]') AND name = N'_dta_index_at_members_uploads_6_411148510__K14_K1_K3')
CREATE NONCLUSTERED INDEX [_dta_index_at_members_uploads_6_411148510__K14_K1_K3] ON [dbo].[at_members_uploads]
(
	[deleted_flag] ASC,
	[id] ASC,
	[upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_uploads]') AND name = N'_dta_index_at_members_uploads_6_411148510__K2_K4_K1_3_14')
CREATE NONCLUSTERED INDEX [_dta_index_at_members_uploads_6_411148510__K2_K4_K1_3_14] ON [dbo].[at_members_uploads]
(
	[at_member_id] ASC,
	[publish] ASC,
	[id] ASC
)
INCLUDE([upload_id],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_uploads]') AND name = N'_dta_index_at_members_uploads_6_411148510__K3_K1_K2_14')
CREATE NONCLUSTERED INDEX [_dta_index_at_members_uploads_6_411148510__K3_K1_K2_14] ON [dbo].[at_members_uploads]
(
	[upload_id] ASC,
	[id] ASC,
	[at_member_id] ASC
)
INCLUDE([deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_uploads]') AND name = N'by_at_member')
CREATE NONCLUSTERED INDEX [by_at_member] ON [dbo].[at_members_uploads]
(
	[at_member_id] ASC,
	[upload_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_uploads]') AND name = N'by_at_member_full')
CREATE NONCLUSTERED INDEX [by_at_member_full] ON [dbo].[at_members_uploads]
(
	[at_member_id] ASC,
	[upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_uploads]') AND name = N'by_upload')
CREATE NONCLUSTERED INDEX [by_upload] ON [dbo].[at_members_uploads]
(
	[upload_id] ASC,
	[at_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_uploads]') AND name = N'by_upload_full')
CREATE NONCLUSTERED INDEX [by_upload_full] ON [dbo].[at_members_uploads]
(
	[upload_id] ASC,
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_videos]') AND name = N'UQ_IDX_at_members_videos_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_at_members_videos_001] ON [dbo].[at_members_videos]
(
	[video_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[auto_mail_exception_send_dates]') AND name = N'IDX_auto_mail_exception_send_dates_campaign_target_yearmonth')
CREATE NONCLUSTERED INDEX [IDX_auto_mail_exception_send_dates_campaign_target_yearmonth] ON [dbo].[auto_mail_exception_send_dates]
(
	[campaign] ASC,
	[target_yearmonth] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[auto_mail_html_content_block_products]') AND name = N'IDX_auto_mail_html_content_block_products_auto_mail_html_content_block_id')
CREATE NONCLUSTERED INDEX [IDX_auto_mail_html_content_block_products_auto_mail_html_content_block_id] ON [dbo].[auto_mail_html_content_block_products]
(
	[auto_mail_html_content_block_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[auto_mail_html_content_blocks]') AND name = N'IDX_auto_mail_html_content_blocks_auto_mail_html_content_id')
CREATE NONCLUSTERED INDEX [IDX_auto_mail_html_content_blocks_auto_mail_html_content_id] ON [dbo].[auto_mail_html_content_blocks]
(
	[auto_mail_html_content_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[auto_mail_html_contents]') AND name = N'IDX_auto_mail_html_contents_auto_mail_manager_id')
CREATE NONCLUSTERED INDEX [IDX_auto_mail_html_contents_auto_mail_manager_id] ON [dbo].[auto_mail_html_contents]
(
	[auto_mail_manager_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[auto_mail_managers]') AND name = N'IDX_auto_mail_managers_brand_id')
CREATE NONCLUSTERED INDEX [IDX_auto_mail_managers_brand_id] ON [dbo].[auto_mail_managers]
(
	[brand_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[auto_mail_targets]') AND name = N'IDX_auto_mail_targets_auto_mail_manager_id')
CREATE NONCLUSTERED INDEX [IDX_auto_mail_targets_auto_mail_manager_id] ON [dbo].[auto_mail_targets]
(
	[auto_mail_manager_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[beauty_journalists_contents]') AND name = N'_dta_index_beauty_journalists_contents_6_2099642673__K7D_K1D_K18_2_3_4_5_6_8')
CREATE NONCLUSTERED INDEX [_dta_index_beauty_journalists_contents_6_2099642673__K7D_K1D_K18_2_3_4_5_6_8] ON [dbo].[beauty_journalists_contents]
(
	[carry_start_date] DESC,
	[id] DESC,
	[deleted_flag] ASC
)
INCLUDE([theme],[title],[content],[free_text],[beauty_journalist_id],[carry_end_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[beauty_news_bases]') AND name = N'IDX_beauty_news_bases_001')
CREATE NONCLUSTERED INDEX [IDX_beauty_news_bases_001] ON [dbo].[beauty_news_bases]
(
	[carry_date] ASC
)
INCLUDE([brand_id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[beauty_news_bases]') AND name = N'IDX_beauty_news_bases_002')
CREATE NONCLUSTERED INDEX [IDX_beauty_news_bases_002] ON [dbo].[beauty_news_bases]
(
	[deleted_flag] ASC,
	[device_pc] ASC,
	[device_sp] ASC,
	[carry_date] ASC
)
INCLUDE([brand_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[beauty_news_bases]') AND name = N'_dta_index_beauty_news_bases_6_978818549__K6_K1D_K4_K25_K27_2_7_8_9_13')
CREATE NONCLUSTERED INDEX [_dta_index_beauty_news_bases_6_978818549__K6_K1D_K4_K25_K27_2_7_8_9_13] ON [dbo].[beauty_news_bases]
(
	[sort_id] ASC,
	[id] DESC,
	[carry_date] ASC,
	[deleted_flag] ASC,
	[device_pc] ASC
)
INCLUDE([news_category_id1],[brand_id],[title1],[title],[banner_upload_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[beauty_news_product_infos]') AND name = N'by_product_id')
CREATE NONCLUSTERED INDEX [by_product_id] ON [dbo].[beauty_news_product_infos]
(
	[product_id] ASC,
	[news_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bestcosme_awards]') AND name = N'IDX_bestcosme_awards_001')
CREATE NONCLUSTERED INDEX [IDX_bestcosme_awards_001] ON [dbo].[bestcosme_awards]
(
	[product_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bestcosme_item_categories]') AND name = N'IDX_bestcosme_item_categories_001')
CREATE NONCLUSTERED INDEX [IDX_bestcosme_item_categories_001] ON [dbo].[bestcosme_item_categories]
(
	[item_category_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bestcosme_item_categories]') AND name = N'UQ_IDX_bestcosme_item_categories_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_bestcosme_item_categories_001] ON [dbo].[bestcosme_item_categories]
(
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bestcosme_popular_colors]') AND name = N'IDX_bestcosme_popular_colors_001')
CREATE NONCLUSTERED INDEX [IDX_bestcosme_popular_colors_001] ON [dbo].[bestcosme_popular_colors]
(
	[period_id] ASC,
	[product_id] ASC,
	[sku_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bestcosme_ranking_details]') AND name = N'_dta_index_bestcosme_ranking_details_6_1547308722__K22_K2_K6_K3_1_4_5_7_12_23')
CREATE NONCLUSTERED INDEX [_dta_index_bestcosme_ranking_details_6_1547308722__K22_K2_K6_K3_1_4_5_7_12_23] ON [dbo].[bestcosme_ranking_details]
(
	[deleted_flag] ASC,
	[bestcosme_category_id] ASC,
	[product_id] ASC,
	[rank] ASC
)
INCLUDE([id],[brand_id],[brand_name],[product_name],[note],[sales_copy]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bestcosme_tag_relations]') AND name = N'IDX_TAG_001')
CREATE NONCLUSTERED INDEX [IDX_TAG_001] ON [dbo].[bestcosme_tag_relations]
(
	[bestcosme_category_id] ASC,
	[target_id] ASC,
	[target_type] ASC,
	[deleted_flag] ASC
)
INCLUDE([url],[title],[description],[image_path]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bestcosme_tag_relations_tags]') AND name = N'IDX_TAG_001')
CREATE NONCLUSTERED INDEX [IDX_TAG_001] ON [dbo].[bestcosme_tag_relations_tags]
(
	[bestcosme_tag_relations_id] ASC,
	[target_id] ASC,
	[target_type] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bfc_bids]') AND name = N'UQ_bfc_bids')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_bfc_bids] ON [dbo].[bfc_bids]
(
	[bid] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[board_replies]') AND name = N'for_new_entry_by_at_member_id')
CREATE NONCLUSTERED INDEX [for_new_entry_by_at_member_id] ON [dbo].[board_replies]
(
	[at_member_id] ASC,
	[created_at] DESC,
	[id] DESC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[board_replies]') AND name = N'index_board_replies')
CREATE NONCLUSTERED INDEX [index_board_replies] ON [dbo].[board_replies]
(
	[deleted_flag] ASC,
	[id] ASC
)
INCLUDE([created_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[board_replies]') AND name = N'index_board_repries_for_aggregation')
CREATE NONCLUSTERED INDEX [index_board_repries_for_aggregation] ON [dbo].[board_replies]
(
	[deleted_flag] ASC,
	[board_id] ASC
)
INCLUDE([at_member_id],[favorite_points]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[board_replies_item_categories]') AND name = N'index_board_replies_item_categories_for_search')
CREATE NONCLUSTERED INDEX [index_board_replies_item_categories_for_search] ON [dbo].[board_replies_item_categories]
(
	[deleted_flag] ASC,
	[item_category_id] ASC,
	[board_reply_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[board_reply_favorites_histories]') AND name = N'index_unique_board_reply_id_at_member_id')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_board_reply_id_at_member_id] ON [dbo].[board_reply_favorites_histories]
(
	[board_reply_id] ASC,
	[at_member_id] ASC
)
WHERE ([at_member_id] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[board_reply_favorites_histories]') AND name = N'index_unique_board_reply_id_visitor_id')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_board_reply_id_visitor_id] ON [dbo].[board_reply_favorites_histories]
(
	[board_reply_id] ASC,
	[visitor_id] ASC
)
WHERE ([visitor_id] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[boards]') AND name = N'for_new_entry_by_at_member_id')
CREATE NONCLUSTERED INDEX [for_new_entry_by_at_member_id] ON [dbo].[boards]
(
	[at_member_id] ASC,
	[created_at] DESC,
	[id] DESC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[boards]') AND name = N'index_boards')
CREATE NONCLUSTERED INDEX [index_boards] ON [dbo].[boards]
(
	[deleted_flag] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[boards]') AND name = N'index_boards_at_member_tags')
CREATE NONCLUSTERED INDEX [index_boards_at_member_tags] ON [dbo].[boards]
(
	[deleted_flag] ASC,
	[at_member_id] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[boards]') AND name = N'index_boards_for_search')
CREATE NONCLUSTERED INDEX [index_boards_for_search] ON [dbo].[boards]
(
	[deleted_flag] ASC,
	[subject_type] ASC,
	[id] ASC
)
INCLUDE([created_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[boards_board_categories]') AND name = N'index_boards_board_categories_for_board')
CREATE NONCLUSTERED INDEX [index_boards_board_categories_for_board] ON [dbo].[boards_board_categories]
(
	[deleted_flag] ASC,
	[board_id] ASC,
	[board_category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[boards_board_categories]') AND name = N'index_boards_board_categories_for_board_category')
CREATE NONCLUSTERED INDEX [index_boards_board_categories_for_board_category] ON [dbo].[boards_board_categories]
(
	[deleted_flag] ASC,
	[board_category_id] ASC,
	[board_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[boards_item_categories]') AND name = N'index_boards_item_categories_for_search')
CREATE NONCLUSTERED INDEX [index_boards_item_categories_for_search] ON [dbo].[boards_item_categories]
(
	[deleted_flag] ASC,
	[item_category_id] ASC,
	[board_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[boards_tags]') AND name = N'index_boards_tags')
CREATE NONCLUSTERED INDEX [index_boards_tags] ON [dbo].[boards_tags]
(
	[deleted_flag] ASC,
	[board_id] ASC,
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_access_rankings_data]') AND name = N'for_ranking_list')
CREATE NONCLUSTERED INDEX [for_ranking_list] ON [dbo].[brand_access_rankings_data]
(
	[brand_access_ranking_index_id] ASC,
	[deleted_flag] ASC,
	[product_id] ASC,
	[display_order] ASC
)
INCLUDE([rank],[rank_diff]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_access_rankings_index]') AND name = N'for_ranking_list')
CREATE NONCLUSTERED INDEX [for_ranking_list] ON [dbo].[brand_access_rankings_index]
(
	[brand_access_ranking_id] ASC,
	[deleted_flag] ASC,
	[date_index] ASC,
	[id] ASC
)
INCLUDE([report_start_at],[report_end_at],[display_at],[max_rank]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_activity_histories]') AND name = N'brand_activity_histories_idx_brand_id_published_at_type')
CREATE NONCLUSTERED INDEX [brand_activity_histories_idx_brand_id_published_at_type] ON [dbo].[brand_activity_histories]
(
	[brand_id] ASC,
	[published_at] DESC,
	[type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_activity_histories]') AND name = N'brand_activity_histories_idx_brand_id_type_article_id')
CREATE NONCLUSTERED INDEX [brand_activity_histories_idx_brand_id_type_article_id] ON [dbo].[brand_activity_histories]
(
	[brand_id] ASC,
	[type] ASC,
	[article_id] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blog_entries]') AND name = N'by_brand_blog')
CREATE NONCLUSTERED INDEX [by_brand_blog] ON [dbo].[brand_blog_entries]
(
	[brand_blog_id] ASC,
	[dc_date] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blog_entries]') AND name = N'by_date')
CREATE NONCLUSTERED INDEX [by_date] ON [dbo].[brand_blog_entries]
(
	[dc_date] ASC
)
INCLUDE([brand_blog_id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blog_present_blog_relations]') AND name = N'IDX_brand_blog_present_blog_relations_001')
CREATE NONCLUSTERED INDEX [IDX_brand_blog_present_blog_relations_001] ON [dbo].[brand_blog_present_blog_relations]
(
	[brand_blog_present_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blog_present_contacts]') AND name = N'IDX_brand_blog_present_contacts_001')
CREATE NONCLUSTERED INDEX [IDX_brand_blog_present_contacts_001] ON [dbo].[brand_blog_present_contacts]
(
	[group_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blog_present_draft_blog_relations]') AND name = N'IDX_brand_blog_present_draft_blog_relations_001')
CREATE NONCLUSTERED INDEX [IDX_brand_blog_present_draft_blog_relations_001] ON [dbo].[brand_blog_present_draft_blog_relations]
(
	[brand_blog_present_draft_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blog_present_drafts]') AND name = N'IDX_brand_blog_present_drafts_001')
CREATE NONCLUSTERED INDEX [IDX_brand_blog_present_drafts_001] ON [dbo].[brand_blog_present_drafts]
(
	[group_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blog_present_enquetes]') AND name = N'IDX_brand_blog_present_enquetes_001')
CREATE NONCLUSTERED INDEX [IDX_brand_blog_present_enquetes_001] ON [dbo].[brand_blog_present_enquetes]
(
	[brand_blog_present_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blog_present_messages]') AND name = N'IDX_brand_blog_present_messages_001')
CREATE NONCLUSTERED INDEX [IDX_brand_blog_present_messages_001] ON [dbo].[brand_blog_present_messages]
(
	[brand_blog_present_id] ASC,
	[type] ASC,
	[send_at] DESC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blog_present_status_change_messages]') AND name = N'IDX_brand_blog_present_status_change_messages_001')
CREATE NONCLUSTERED INDEX [IDX_brand_blog_present_status_change_messages_001] ON [dbo].[brand_blog_present_status_change_messages]
(
	[status_change_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blog_present_status_changes]') AND name = N'IDX_brand_blog_present_status_changes_001')
CREATE NONCLUSTERED INDEX [IDX_brand_blog_present_status_changes_001] ON [dbo].[brand_blog_present_status_changes]
(
	[brand_blog_present_id] ASC,
	[check_point] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blog_presents]') AND name = N'IDX_brand_blog_presents_001')
CREATE NONCLUSTERED INDEX [IDX_brand_blog_presents_001] ON [dbo].[brand_blog_presents]
(
	[group_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[year],[month],[period_id],[primary_image_product_id],[questionary_flag],[status],[requested_at],[requested_by],[requested_type],[requested_by_name],[request_checked_at],[request_checked_by],[request_checked_by_name],[delivery_status],[delivery_checked_at],[delivery_checked_by],[delivery_checked_by_name],[publish_flag],[publish_checked_at],[publish_checked_by],[publish_checked_by_name],[cancel_flag],[canceled_at],[canceled_by],[canceled_by_name],[display_order],[display_flag],[display_flag_up_at],[display_flag_up_by],[display_flag_up_by_name],[request_check_limit],[delivery_check_limit],[publish_check_limit],[send_flag],[delivery_note],[created_at],[created_by],[created_type],[updated_at],[updated_by],[updated_type],[deleted_at],[deleted_by],[deleted_type]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_blogs]') AND name = N'by_brand')
CREATE NONCLUSTERED INDEX [by_brand] ON [dbo].[brand_blogs]
(
	[brand_id] ASC,
	[id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_click_urls]') AND name = N'IDX_brand_click_urls_001')
CREATE NONCLUSTERED INDEX [IDX_brand_click_urls_001] ON [dbo].[brand_click_urls]
(
	[brand_service_id] ASC,
	[brand_content_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_condition_application_histories]') AND name = N'IDX_brand_condition_application_histories_001')
CREATE NONCLUSTERED INDEX [IDX_brand_condition_application_histories_001] ON [dbo].[brand_condition_application_histories]
(
	[brand_condition_application_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_condition_application_messages]') AND name = N'IDX_brand_condition_application_messages_001')
CREATE NONCLUSTERED INDEX [IDX_brand_condition_application_messages_001] ON [dbo].[brand_condition_application_messages]
(
	[brand_condition_application_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_condition_applications]') AND name = N'IDX_brand_condition_applications_001')
CREATE NONCLUSTERED INDEX [IDX_brand_condition_applications_001] ON [dbo].[brand_condition_applications]
(
	[bid] ASC,
	[brand_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_condition_contract_bids]') AND name = N'IDX_brand_condition_contract_bids_001')
CREATE NONCLUSTERED INDEX [IDX_brand_condition_contract_bids_001] ON [dbo].[brand_condition_contract_bids]
(
	[bid] ASC,
	[brand_condition_contract_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_condition_contracts]') AND name = N'IDX_brand_condition_contracts_001')
CREATE NONCLUSTERED INDEX [IDX_brand_condition_contracts_001] ON [dbo].[brand_condition_contracts]
(
	[brand_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_contract_informations]') AND name = N'_dta_index_brand_contract_informations_6_360388353__K2_K65_4')
CREATE NONCLUSTERED INDEX [_dta_index_brand_contract_informations_6_360388353__K2_K65_4] ON [dbo].[brand_contract_informations]
(
	[brand_contract_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([url]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_contract_sales]') AND name = N'index_sales_interval')
CREATE NONCLUSTERED INDEX [index_sales_interval] ON [dbo].[brand_contract_sales]
(
	[brand_contract_id] ASC,
	[type] ASC,
	[deleted_flag] ASC,
	[start_at] ASC,
	[end_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_contracts]') AND name = N'IDX_brand_contracts_001')
CREATE NONCLUSTERED INDEX [IDX_brand_contracts_001] ON [dbo].[brand_contracts]
(
	[brand_id] ASC
)
INCLUDE([id],[start_at],[end_at],[status],[service_stop_flag],[account_stop_flag],[group_id],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_contracts]') AND name = N'IDX_brand_contracts_002')
CREATE NONCLUSTERED INDEX [IDX_brand_contracts_002] ON [dbo].[brand_contracts]
(
	[group_id] ASC
)
INCLUDE([id],[start_at],[end_at],[status],[service_stop_flag],[account_stop_flag],[brand_id],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_contracts]') AND name = N'_dta_index_brand_contracts_6_520388923__K2_K23_K10_K9_K1')
CREATE NONCLUSTERED INDEX [_dta_index_brand_contracts_6_520388923__K2_K23_K10_K9_K1] ON [dbo].[brand_contracts]
(
	[brand_id] ASC,
	[deleted_flag] ASC,
	[service_stop_flag] ASC,
	[status] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_contracts]') AND name = N'for_contract_brand')
CREATE NONCLUSTERED INDEX [for_contract_brand] ON [dbo].[brand_contracts]
(
	[start_at] ASC
)
INCLUDE([brand_id],[end_at]) 
WHERE ([deleted_flag]=(0) AND [service_stop_flag]=(0) AND ([status] IN ((1), (2))))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_contracts_brand_services]') AND name = N'IDX_brand_contracts_brand_services_001')
CREATE NONCLUSTERED INDEX [IDX_brand_contracts_brand_services_001] ON [dbo].[brand_contracts_brand_services]
(
	[brand_service_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)
INCLUDE([brand_contract_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_contracts_brand_services]') AND name = N'_dta_index_brand_contracts_brand_services_6_840390063__K2_K15_3')
CREATE NONCLUSTERED INDEX [_dta_index_brand_contracts_brand_services_6_840390063__K2_K15_3] ON [dbo].[brand_contracts_brand_services]
(
	[brand_contract_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([brand_service_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_cosmecom_ranking_settings]') AND name = N'UQ_IDX_brand_cosmecom_ranking_settings_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_brand_cosmecom_ranking_settings_001] ON [dbo].[brand_cosmecom_ranking_settings]
(
	[brand_id] ASC,
	[group_id] ASC,
	[brand_cosmecom_ranking_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_ec_purchase_histories]') AND name = N'IDX_brand_ec_purchase_histories_001')
CREATE NONCLUSTERED INDEX [IDX_brand_ec_purchase_histories_001] ON [dbo].[brand_ec_purchase_histories]
(
	[product_id] ASC,
	[purchase_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_ec_purchase_histories]') AND name = N'IDX_brand_ec_purchase_histories_002')
CREATE NONCLUSTERED INDEX [IDX_brand_ec_purchase_histories_002] ON [dbo].[brand_ec_purchase_histories]
(
	[order_id] ASC,
	[order_detail_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_ec_purchase_histories]') AND name = N'IDX_brand_ec_purchase_histories_003')
CREATE NONCLUSTERED INDEX [IDX_brand_ec_purchase_histories_003] ON [dbo].[brand_ec_purchase_histories]
(
	[return_order_id] ASC,
	[return_order_detail_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_hot_rankings_data]') AND name = N'_dta_index_brand_hot_rankings_data_6_386152471__K14_K2_K4')
CREATE NONCLUSTERED INDEX [_dta_index_brand_hot_rankings_data_6_386152471__K14_K2_K4] ON [dbo].[brand_hot_rankings_data]
(
	[deleted_flag] ASC,
	[brand_hot_ranking_id] ASC,
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_news_exclude_lists]') AND name = N'UQ_brand_news_exclude_lists')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_brand_news_exclude_lists] ON [dbo].[brand_news_exclude_lists]
(
	[brand_id] ASC,
	[group_id] ASC,
	[news_type] ASC,
	[news_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_news_settings]') AND name = N'UQ_brand_news_settings')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_brand_news_settings] ON [dbo].[brand_news_settings]
(
	[brand_id] ASC,
	[group_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_review_rankings_data]') AND name = N'for_ranking_list')
CREATE NONCLUSTERED INDEX [for_ranking_list] ON [dbo].[brand_review_rankings_data]
(
	[brand_review_ranking_index_id] ASC,
	[deleted_flag] ASC,
	[product_id] ASC,
	[display_order] ASC
)
INCLUDE([review_count],[rank],[rank_diff],[recommend_avg],[point]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_review_rankings_index]') AND name = N'for_ranking_list')
CREATE NONCLUSTERED INDEX [for_ranking_list] ON [dbo].[brand_review_rankings_index]
(
	[brand_review_ranking_id] ASC,
	[deleted_flag] ASC,
	[date_index] ASC,
	[id] ASC
)
INCLUDE([report_start_at],[report_end_at],[display_at],[max_rank]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_sampling_contacts]') AND name = N'IDX_brand_sampling_contacts_001')
CREATE NONCLUSTERED INDEX [IDX_brand_sampling_contacts_001] ON [dbo].[brand_sampling_contacts]
(
	[group_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_sampling_drafts]') AND name = N'IDX_brand_sampling_drafts_001')
CREATE NONCLUSTERED INDEX [IDX_brand_sampling_drafts_001] ON [dbo].[brand_sampling_drafts]
(
	[group_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_sampling_messages]') AND name = N'IDX_brand_sampling_messages_001')
CREATE NONCLUSTERED INDEX [IDX_brand_sampling_messages_001] ON [dbo].[brand_sampling_messages]
(
	[brand_sampling_id] ASC,
	[type] ASC,
	[send_at] DESC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_sampling_status_change_messages]') AND name = N'IDX_brand_sampling_status_change_messages_001')
CREATE NONCLUSTERED INDEX [IDX_brand_sampling_status_change_messages_001] ON [dbo].[brand_sampling_status_change_messages]
(
	[status_change_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_sampling_status_changes]') AND name = N'IDX_brand_sampling_status_changes_001')
CREATE NONCLUSTERED INDEX [IDX_brand_sampling_status_changes_001] ON [dbo].[brand_sampling_status_changes]
(
	[brand_sampling_id] ASC,
	[check_point] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_samplings]') AND name = N'IDX_brand_samplings_001')
CREATE NONCLUSTERED INDEX [IDX_brand_samplings_001] ON [dbo].[brand_samplings]
(
	[group_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[year],[month],[period_id],[primary_image_type],[primary_image_product_id],[sub1_imgage_product_id],[sub2_imgage_product_id],[person_profile_id],[questionary_flag],[status],[requested_at],[requested_by],[requested_type],[requested_by_name],[request_checked_at],[request_checked_by],[request_checked_by_name],[delivery_status],[delivery_checked_at],[delivery_checked_by],[delivery_checked_by_name],[publish_flag],[publish_checked_at],[publish_checked_by],[publish_checked_by_name],[cancel_flag],[canceled_at],[canceled_by],[canceled_by_name],[display_order],[display_flag],[display_flag_up_at],[display_flag_up_by],[display_flag_up_by_name],[request_check_limit],[delivery_check_limit],[publish_check_limit],[send_flag],[delivery_note],[created_at],[created_by],[created_type],[updated_at],[updated_by],[updated_type],[deleted_at],[deleted_by],[deleted_type]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_samplings]') AND name = N'_dta_index_brand_samplings_6_1680217236__K28_K51_K24_K33_K1_K2_K32_7_8_9')
CREATE NONCLUSTERED INDEX [_dta_index_brand_samplings_6_1680217236__K28_K51_K24_K33_K1_K2_K32_7_8_9] ON [dbo].[brand_samplings]
(
	[cancel_flag] ASC,
	[deleted_flag] ASC,
	[publish_flag] ASC,
	[display_flag] ASC,
	[id] ASC,
	[group_id] ASC,
	[display_order] ASC
)
INCLUDE([primary_image_product_id],[sub1_imgage_product_id],[sub2_imgage_product_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_samplings_delivery_companies]') AND name = N'IDX_brand_samplings_delivery_companies_001')
CREATE NONCLUSTERED INDEX [IDX_brand_samplings_delivery_companies_001] ON [dbo].[brand_samplings_delivery_companies]
(
	[brand_sampling_id] ASC,
	[delivery_company_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_store_purchase_histories]') AND name = N'IDX_brand_store_purchase_histories_001')
CREATE NONCLUSTERED INDEX [IDX_brand_store_purchase_histories_001] ON [dbo].[brand_store_purchase_histories]
(
	[product_id] ASC,
	[purchase_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_store_purchase_histories]') AND name = N'IDX_brand_store_purchase_histories_002')
CREATE NONCLUSTERED INDEX [IDX_brand_store_purchase_histories_002] ON [dbo].[brand_store_purchase_histories]
(
	[purchase_id] ASC,
	[purchase_detail_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brands]') AND name = N'UQ_IDX_brands_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_brands_001] ON [dbo].[brands]
(
	[maker_id] ASC,
	[name] ASC,
	[kana] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brands]') AND name = N'_dta_index_brands_6_133575514__K1_3_4')
CREATE NONCLUSTERED INDEX [_dta_index_brands_6_133575514__K1_3_4] ON [dbo].[brands]
(
	[id] ASC
)
INCLUDE([name],[kana]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brands]') AND name = N'_dta_index_brands_6_133575514__K1_K15_K2_3_5')
CREATE NONCLUSTERED INDEX [_dta_index_brands_6_133575514__K1_K15_K2_3_5] ON [dbo].[brands]
(
	[id] ASC,
	[deleted_flag] ASC,
	[maker_id] ASC
)
INCLUDE([name],[npp_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brands]') AND name = N'_dta_index_brands_6_133575514__K1_K2_15')
CREATE NONCLUSTERED INDEX [_dta_index_brands_6_133575514__K1_K2_15] ON [dbo].[brands]
(
	[id] ASC,
	[maker_id] ASC
)
INCLUDE([deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brands]') AND name = N'index_brands')
CREATE NONCLUSTERED INDEX [index_brands] ON [dbo].[brands]
(
	[deleted_flag] ASC,
	[id] ASC
)
INCLUDE([maker_id],[name]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brands_item_categories_counts]') AND name = N'index_by_brand_and_item_category_id')
CREATE NONCLUSTERED INDEX [index_by_brand_and_item_category_id] ON [dbo].[brands_item_categories_counts]
(
	[brand_id] ASC,
	[item_category_id] ASC
)
INCLUDE([item_category_name],[item_categories_count]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brands_short_name]') AND name = N'index_brand_id')
CREATE NONCLUSTERED INDEX [index_brand_id] ON [dbo].[brands_short_name]
(
	[brand_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brands_uploads]') AND name = N'UQ_IDX_brands_uploads_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_brands_uploads_001] ON [dbo].[brands_uploads]
(
	[brand_id] ASC,
	[upload_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[community_mail_counts]') AND name = N'IDX_community_mail_counts_001')
CREATE UNIQUE NONCLUSTERED INDEX [IDX_community_mail_counts_001] ON [dbo].[community_mail_counts]
(
	[work_in_progress] ASC
)
WHERE ([work_in_progress]=(1))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[community_mail_free_edits]') AND name = N'UQ_IDX_community_mail_free_edits_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_community_mail_free_edits_001] ON [dbo].[community_mail_free_edits]
(
	[delivery_date] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[content_settings]') AND name = N'valid_settings')
CREATE NONCLUSTERED INDEX [valid_settings] ON [dbo].[content_settings]
(
	[category] ASC,
	[content_id] ASC,
	[section] ASC,
	[key_name] ASC,
	[opened_at] ASC
)
INCLUDE([id],[closed_at],[value]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[distribute_areas]') AND name = N'idx_brandId_calculateDate')
CREATE NONCLUSTERED INDEX [idx_brandId_calculateDate] ON [dbo].[distribute_areas]
(
	[brand_id] ASC,
	[calculate_date] ASC
)
INCLUDE([id],[region_id],[created_at],[created_by],[created_type],[deleted_at],[deleted_by],[deleted_type],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[distribute_channels]') AND name = N'idx_brandId_calculateDate')
CREATE NONCLUSTERED INDEX [idx_brandId_calculateDate] ON [dbo].[distribute_channels]
(
	[brand_id] ASC,
	[calculate_date] ASC
)
INCLUDE([id],[buy_channel_id],[created_at],[created_by],[created_type],[deleted_at],[deleted_by],[deleted_type],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[distribute_generations]') AND name = N'idx_brandId_calculateDate')
CREATE NONCLUSTERED INDEX [idx_brandId_calculateDate] ON [dbo].[distribute_generations]
(
	[brand_id] ASC,
	[calculate_date] ASC
)
INCLUDE([id],[generation_id],[created_at],[created_by],[created_type],[deleted_at],[deleted_by],[deleted_type],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[distribute_preferences]') AND name = N'idx_brandId_calculateDate')
CREATE NONCLUSTERED INDEX [idx_brandId_calculateDate] ON [dbo].[distribute_preferences]
(
	[brand_id] ASC,
	[calculate_date] ASC
)
INCLUDE([id],[taste_id],[created_at],[created_by],[created_type],[deleted_at],[deleted_by],[deleted_type],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[distribute_recommendations]') AND name = N'idx_brandId_calculateDate')
CREATE NONCLUSTERED INDEX [idx_brandId_calculateDate] ON [dbo].[distribute_recommendations]
(
	[brand_id] ASC,
	[calculate_date] ASC
)
INCLUDE([id],[recommend],[created_at],[created_by],[created_type],[deleted_at],[deleted_by],[deleted_type],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[distribute_skins]') AND name = N'idx_brandId_calculateDate')
CREATE NONCLUSTERED INDEX [idx_brandId_calculateDate] ON [dbo].[distribute_skins]
(
	[brand_id] ASC,
	[calculate_date] ASC
)
INCLUDE([id],[skin_id],[created_at],[created_by],[created_type],[deleted_at],[deleted_by],[deleted_type],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[email_activation]') AND name = N'IDX_email_activation_001')
CREATE NONCLUSTERED INDEX [IDX_email_activation_001] ON [dbo].[email_activation]
(
	[deleted_flag] ASC,
	[deleted_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[faqs]') AND name = N'by_brand')
CREATE NONCLUSTERED INDEX [by_brand] ON [dbo].[faqs]
(
	[brand_id] ASC,
	[start_at] ASC
)
INCLUDE([end_at]) 
WHERE ([istyle_stop_flag]=(0) AND [client_stop_flag]=(0) AND [draft_flag]=(0) AND [faqs].[deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[faqs]') AND name = N'by_date')
CREATE NONCLUSTERED INDEX [by_date] ON [dbo].[faqs]
(
	[start_at] ASC
)
INCLUDE([end_at],[brand_id]) 
WHERE ([istyle_stop_flag]=(0) AND [client_stop_flag]=(0) AND [draft_flag]=(0) AND [faqs].[deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[favorite_user_counts]') AND name = N'IDX_favorite_user_counts_001')
CREATE NONCLUSTERED INDEX [IDX_favorite_user_counts_001] ON [dbo].[favorite_user_counts]
(
	[calculate_date] ASC
)
INCLUDE([brand_id],[count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[favorite_user_counts]') AND name = N'IDX_favorite_user_counts_002')
CREATE NONCLUSTERED INDEX [IDX_favorite_user_counts_002] ON [dbo].[favorite_user_counts]
(
	[brand_id] ASC,
	[calculate_date] ASC
)
INCLUDE([count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[feed_contents]') AND name = N'IDX_feed_contents_001')
CREATE NONCLUSTERED INDEX [IDX_feed_contents_001] ON [dbo].[feed_contents]
(
	[feed_manager_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[feed_targets]') AND name = N'IDX_feed_targets_001')
CREATE NONCLUSTERED INDEX [IDX_feed_targets_001] ON [dbo].[feed_targets]
(
	[feed_manager_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[feeling_patterns]') AND name = N'UQ_IDX_feeling_patterns_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_feeling_patterns_001] ON [dbo].[feeling_patterns]
(
	[type] ASC,
	[first_key] ASC,
	[second_key] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'IDX_filtered_reviews_001')
CREATE NONCLUSTERED INDEX [IDX_filtered_reviews_001] ON [dbo].[filtered_reviews]
(
	[draft_flag] ASC,
	[display_date] ASC
)
INCLUDE([id],[product_id],[recommend],[description_existence]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'IDX_filtered_reviews_002')
CREATE NONCLUSTERED INDEX [IDX_filtered_reviews_002] ON [dbo].[filtered_reviews]
(
	[draft_flag] ASC,
	[description_existence] ASC,
	[display_date] ASC
)
INCLUDE([id],[product_id],[favorite_points]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'_dta_index_filtered_reviews_5_1623676832__K6_K10_K2_K1_K9_5')
CREATE NONCLUSTERED INDEX [_dta_index_filtered_reviews_5_1623676832__K6_K10_K2_K1_K9_5] ON [dbo].[filtered_reviews]
(
	[draft_flag] ASC,
	[description_existence] ASC,
	[product_id] ASC,
	[id] ASC,
	[display_date] ASC
)
INCLUDE([recommend]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'_dta_index_filtered_reviews_6_448720651__K3_K2_K1_K6_K10_K5')
CREATE NONCLUSTERED INDEX [_dta_index_filtered_reviews_6_448720651__K3_K2_K1_K6_K10_K5] ON [dbo].[filtered_reviews]
(
	[at_member_id] ASC,
	[product_id] ASC,
	[id] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[recommend] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'_dta_index_filtered_reviews_6_448720651__K6_K10_K2_K5_K1_K3')
CREATE NONCLUSTERED INDEX [_dta_index_filtered_reviews_6_448720651__K6_K10_K2_K5_K1_K3] ON [dbo].[filtered_reviews]
(
	[draft_flag] ASC,
	[description_existence] ASC,
	[product_id] ASC,
	[recommend] ASC,
	[id] ASC,
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'for_realtime_ranking')
CREATE NONCLUSTERED INDEX [for_realtime_ranking] ON [dbo].[filtered_reviews]
(
	[display_date] ASC
)
INCLUDE([id],[product_id],[then_age],[then_generation],[then_age_category],[then_skin_type_id],[then_hair_type_id],[then_hair_volume_id],[purchase_channel_id],[sample_flag],[repeat_flag],[recommend],[description_existence],[cosmetic_preferences_bits]) 
WHERE ([draft_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'for_realtime_ranking_by_product')
CREATE NONCLUSTERED INDEX [for_realtime_ranking_by_product] ON [dbo].[filtered_reviews]
(
	[product_id] ASC,
	[display_date] ASC
)
INCLUDE([id],[then_age],[then_generation],[then_age_category],[then_skin_type_id],[then_hair_type_id],[then_hair_volume_id],[purchase_channel_id],[sample_flag],[repeat_flag],[recommend],[description_existence],[cosmetic_preferences_bits]) 
WHERE ([draft_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'for_recommend_products__by_at_member')
CREATE NONCLUSTERED INDEX [for_recommend_products__by_at_member] ON [dbo].[filtered_reviews]
(
	[at_member_id] ASC,
	[product_id] ASC
)
INCLUDE([recommend]) 
WHERE ([recommend] IS NOT NULL AND [description_existence]=(1))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'for_recommend_products__by_product')
CREATE NONCLUSTERED INDEX [for_recommend_products__by_product] ON [dbo].[filtered_reviews]
(
	[product_id] ASC,
	[at_member_id] ASC
)
WHERE ([recommend]>=(4) AND [description_existence]=(1))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'for_view_product_review_info')
CREATE NONCLUSTERED INDEX [for_view_product_review_info] ON [dbo].[filtered_reviews]
(
	[draft_flag] ASC,
	[product_id] ASC
)
INCLUDE([recommend],[description_existence]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'index_for_view_reviews')
CREATE NONCLUSTERED INDEX [index_for_view_reviews] ON [dbo].[filtered_reviews]
(
	[draft_flag] ASC,
	[display_date] ASC
)
INCLUDE([id],[product_id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[help_analysis]') AND name = N'index_help_analysis_001')
CREATE NONCLUSTERED INDEX [index_help_analysis_001] ON [dbo].[help_analysis]
(
	[visitor_id] ASC,
	[help_id] ASC,
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[horoscopes]') AND name = N'_dta_index_horoscopes_6_416108623__K4_K3_K2_K26_5_6')
CREATE NONCLUSTERED INDEX [_dta_index_horoscopes_6_416108623__K4_K3_K2_K26_5_6] ON [dbo].[horoscopes]
(
	[blood_type_id] ASC,
	[constellation_id] ASC,
	[date] ASC,
	[deleted_flag] ASC
)
INCLUDE([ranking],[total]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[hot_search_words]') AND name = N'by_hot_search')
CREATE NONCLUSTERED INDEX [by_hot_search] ON [dbo].[hot_search_words]
(
	[hot_search_id] ASC
)
INCLUDE([id],[word]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[hot_searches]') AND name = N'by_category')
CREATE NONCLUSTERED INDEX [by_category] ON [dbo].[hot_searches]
(
	[category] ASC,
	[available_on] ASC
)
INCLUDE([id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[informations]') AND name = N'IDX_informations_001')
CREATE NONCLUSTERED INDEX [IDX_informations_001] ON [dbo].[informations]
(
	[display_division] ASC,
	[display_flag] ASC,
	[opened_at] ASC,
	[closed_at] ASC,
	[display_place] ASC
)
INCLUDE([information_category_id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[informations_concerns]') AND name = N'index_unique_informations_concerns')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_informations_concerns] ON [dbo].[informations_concerns]
(
	[information_id] ASC,
	[concern_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ios_device_tokens]') AND name = N'IDX_ios_device_tokens_01')
CREATE NONCLUSTERED INDEX [IDX_ios_device_tokens_01] ON [dbo].[ios_device_tokens]
(
	[device_token] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[at_member_id],[appstore_receipt_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[item_categories]') AND name = N'index_item_categories_for_hierarchy')
CREATE NONCLUSTERED INDEX [index_item_categories_for_hierarchy] ON [dbo].[item_categories]
(
	[deleted_flag] ASC,
	[parent_id] ASC,
	[id] ASC
)
INCLUDE([misc_flag],[product_ranking_flag],[item_category_ranking_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[item_categories]') AND name = N'index_item_categories_for_view_item_category_keys')
CREATE NONCLUSTERED INDEX [index_item_categories_for_view_item_category_keys] ON [dbo].[item_categories]
(
	[deleted_flag] ASC,
	[id] ASC,
	[parent_id] ASC
)
INCLUDE([misc_flag],[product_ranking_flag],[item_category_ranking_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[item_categories_effects]') AND name = N'index_by_effect_id')
CREATE NONCLUSTERED INDEX [index_by_effect_id] ON [dbo].[item_categories_effects]
(
	[deleted_flag] ASC,
	[effect_id] ASC,
	[item_category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[item_categories_effects]') AND name = N'index_by_item_id')
CREATE NONCLUSTERED INDEX [index_by_item_id] ON [dbo].[item_categories_effects]
(
	[deleted_flag] ASC,
	[item_category_id] ASC,
	[effect_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[item_categories_item_categories]') AND name = N'index_item_categories_item_categories')
CREATE NONCLUSTERED INDEX [index_item_categories_item_categories] ON [dbo].[item_categories_item_categories]
(
	[deleted_flag] ASC,
	[master_id] ASC,
	[slave_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[item_category_keys]') AND name = N'by_item_category_id')
CREATE NONCLUSTERED INDEX [by_item_category_id] ON [dbo].[item_category_keys]
(
	[item_category_id] ASC,
	[item_category_key] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[item_category_keys]') AND name = N'by_item_category_key')
CREATE NONCLUSTERED INDEX [by_item_category_key] ON [dbo].[item_category_keys]
(
	[item_category_key] ASC,
	[item_category_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[jan_codes]') AND name = N'UQ_IDX_jan_codes_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_jan_codes_001] ON [dbo].[jan_codes]
(
	[jan_code] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[keyword_page_brand_infos]') AND name = N'UQ_keyword_page_brand_infos')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_keyword_page_brand_infos] ON [dbo].[keyword_page_brand_infos]
(
	[parent_id] ASC,
	[parent_type] ASC,
	[keyword_id] ASC,
	[keyword_type] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[keyword_to_salon_categories]') AND name = N'IDX_keyword_to_salon_categories_001')
CREATE NONCLUSTERED INDEX [IDX_keyword_to_salon_categories_001] ON [dbo].[keyword_to_salon_categories]
(
	[keyword_id] ASC,
	[keyword_type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[keyword_to_salon_categories]') AND name = N'IDX_keyword_to_salon_categories_002')
CREATE NONCLUSTERED INDEX [IDX_keyword_to_salon_categories_002] ON [dbo].[keyword_to_salon_categories]
(
	[salon_category_id] ASC,
	[salon_category_type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[keywords_reviews_detail]') AND name = N'by_display_order')
CREATE NONCLUSTERED INDEX [by_display_order] ON [dbo].[keywords_reviews_detail]
(
	[entity_type] ASC,
	[entity_id] ASC,
	[sort_type] ASC,
	[display_order] ASC
)
INCLUDE([review_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[keywords_reviews_detail]') AND name = N'by_photo_display_order')
CREATE NONCLUSTERED INDEX [by_photo_display_order] ON [dbo].[keywords_reviews_detail]
(
	[entity_type] ASC,
	[entity_id] ASC,
	[sort_type] ASC,
	[photo_display_order] ASC
)
INCLUDE([review_id],[photo_count]) 
WHERE ([photo_display_order] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mail_delivery_counts]') AND name = N'IDX_mail_delivery_counts_001')
CREATE NONCLUSTERED INDEX [IDX_mail_delivery_counts_001] ON [dbo].[mail_delivery_counts]
(
	[user_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mail_delivery_reserved_members]') AND name = N'IDX_mail_delivery_reserved_members_001')
CREATE NONCLUSTERED INDEX [IDX_mail_delivery_reserved_members_001] ON [dbo].[mail_delivery_reserved_members]
(
	[deleted_flag] ASC
)
INCLUDE([mail_delivery_condition_id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mail_delivery_reserved_members]') AND name = N'IDX_mail_delivery_reserved_members_002')
CREATE NONCLUSTERED INDEX [IDX_mail_delivery_reserved_members_002] ON [dbo].[mail_delivery_reserved_members]
(
	[mail_delivery_condition_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mail_delivery_reserved_members]') AND name = N'by_at_member_id')
CREATE NONCLUSTERED INDEX [by_at_member_id] ON [dbo].[mail_delivery_reserved_members]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mail_delivery_reserved_members]') AND name = N'by_mail_delivery_condition_id')
CREATE NONCLUSTERED INDEX [by_mail_delivery_condition_id] ON [dbo].[mail_delivery_reserved_members]
(
	[mail_delivery_condition_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mail_html_content_block_products]') AND name = N'IDX_mail_html_content_block_products_mail_html_content_block_id')
CREATE NONCLUSTERED INDEX [IDX_mail_html_content_block_products_mail_html_content_block_id] ON [dbo].[mail_html_content_block_products]
(
	[mail_html_content_block_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[makers]') AND name = N'_dta_index_makers_6_2105058535__K1_14')
CREATE NONCLUSTERED INDEX [_dta_index_makers_6_2105058535__K1_14] ON [dbo].[makers]
(
	[id] ASC
)
INCLUDE([deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[makers]') AND name = N'index_makers')
CREATE NONCLUSTERED INDEX [index_makers] ON [dbo].[makers]
(
	[deleted_flag] ASC,
	[id] ASC
)
INCLUDE([name]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mbl_ad_informations]') AND name = N'_dta_index_mbl_ad_informations_6_232439952__K17_K3_K2_K7_4_5_18')
CREATE NONCLUSTERED INDEX [_dta_index_mbl_ad_informations_6_232439952__K17_K3_K2_K7_4_5_18] ON [dbo].[mbl_ad_informations]
(
	[deleted_flag] ASC,
	[display_area_type] ASC,
	[mbl_ad_id] ASC,
	[upload_id] ASC
)
INCLUDE([title],[outline],[smart_mobile_url]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mbl_beauty_on_tv]') AND name = N'_dta_index_mbl_beauty_on_tv_6_2090594636__K15_K1_K3_4')
CREATE NONCLUSTERED INDEX [_dta_index_mbl_beauty_on_tv_6_2090594636__K15_K1_K3_4] ON [dbo].[mbl_beauty_on_tv]
(
	[deleted_flag] ASC,
	[id] ASC,
	[carry_date] ASC
)
INCLUDE([title]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mbl_beauty_on_tv]') AND name = N'_dta_index_mbl_beauty_on_tv_6_2090594636__K15_K3D_K1D_K2_4')
CREATE NONCLUSTERED INDEX [_dta_index_mbl_beauty_on_tv_6_2090594636__K15_K3D_K1D_K2_4] ON [dbo].[mbl_beauty_on_tv]
(
	[deleted_flag] ASC,
	[carry_date] DESC,
	[id] DESC,
	[category_id] ASC
)
INCLUDE([title]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mbl_beauty_on_tv]') AND name = N'_dta_index_mbl_beauty_on_tv_6_2090594636__K15_K3_K1_4')
CREATE NONCLUSTERED INDEX [_dta_index_mbl_beauty_on_tv_6_2090594636__K15_K3_K1_4] ON [dbo].[mbl_beauty_on_tv]
(
	[deleted_flag] ASC,
	[carry_date] ASC,
	[id] ASC
)
INCLUDE([title]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mbl_beauty_on_tv]') AND name = N'_dta_index_mbl_beauty_on_tv_6_2090594636__K2_K15_K3_K1_4')
CREATE NONCLUSTERED INDEX [_dta_index_mbl_beauty_on_tv_6_2090594636__K2_K15_K3_K1_4] ON [dbo].[mbl_beauty_on_tv]
(
	[category_id] ASC,
	[deleted_flag] ASC,
	[carry_date] ASC,
	[id] ASC
)
INCLUDE([title]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mbl_bot_recommend_ranking]') AND name = N'_dta_index_mbl_bot_recommend_ranking_6_947638569__K21_K2D_3_7')
CREATE NONCLUSTERED INDEX [_dta_index_mbl_bot_recommend_ranking_6_947638569__K21_K2D_3_7] ON [dbo].[mbl_bot_recommend_ranking]
(
	[delete_flag] ASC,
	[calc_date] DESC
)
INCLUDE([article_id],[weekly_rank_diff]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mbl_bot_recommend_ranking]') AND name = N'_dta_index_mbl_bot_recommend_ranking_6_947638569__K7D_K2_K21_3')
CREATE NONCLUSTERED INDEX [_dta_index_mbl_bot_recommend_ranking_6_947638569__K7D_K2_K21_3] ON [dbo].[mbl_bot_recommend_ranking]
(
	[weekly_rank_diff] DESC,
	[calc_date] ASC,
	[delete_flag] ASC
)
INCLUDE([article_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mbl_mailmagazine_present_subscribes]') AND name = N'subcribes_for_present_id_and_status')
CREATE NONCLUSTERED INDEX [subcribes_for_present_id_and_status] ON [dbo].[mbl_mailmagazine_present_subscribes]
(
	[mbl_mailmagazine_present_id] ASC,
	[status] ASC
)
INCLUDE([id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mbl_mailmagazine_present_subscribes]') AND name = N'subcribes_for_status')
CREATE NONCLUSTERED INDEX [subcribes_for_status] ON [dbo].[mbl_mailmagazine_present_subscribes]
(
	[status] ASC
)
INCLUDE([id],[mbl_mailmagazine_present_id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mbl_mailmagazine_presents_at_members_counts]') AND name = N'at_members_counts_for_at_member_id')
CREATE NONCLUSTERED INDEX [at_members_counts_for_at_member_id] ON [dbo].[mbl_mailmagazine_presents_at_members_counts]
(
	[at_member_id] ASC
)
INCLUDE([applicants_count],[elections_count],[reviews_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mbl_mailmagazine_presents_at_members_counts]') AND name = N'at_members_counts_for_reviews_count_and_member_id')
CREATE NONCLUSTERED INDEX [at_members_counts_for_reviews_count_and_member_id] ON [dbo].[mbl_mailmagazine_presents_at_members_counts]
(
	[reviews_count] ASC,
	[member_id] ASC
)
INCLUDE([at_member_id],[applicants_count],[elections_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[messages]') AND name = N'_dta_index_messages_6_295672101__K3_K16')
CREATE NONCLUSTERED INDEX [_dta_index_messages_6_295672101__K3_K16] ON [dbo].[messages]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[moderator_check]') AND name = N'idx_moderator_check_001')
CREATE NONCLUSTERED INDEX [idx_moderator_check_001] ON [dbo].[moderator_check]
(
	[menu_id] ASC,
	[delete_flag] ASC,
	[create_date] ASC
)
INCLUDE([moderator_check_id],[chk_comment_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[moderator_check]') AND name = N'idx_moderator_check_002')
CREATE NONCLUSTERED INDEX [idx_moderator_check_002] ON [dbo].[moderator_check]
(
	[moderator_id] ASC,
	[create_date] ASC
)
INCLUDE([moderator_check_id],[chk_comment_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[moderator_check]') AND name = N'idx_moderator_check_003')
CREATE NONCLUSTERED INDEX [idx_moderator_check_003] ON [dbo].[moderator_check]
(
	[chk_comment_id] ASC,
	[create_date] ASC
)
INCLUDE([update_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[moderator_check]') AND name = N'index_for_admin_review_proof')
CREATE NONCLUSTERED INDEX [index_for_admin_review_proof] ON [dbo].[moderator_check]
(
	[create_date] ASC,
	[chk_comment_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[moderator_check_logs]') AND name = N'moderator_check_logs_IDX_001')
CREATE NONCLUSTERED INDEX [moderator_check_logs_IDX_001] ON [dbo].[moderator_check_logs]
(
	[menu_id] ASC,
	[delete_flag] ASC,
	[create_date] ASC
)
INCLUDE([id],[chk_comment_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mpf_accounts]') AND name = N'UQ_IDX_mpf_accounts_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_mpf_accounts_001] ON [dbo].[mpf_accounts]
(
	[email] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mpf_p_applies]') AND name = N'IDX_mpf_p_applies_001')
CREATE NONCLUSTERED INDEX [IDX_mpf_p_applies_001] ON [dbo].[mpf_p_applies]
(
	[account_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mpf_p_applies]') AND name = N'IDX_mpf_p_applies_002')
CREATE NONCLUSTERED INDEX [IDX_mpf_p_applies_002] ON [dbo].[mpf_p_applies]
(
	[apply_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mpf_p_apply_additional_info_drafts]') AND name = N'IDX_mpf_p_apply_additional_info_drafts_001')
CREATE NONCLUSTERED INDEX [IDX_mpf_p_apply_additional_info_drafts_001] ON [dbo].[mpf_p_apply_additional_info_drafts]
(
	[mpf_p_apply_regist_draft_id] ASC,
	[mpf_p_apply_additional_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mpf_p_apply_additional_infos]') AND name = N'IDX_mpf_p_apply_additional_infos_001')
CREATE NONCLUSTERED INDEX [IDX_mpf_p_apply_additional_infos_001] ON [dbo].[mpf_p_apply_additional_infos]
(
	[mpf_p_apply_id] ASC,
	[mpf_p_apply_additional_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mpf_p_apply_regist_multilingual_drafts]') AND name = N'IDX_mpf_p_apply_regist_multilingual_drafts_001')
CREATE NONCLUSTERED INDEX [IDX_mpf_p_apply_regist_multilingual_drafts_001] ON [dbo].[mpf_p_apply_regist_multilingual_drafts]
(
	[mpf_p_apply_draft_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mpf_p_apply_regist_multilinguals]') AND name = N'IDX_mpf_p_apply_regist_multilinguals_001')
CREATE NONCLUSTERED INDEX [IDX_mpf_p_apply_regist_multilinguals_001] ON [dbo].[mpf_p_apply_regist_multilinguals]
(
	[mpf_p_apply_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mpf_p_apply_sts_changes]') AND name = N'IDX_mpf_p_apply_sts_changes_001')
CREATE NONCLUSTERED INDEX [IDX_mpf_p_apply_sts_changes_001] ON [dbo].[mpf_p_apply_sts_changes]
(
	[mpf_p_apply_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pickup_ranking_details]') AND name = N'available')
CREATE NONCLUSTERED INDEX [available] ON [dbo].[pickup_ranking_details]
(
	[pickup_ranking_id] ASC,
	[display_order] ASC
)
INCLUDE([id],[category_type],[category_id],[title],[display_type]) 
WHERE ([display_order]<>(0) AND [deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pickup_rankings]') AND name = N'by_date_desc')
CREATE NONCLUSTERED INDEX [by_date_desc] ON [dbo].[pickup_rankings]
(
	[from_at] DESC
)
INCLUDE([id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pickups]') AND name = N'available')
CREATE NONCLUSTERED INDEX [available] ON [dbo].[pickups]
(
	[opened_at] DESC
)
INCLUDE([id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pickups_boards]') AND name = N'by_pickup_id')
CREATE NONCLUSTERED INDEX [by_pickup_id] ON [dbo].[pickups_boards]
(
	[pickup_id] ASC,
	[updated_at] DESC
)
INCLUDE([board_id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[point_passbook_details]') AND name = N'by_date')
CREATE NONCLUSTERED INDEX [by_date] ON [dbo].[point_passbook_details]
(
	[point_passbook_id] ASC,
	[date] ASC
)
INCLUDE([point_type_id],[bp]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[point_passbook_details]') AND name = N'for_calculate_consume')
CREATE NONCLUSTERED INDEX [for_calculate_consume] ON [dbo].[point_passbook_details]
(
	[point_passbook_id] ASC,
	[date] ASC
)
INCLUDE([bp]) 
WHERE ([bp]<(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[point_passbook_details]') AND name = N'for_calculate_gain')
CREATE NONCLUSTERED INDEX [for_calculate_gain] ON [dbo].[point_passbook_details]
(
	[point_passbook_id] ASC,
	[date] ASC
)
INCLUDE([bp]) 
WHERE ([bp]>(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[point_passbook_remarks]') AND name = N'by_point_passbook_detail_id')
CREATE UNIQUE NONCLUSTERED INDEX [by_point_passbook_detail_id] ON [dbo].[point_passbook_remarks]
(
	[point_passbook_detail_id] ASC
)
INCLUDE([id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[point_passbooks]') AND name = N'by_at_member_id')
CREATE UNIQUE NONCLUSTERED INDEX [by_at_member_id] ON [dbo].[point_passbooks]
(
	[at_member_id] ASC
)
INCLUDE([id],[rebalanced_bp],[expired_bp],[suspend_flag]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[point_supplies]') AND name = N'by_valid_at')
CREATE NONCLUSTERED INDEX [by_valid_at] ON [dbo].[point_supplies]
(
	[valid_at] ASC
)
INCLUDE([id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouch_comments]') AND name = N'IDX_pouch_comments_001')
CREATE NONCLUSTERED INDEX [IDX_pouch_comments_001] ON [dbo].[pouch_comments]
(
	[pouch_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouch_frames]') AND name = N'IDX_pouch_frames_001')
CREATE NONCLUSTERED INDEX [IDX_pouch_frames_001] ON [dbo].[pouch_frames]
(
	[premium_flag] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouch_frames]') AND name = N'IDX_pouch_frames_002')
CREATE NONCLUSTERED INDEX [IDX_pouch_frames_002] ON [dbo].[pouch_frames]
(
	[pouch_campaign_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouch_frames]') AND name = N'IDX_pouch_frames_003')
CREATE NONCLUSTERED INDEX [IDX_pouch_frames_003] ON [dbo].[pouch_frames]
(
	[brand_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouch_skins]') AND name = N'IDX_pouch_skins_001')
CREATE NONCLUSTERED INDEX [IDX_pouch_skins_001] ON [dbo].[pouch_skins]
(
	[premium_flag] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouch_skins]') AND name = N'IDX_pouch_skins_002')
CREATE NONCLUSTERED INDEX [IDX_pouch_skins_002] ON [dbo].[pouch_skins]
(
	[pouch_campaign_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouch_skins]') AND name = N'IDX_pouch_skins_003')
CREATE NONCLUSTERED INDEX [IDX_pouch_skins_003] ON [dbo].[pouch_skins]
(
	[brand_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouch_themes]') AND name = N'IDX_pouch_themes_001')
CREATE NONCLUSTERED INDEX [IDX_pouch_themes_001] ON [dbo].[pouch_themes]
(
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouch_themes]') AND name = N'IDX_pouch_themes_002')
CREATE NONCLUSTERED INDEX [IDX_pouch_themes_002] ON [dbo].[pouch_themes]
(
	[deleted_flag] ASC,
	[start_at] DESC,
	[id] DESC
)
INCLUDE([name],[end_at],[created_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouches]') AND name = N'IDX_pouches_001')
CREATE NONCLUSTERED INDEX [IDX_pouches_001] ON [dbo].[pouches]
(
	[at_member_id] ASC,
	[pouch_theme_id] ASC,
	[pouch_category_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouches]') AND name = N'IDX_puches_002')
CREATE NONCLUSTERED INDEX [IDX_puches_002] ON [dbo].[pouches]
(
	[draft_flag] ASC,
	[deleted_flag] ASC,
	[pouch_theme_id] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouches]') AND name = N'_dta_index_pouches_6_1390224303__K12_K24_K5_K1_K7_K2_K8_K6_K13_3_4_9_10_11_15')
CREATE NONCLUSTERED INDEX [_dta_index_pouches_6_1390224303__K12_K24_K5_K1_K7_K2_K8_K6_K13_3_4_9_10_11_15] ON [dbo].[pouches]
(
	[draft_flag] ASC,
	[deleted_flag] ASC,
	[pouch_category_id] ASC,
	[id] ASC,
	[pouch_frame_id] ASC,
	[at_member_id] ASC,
	[pouch_skin_id] ASC,
	[pouch_theme_id] ASC,
	[display_date] ASC
)
INCLUDE([title],[description],[like_count],[comment_count],[favorite_count],[created_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouches_likes]') AND name = N'IDX_pouches_likes_001')
CREATE NONCLUSTERED INDEX [IDX_pouches_likes_001] ON [dbo].[pouches_likes]
(
	[pouch_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouches_products]') AND name = N'IDX_pouches_products_001')
CREATE NONCLUSTERED INDEX [IDX_pouches_products_001] ON [dbo].[pouches_products]
(
	[pouch_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouches_temporary]') AND name = N'IDX_pouches_temporary_001')
CREATE NONCLUSTERED INDEX [IDX_pouches_temporary_001] ON [dbo].[pouches_temporary]
(
	[pouch_theme_id] ASC,
	[pouch_category_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouches_temporary_products]') AND name = N'IDX_pouches_temporary_products_001')
CREATE NONCLUSTERED INDEX [IDX_pouches_temporary_products_001] ON [dbo].[pouches_temporary_products]
(
	[pouches_temporary_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pr_areas]') AND name = N'IDX_pr_areas_001')
CREATE NONCLUSTERED INDEX [IDX_pr_areas_001] ON [dbo].[pr_areas]
(
	[brand_id] ASC,
	[group_id] ASC,
	[draft_flag] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pr_areas]') AND name = N'by_brand')
CREATE NONCLUSTERED INDEX [by_brand] ON [dbo].[pr_areas]
(
	[brand_id] ASC,
	[start_at] ASC
)
INCLUDE([end_at]) 
WHERE ([istyle_stop_flag]=(0) AND [client_stop_flag]=(0) AND [draft_flag]=(0) AND [deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pr_areas]') AND name = N'by_date')
CREATE NONCLUSTERED INDEX [by_date] ON [dbo].[pr_areas]
(
	[start_at] ASC
)
INCLUDE([brand_id],[end_at]) 
WHERE ([istyle_stop_flag]=(0) AND [client_stop_flag]=(0) AND [draft_flag]=(0) AND [deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_common_subscribes]') AND name = N'IDX_present_common_subscribes_001')
CREATE NONCLUSTERED INDEX [IDX_present_common_subscribes_001] ON [dbo].[present_common_subscribes]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([present_common_id],[lottery_status],[device]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_commons]') AND name = N'IDX_present_commons_001')
CREATE NONCLUSTERED INDEX [IDX_present_commons_001] ON [dbo].[present_commons]
(
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[type],[parent_id],[device],[name],[elect_num],[note],[catch_copy],[contact],[supplyer],[lottery_status],[elected_at],[elected_by],[elected_by_name],[sample_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_commons]') AND name = N'UQ_present_commons')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_present_commons] ON [dbo].[present_commons]
(
	[type] ASC,
	[parent_id] ASC
)
INCLUDE([id],[device],[start_at],[end_at],[name],[elect_num],[note],[catch_copy],[contact],[supplyer],[lottery_status],[elected_at],[elected_by],[elected_by_name],[sample_flag],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_commons]') AND name = N'_dta_index_present_commons_6_652737578__K27_K2_K4_3_5_6_7_8_9_10_17')
CREATE NONCLUSTERED INDEX [_dta_index_present_commons_6_652737578__K27_K2_K4_3_5_6_7_8_9_10_17] ON [dbo].[present_commons]
(
	[deleted_flag] ASC,
	[type] ASC,
	[device] ASC
)
INCLUDE([parent_id],[start_at],[end_at],[name],[elect_num],[note],[catch_copy],[sample_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_commons]') AND name = N'_dta_index_present_commons_6_652737578__K3_K2_K27_K4_5_6')
CREATE NONCLUSTERED INDEX [_dta_index_present_commons_6_652737578__K3_K2_K27_K4_5_6] ON [dbo].[present_commons]
(
	[parent_id] ASC,
	[type] ASC,
	[deleted_flag] ASC,
	[device] ASC
)
INCLUDE([start_at],[end_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_commons_products]') AND name = N'IDX_present_commons_products_001')
CREATE NONCLUSTERED INDEX [IDX_present_commons_products_001] ON [dbo].[present_commons_products]
(
	[present_common_id] DESC,
	[deleted_flag] ASC
)
INCLUDE([id],[product_id],[sort_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_products]') AND name = N'by_present_id')
CREATE NONCLUSTERED INDEX [by_present_id] ON [dbo].[present_products]
(
	[present_id] ASC,
	[product_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_products]') AND name = N'by_product_id')
CREATE NONCLUSTERED INDEX [by_product_id] ON [dbo].[present_products]
(
	[product_id] ASC,
	[present_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_ship_froms]') AND name = N'index_present_id')
CREATE NONCLUSTERED INDEX [index_present_id] ON [dbo].[present_ship_froms]
(
	[present_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'for_move_old')
CREATE NONCLUSTERED INDEX [for_move_old] ON [dbo].[present_subscribes]
(
	[created_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'index_present_subscribes_at_member_id')
CREATE NONCLUSTERED INDEX [index_present_subscribes_at_member_id] ON [dbo].[present_subscribes]
(
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'index_present_subscribes_present_id')
CREATE NONCLUSTERED INDEX [index_present_subscribes_present_id] ON [dbo].[present_subscribes]
(
	[present_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'index_present_subscribes_present_id_lucky_code')
CREATE NONCLUSTERED INDEX [index_present_subscribes_present_id_lucky_code] ON [dbo].[present_subscribes]
(
	[present_id] ASC,
	[lucky_code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[presents]') AND name = N'_dta_index_presents_6_1538820544__K2_K3_K4_K29_K30_K16_K32_K1_K13_K17_K18_6_7_8_10')
CREATE NONCLUSTERED INDEX [_dta_index_presents_6_1538820544__K2_K3_K4_K29_K30_K16_K32_K1_K13_K17_K18_6_7_8_10] ON [dbo].[presents]
(
	[year] ASC,
	[month] ASC,
	[period_id] ASC,
	[deleted_flag] ASC,
	[beauty_point] ASC,
	[banner_flag] ASC,
	[device] ASC,
	[id] ASC,
	[brand_id] ASC,
	[banner_upload_id] ASC,
	[detail_upload_id] ASC
)
INCLUDE([presentname],[comment],[elect_num],[note]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[presents]') AND name = N'_dta_index_presents_6_1538820544__K2_K3_K4_K29_K32_K1')
CREATE NONCLUSTERED INDEX [_dta_index_presents_6_1538820544__K2_K3_K4_K29_K32_K1] ON [dbo].[presents]
(
	[year] ASC,
	[month] ASC,
	[period_id] ASC,
	[deleted_flag] ASC,
	[device] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[presents]') AND name = N'index_presents_base_sort')
CREATE NONCLUSTERED INDEX [index_presents_base_sort] ON [dbo].[presents]
(
	[year] DESC,
	[month] DESC,
	[period_id] ASC,
	[sort_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[presents]') AND name = N'index_presents_brand_id')
CREATE NONCLUSTERED INDEX [index_presents_brand_id] ON [dbo].[presents]
(
	[brand_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[presents]') AND name = N'index_presents_id_desc')
CREATE NONCLUSTERED INDEX [index_presents_id_desc] ON [dbo].[presents]
(
	[id] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[presents_at_members_counts]') AND name = N'index_presents_at_members_counts_at_member_id')
CREATE NONCLUSTERED INDEX [index_presents_at_members_counts_at_member_id] ON [dbo].[presents_at_members_counts]
(
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[presents_at_members_counts]') AND name = N'index_presents_at_members_counts_base_sort')
CREATE NONCLUSTERED INDEX [index_presents_at_members_counts_base_sort] ON [dbo].[presents_at_members_counts]
(
	[elections_count] ASC,
	[reviews_count] DESC,
	[applicants_count] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus]') AND name = N'UQ_IDX_product_grade_skus_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_product_grade_skus_001] ON [dbo].[product_grade_skus]
(
	[jan_code_id] ASC
)
WHERE ([deleted_flag]=(0) AND [jan_code_id] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus]') AND name = N'_dta_index_product_grade_skus_6_708353738__K2_K18_K1_K3_K4_5_6_7')
CREATE NONCLUSTERED INDEX [_dta_index_product_grade_skus_6_708353738__K2_K18_K1_K3_K4_5_6_7] ON [dbo].[product_grade_skus]
(
	[product_grade_id] ASC,
	[deleted_flag] ASC,
	[id] ASC,
	[obsoleted] ASC,
	[release_date] ASC
)
INCLUDE([release_date_display_type],[image_content],[maker_color_code]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus]') AND name = N'_dta_index_product_grade_skus_6_708353738__K2_K18_K7_K3_K4_K1')
CREATE NONCLUSTERED INDEX [_dta_index_product_grade_skus_6_708353738__K2_K18_K7_K3_K4_K1] ON [dbo].[product_grade_skus]
(
	[product_grade_id] ASC,
	[deleted_flag] ASC,
	[maker_color_code] ASC,
	[obsoleted] ASC,
	[release_date] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus_product_istyle_colors]') AND name = N'UQ_IDX_product_grade_skus_product_istyle_colors_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_product_grade_skus_product_istyle_colors_001] ON [dbo].[product_grade_skus_product_istyle_colors]
(
	[product_grade_sku_id] ASC,
	[product_istyle_color_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus_uploads]') AND name = N'IDX_product_grade_skus_uploads_001')
CREATE NONCLUSTERED INDEX [IDX_product_grade_skus_uploads_001] ON [dbo].[product_grade_skus_uploads]
(
	[upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus_uploads]') AND name = N'UQ_IDX_product_grade_skus_uploads_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_product_grade_skus_uploads_001] ON [dbo].[product_grade_skus_uploads]
(
	[product_grade_sku_id] ASC,
	[upload_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus_uploads]') AND name = N'_dta_index_product_grade_skus_uploads_6_948354593__K2_K4')
CREATE NONCLUSTERED INDEX [_dta_index_product_grade_skus_uploads_6_948354593__K2_K4] ON [dbo].[product_grade_skus_uploads]
(
	[product_grade_sku_id] ASC,
	[display_type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades]') AND name = N'IDX_for_product_grades_001')
CREATE NONCLUSTERED INDEX [IDX_for_product_grades_001] ON [dbo].[product_grades]
(
	[product_id] ASC,
	[type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades]') AND name = N'_dta_index_product_grades_6_1189579276__K1_K20_K2')
CREATE NONCLUSTERED INDEX [_dta_index_product_grades_6_1189579276__K1_K20_K2] ON [dbo].[product_grades]
(
	[id] ASC,
	[deleted_flag] ASC,
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades]') AND name = N'index_product_grades')
CREATE NONCLUSTERED INDEX [index_product_grades] ON [dbo].[product_grades]
(
	[product_id] ASC,
	[type] ASC
)
INCLUDE([id],[opened_at],[closed_at]) 
WHERE ([deleted_flag]=(0) AND [display_order]<>(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades]') AND name = N'index_product_grades_for_recommend_search_product')
CREATE NONCLUSTERED INDEX [index_product_grades_for_recommend_search_product] ON [dbo].[product_grades]
(
	[deleted_flag] ASC,
	[display_order] ASC
)
INCLUDE([id],[product_id],[opened_at],[closed_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades_specifics]') AND name = N'index_by_product_grade_id')
CREATE NONCLUSTERED INDEX [index_by_product_grade_id] ON [dbo].[product_grades_specifics]
(
	[product_grade_id] ASC,
	[specific_id] ASC
)
INCLUDE([value],[content]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades_specifics]') AND name = N'index_by_specific_id')
CREATE NONCLUSTERED INDEX [index_by_specific_id] ON [dbo].[product_grades_specifics]
(
	[specific_id] ASC,
	[product_grade_id] ASC
)
INCLUDE([value],[content]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades_specifics]') AND name = N'index_for_product_search_mbl')
CREATE NONCLUSTERED INDEX [index_for_product_search_mbl] ON [dbo].[product_grades_specifics]
(
	[specific_id] ASC
)
INCLUDE([product_grade_id],[value],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades_specifics]') AND name = N'index_product_grades_specifics_for_recommend_search_product')
CREATE NONCLUSTERED INDEX [index_product_grades_specifics_for_recommend_search_product] ON [dbo].[product_grades_specifics]
(
	[deleted_flag] ASC,
	[specific_id] ASC,
	[content] ASC
)
INCLUDE([product_grade_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades_uploads]') AND name = N'IDX_product_grades_uploads_001')
CREATE NONCLUSTERED INDEX [IDX_product_grades_uploads_001] ON [dbo].[product_grades_uploads]
(
	[upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades_uploads]') AND name = N'IDX_product_grades_uploads_002')
CREATE NONCLUSTERED INDEX [IDX_product_grades_uploads_002] ON [dbo].[product_grades_uploads]
(
	[upload_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades_uploads]') AND name = N'by_product_grade')
CREATE NONCLUSTERED INDEX [by_product_grade] ON [dbo].[product_grades_uploads]
(
	[product_grade_id] ASC,
	[display_order] ASC
)
INCLUDE([upload_id]) 
WHERE ([display_order]<>(0) AND [deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products]') AND name = N'IDX_products_001')
CREATE NONCLUSTERED INDEX [IDX_products_001] ON [dbo].[products]
(
	[brand_id] ASC,
	[deleted_flag] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products]') AND name = N'IDX_products_002')
CREATE NONCLUSTERED INDEX [IDX_products_002] ON [dbo].[products]
(
	[brand_id] ASC,
	[id] ASC
)
INCLUDE([name],[kana]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products]') AND name = N'_dta_index_products_5_1037246750__K18')
CREATE NONCLUSTERED INDEX [_dta_index_products_5_1037246750__K18] ON [dbo].[products]
(
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products]') AND name = N'_dta_index_products_6_597577167__K18_K1_K2_4')
CREATE NONCLUSTERED INDEX [_dta_index_products_6_597577167__K18_K1_K2_4] ON [dbo].[products]
(
	[deleted_flag] ASC,
	[id] ASC,
	[brand_id] ASC
)
INCLUDE([name]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products]') AND name = N'_dta_index_products_6_597577167__K2_K18_K7_K1_K8')
CREATE NONCLUSTERED INDEX [_dta_index_products_6_597577167__K2_K18_K7_K1_K8] ON [dbo].[products]
(
	[brand_id] ASC,
	[deleted_flag] ASC,
	[obsoleted] ASC,
	[id] ASC,
	[reviews_count] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products]') AND name = N'index_for_product_search_mbl')
CREATE NONCLUSTERED INDEX [index_for_product_search_mbl] ON [dbo].[products]
(
	[deleted_flag] ASC
)
INCLUDE([id],[brand_id],[name],[kana]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products]') AND name = N'index_products_for_ranking_aggregation')
CREATE NONCLUSTERED INDEX [index_products_for_ranking_aggregation] ON [dbo].[products]
(
	[deleted_flag] ASC,
	[black_flag] ASC,
	[id] ASC
)
INCLUDE([obsoleted]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products]') AND name = N'index_products_with_black_flag')
CREATE NONCLUSTERED INDEX [index_products_with_black_flag] ON [dbo].[products]
(
	[deleted_flag] ASC,
	[id] ASC
)
INCLUDE([brand_id],[black_flag],[reviews_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products]') AND name = N'index_unique_name_brand_id_variant')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_name_brand_id_variant] ON [dbo].[products]
(
	[brand_id] ASC,
	[name] ASC,
	[variant] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products_effects]') AND name = N'index_products_effects_by_effect_id')
CREATE NONCLUSTERED INDEX [index_products_effects_by_effect_id] ON [dbo].[products_effects]
(
	[deleted_flag] ASC,
	[effect_id] ASC,
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products_ingredients]') AND name = N'index_unique_product_id_ingredient_id')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_product_id_ingredient_id] ON [dbo].[products_ingredients]
(
	[product_id] ASC,
	[ingredient_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products_item_categories]') AND name = N'index_products_item_categories_item_category_id')
CREATE NONCLUSTERED INDEX [index_products_item_categories_item_category_id] ON [dbo].[products_item_categories]
(
	[deleted_flag] ASC,
	[item_category_id] ASC,
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products_item_categories]') AND name = N'index_products_item_categories_product_id')
CREATE NONCLUSTERED INDEX [index_products_item_categories_product_id] ON [dbo].[products_item_categories]
(
	[deleted_flag] ASC,
	[product_id] ASC,
	[item_category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products_pickup_keywords]') AND name = N'UQ_IDX_products_pickup_keywords_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_products_pickup_keywords_001] ON [dbo].[products_pickup_keywords]
(
	[product_id] ASC,
	[pickup_keyword_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_beautists]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_beautists]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_brand_access_rankings]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_brand_access_rankings]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_brand_blogs]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_brand_blogs]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_brand_externalblogs]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_brand_externalblogs]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_brand_hot_rankings]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_brand_hot_rankings]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_brand_review_rankings]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_brand_review_rankings]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_brand_tops]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_brand_tops]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_faq_answers]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_faq_answers]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_faqs]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_faqs]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_interstitials]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_interstitials]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_items]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_items]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_magazine_lists]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_magazine_lists]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_mobile_shops]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_mobile_shops]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_print_shops]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_print_shops]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_product_lists]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_product_lists]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_products]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_products]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_products]') AND name = N'index_pv_products')
CREATE NONCLUSTERED INDEX [index_pv_products] ON [dbo].[pv_products]
(
	[product_id] ASC,
	[calculate_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_relate_blog_news]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_relate_blog_news]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_relate_brand_lists]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_relate_brand_lists]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_review_lists]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_review_lists]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_shop_details]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_shop_details]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_shops]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_shops]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_trends]') AND name = N'index_for_daily_count')
CREATE NONCLUSTERED INDEX [index_for_daily_count] ON [dbo].[pv_trends]
(
	[calculate_date] ASC,
	[brand_id] ASC
)
INCLUDE([pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_beauty_girl_navi_detail]') AND name = N'IDX_ranking_beauty_girl_navi_detail_001')
CREATE NONCLUSTERED INDEX [IDX_ranking_beauty_girl_navi_detail_001] ON [dbo].[ranking_beauty_girl_navi_detail]
(
	[category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_cosmecom_hot_products]') AND name = N'UQ_IDX_ranking_cosmecom_hot_products_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_ranking_cosmecom_hot_products_001] ON [dbo].[ranking_cosmecom_hot_products]
(
	[cosmecom_category_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_favorite_reviews]') AND name = N'index_by_date_index')
CREATE UNIQUE NONCLUSTERED INDEX [index_by_date_index] ON [dbo].[ranking_favorite_reviews]
(
	[date_index] ASC
)
INCLUDE([date],[start],[max_rank],[max_display_order]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_favorite_reviews_detail]') AND name = N'index_by_date_by_at_member_id_by_display_order')
CREATE NONCLUSTERED INDEX [index_by_date_by_at_member_id_by_display_order] ON [dbo].[ranking_favorite_reviews_detail]
(
	[date] ASC,
	[at_member_id] ASC,
	[display_order] ASC
)
INCLUDE([review_id],[rank]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_favorite_reviews_detail]') AND name = N'index_by_date_by_display_order')
CREATE UNIQUE NONCLUSTERED INDEX [index_by_date_by_display_order] ON [dbo].[ranking_favorite_reviews_detail]
(
	[date] ASC,
	[display_order] ASC
)
INCLUDE([review_id],[rank],[rank_diff]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_hot_tags_detail]') AND name = N'IDX_ranking_hot_tags_detail')
CREATE NONCLUSTERED INDEX [IDX_ranking_hot_tags_detail] ON [dbo].[ranking_hot_tags_detail]
(
	[date] ASC
)
INCLUDE([target_type_id],[target_id],[rank]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_keyword]') AND name = N'for_review_trend')
CREATE NONCLUSTERED INDEX [for_review_trend] ON [dbo].[ranking_keyword]
(
	[date] ASC,
	[product_id] ASC,
	[first_key] ASC
)
INCLUDE([rank]) 
WHERE ([key_id]=(1) AND [rank]<=(50) AND [display_order] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_keyword]') AND name = N'product_ranking')
CREATE NONCLUSTERED INDEX [product_ranking] ON [dbo].[ranking_keyword]
(
	[date] ASC,
	[key_id] ASC,
	[first_key] ASC,
	[display_order] ASC
)
INCLUDE([product_id],[point],[review_count],[recommend_avg],[rank],[rank_diff]) 
WHERE ([display_order] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_keyword]') AND name = N'product_ranking_rise')
CREATE NONCLUSTERED INDEX [product_ranking_rise] ON [dbo].[ranking_keyword]
(
	[date] ASC,
	[key_id] ASC,
	[first_key] ASC,
	[diff_display_order] ASC
)
INCLUDE([product_id],[point],[review_count],[recommend_avg],[rank],[rank_diff]) 
WHERE ([diff_display_order] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_keyword_snapshot]') AND name = N'for_keyword_snapshot_ranking')
CREATE NONCLUSTERED INDEX [for_keyword_snapshot_ranking] ON [dbo].[ranking_keyword_snapshot]
(
	[key_id] ASC,
	[first_key] ASC,
	[display_order] ASC
)
INCLUDE([second_key],[product_id],[point],[review_count],[recommend_avg],[rank]) 
WHERE ([display_order]<=(3))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_keyword_snapshot]') AND name = N'for_keyword_snapshot_ranking_by_second_key')
CREATE NONCLUSTERED INDEX [for_keyword_snapshot_ranking_by_second_key] ON [dbo].[ranking_keyword_snapshot]
(
	[key_id] ASC,
	[second_key] ASC,
	[display_order] ASC
)
INCLUDE([first_key],[product_id],[point],[review_count],[recommend_avg],[rank]) 
WHERE ([display_order]<=(3))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_keyword_snapshot]') AND name = N'index_ranking_keyword_snapshot')
CREATE NONCLUSTERED INDEX [index_ranking_keyword_snapshot] ON [dbo].[ranking_keyword_snapshot]
(
	[key_id] ASC,
	[first_key] ASC,
	[display_order] ASC
)
INCLUDE([product_id],[point],[review_count],[recommend_avg],[rank]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_keyword_snapshot]') AND name = N'index_ranking_keyword_snapshot_by_second_key')
CREATE NONCLUSTERED INDEX [index_ranking_keyword_snapshot_by_second_key] ON [dbo].[ranking_keyword_snapshot]
(
	[key_id] ASC,
	[first_key] ASC,
	[second_key] ASC,
	[display_order] ASC
)
INCLUDE([product_id],[point],[review_count],[recommend_avg],[rank]) 
WHERE ([display_order]<=(3))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_products]') AND name = N'by_date_index')
CREATE NONCLUSTERED INDEX [by_date_index] ON [dbo].[ranking_products]
(
	[date_index] ASC
)
INCLUDE([date],[start],[max_rank],[max_display_order]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_respondent_detail]') AND name = N'IDX_ranking_respondent_detail_001')
CREATE NONCLUSTERED INDEX [IDX_ranking_respondent_detail_001] ON [dbo].[ranking_respondent_detail]
(
	[display_order] ASC
)
INCLUDE([ranking_respondent_id],[at_member_id],[point],[rank],[rank_diff]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_reviewer_detail]') AND name = N'IDX_ranking_reviewer_detail_001')
CREATE NONCLUSTERED INDEX [IDX_ranking_reviewer_detail_001] ON [dbo].[ranking_reviewer_detail]
(
	[display_order] ASC
)
INCLUDE([ranking_reviewer_id],[at_member_id],[point],[rank],[rank_diff]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_reviewers]') AND name = N'IDX_ranking_reviewers_001')
CREATE NONCLUSTERED INDEX [IDX_ranking_reviewers_001] ON [dbo].[ranking_reviewers]
(
	[reviewer_category_id] ASC,
	[date_index] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_shopping_product_accesses]') AND name = N'UQ_IDX_ranking_shopping_product_accesses_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_ranking_shopping_product_accesses_001] ON [dbo].[ranking_shopping_product_accesses]
(
	[concern_id] ASC,
	[date_index] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[recommend_ignore_reviews_tags]') AND name = N'IDX_recommend_ignore_reviews_tags')
CREATE NONCLUSTERED INDEX [IDX_recommend_ignore_reviews_tags] ON [dbo].[recommend_ignore_reviews_tags]
(
	[product_id] ASC
)
INCLUDE([tag_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[recommend_tags]') AND name = N'index_recommend_tag')
CREATE NONCLUSTERED INDEX [index_recommend_tag] ON [dbo].[recommend_tags]
(
	[opened_at] ASC,
	[closed_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[recommend_tags_details]') AND name = N'index_recommend_tags_details')
CREATE NONCLUSTERED INDEX [index_recommend_tags_details] ON [dbo].[recommend_tags_details]
(
	[recommend_tag_id] ASC,
	[tag_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[retail_stock_management_chain]') AND name = N'IDX_retail_stock_management_chain_001')
CREATE NONCLUSTERED INDEX [IDX_retail_stock_management_chain_001] ON [dbo].[retail_stock_management_chain]
(
	[retail_stock_management_client_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([name],[kana]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[retail_stock_management_client]') AND name = N'IDX_retail_stock_management_client_001')
CREATE NONCLUSTERED INDEX [IDX_retail_stock_management_client_001] ON [dbo].[retail_stock_management_client]
(
	[stop_flag] ASC,
	[deleted_flag] ASC
)
INCLUDE([name]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[retail_stock_management_jan]') AND name = N'IDX_jan_codes_001')
CREATE NONCLUSTERED INDEX [IDX_jan_codes_001] ON [dbo].[retail_stock_management_jan]
(
	[jan_code] ASC,
	[deleted_flag] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[retail_stock_management_jan]') AND name = N'IDX_retail_stock_management_jan_001')
CREATE NONCLUSTERED INDEX [IDX_retail_stock_management_jan_001] ON [dbo].[retail_stock_management_jan]
(
	[retail_stock_management_store_id] ASC,
	[jan_code] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[retail_stock_management_store]') AND name = N'IDX_retail_stock_management_store_001')
CREATE NONCLUSTERED INDEX [IDX_retail_stock_management_store_001] ON [dbo].[retail_stock_management_store]
(
	[retail_stock_management_chain_id] ASC,
	[prefecture_id] ASC,
	[start_date] ASC,
	[end_date] ASC,
	[deleted_flag] ASC
)
INCLUDE([name],[municipality],[municipality_kana],[address]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_authes]') AND name = N'index_review_authes_review_id')
CREATE NONCLUSTERED INDEX [index_review_authes_review_id] ON [dbo].[review_authes]
(
	[review_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_descriptions]') AND name = N'IDX_review_descriptions_001')
CREATE NONCLUSTERED INDEX [IDX_review_descriptions_001] ON [dbo].[review_descriptions]
(
	[updated_at] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_descriptions]') AND name = N'for_abs')
CREATE NONCLUSTERED INDEX [for_abs] ON [dbo].[review_descriptions]
(
	[review_id] ASC
)
INCLUDE([content]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_drafts]') AND name = N'index_for_api')
CREATE NONCLUSTERED INDEX [index_for_api] ON [dbo].[review_drafts]
(
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_favorites_histories]') AND name = N'index_by_voted_at')
CREATE NONCLUSTERED INDEX [index_by_voted_at] ON [dbo].[review_favorites_histories]
(
	[voted_at] ASC
)
INCLUDE([review_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_favorites_histories]') AND name = N'index_for_admin_review_thanks_aggregate')
CREATE NONCLUSTERED INDEX [index_for_admin_review_thanks_aggregate] ON [dbo].[review_favorites_histories]
(
	[channel_to_vote] ASC,
	[voted_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_favorites_histories]') AND name = N'index_unique_review_id_at_member_id')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_review_id_at_member_id] ON [dbo].[review_favorites_histories]
(
	[review_id] ASC,
	[at_member_id] ASC
)
WHERE ([at_member_id] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_favorites_histories]') AND name = N'index_unique_review_id_visitor_id')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_review_id_visitor_id] ON [dbo].[review_favorites_histories]
(
	[review_id] ASC,
	[visitor_id] ASC
)
WHERE ([visitor_id] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_first_publish_dates]') AND name = N'index_review_first_publish_dates_for_first_published_at')
CREATE NONCLUSTERED INDEX [index_review_first_publish_dates_for_first_published_at] ON [dbo].[review_first_publish_dates]
(
	[first_published_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_details]') AND name = N'IDX_review_pickup_details_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_details_001] ON [dbo].[review_pickup_details]
(
	[review_pickup_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([border_color_type],[pc_pv_counter],[sp_pv_counter],[pc_link_url],[sp_link_url],[button_text],[pc_button_url],[sp_button_url],[provider],[planner]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_details]') AND name = N'IDX_review_pickup_details_upload_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_details_upload_001] ON [dbo].[review_pickup_details]
(
	[pc_upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_details]') AND name = N'IDX_review_pickup_details_upload_002')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_details_upload_002] ON [dbo].[review_pickup_details]
(
	[sp_upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_keywords]') AND name = N'IDX_review_pickup_keywords_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_keywords_001] ON [dbo].[review_pickup_keywords]
(
	[review_pickup_id] ASC,
	[keyword] ASC,
	[keyword_division] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_keywords]') AND name = N'IDX_review_pickup_keywords_category_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_keywords_category_001] ON [dbo].[review_pickup_keywords]
(
	[category_table_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_keywords]') AND name = N'IDX_review_pickup_keywords_category_002')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_keywords_category_002] ON [dbo].[review_pickup_keywords]
(
	[category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_outside_socials]') AND name = N'IDX_review_pickup_outside_socials_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_outside_socials_001] ON [dbo].[review_pickup_outside_socials]
(
	[review_pickup_id] ASC,
	[replace_at] ASC,
	[deleted_flag] ASC
)
INCLUDE([title],[description]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_pc_leads]') AND name = N'IDX_review_pickup_pc_leads_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_pc_leads_001] ON [dbo].[review_pickup_pc_leads]
(
	[review_pickup_id] ASC,
	[replace_at] ASC,
	[hot_brand_display_flag] ASC,
	[new_brand_display_flag] ASC,
	[product_top_display_flag] ASC,
	[product_reviews_display_flag] ASC,
	[product_reviews_brand_display_flag] ASC,
	[product_other_display_flag] ASC,
	[deleted_flag] ASC
)
INCLUDE([s_link_url],[text_s],[text_l],[l_link_url]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_pc_leads]') AND name = N'IDX_review_pickup_pc_leads_upload_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_pc_leads_upload_001] ON [dbo].[review_pickup_pc_leads]
(
	[s_upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_pc_leads]') AND name = N'IDX_review_pickup_pc_leads_upload_002')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_pc_leads_upload_002] ON [dbo].[review_pickup_pc_leads]
(
	[l_upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_presents]') AND name = N'IDX_review_pickup_presents_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_presents_001] ON [dbo].[review_pickup_presents]
(
	[review_pickup_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([title],[image_type],[caption],[pc_link_url],[sp_link_url]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_presents]') AND name = N'IDX_review_pickup_presents_upload_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_presents_upload_001] ON [dbo].[review_pickup_presents]
(
	[upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_reviews]') AND name = N'IDX_review_pickup_reviews_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_reviews_001] ON [dbo].[review_pickup_reviews]
(
	[review_pickup_id] ASC,
	[display_order] ASC,
	[deleted_flag] ASC
)
INCLUDE([nickname],[age],[skin_type],[skin_type_display_flag],[hair_type],[hair_type_display_flag],[recommend],[title]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_reviews]') AND name = N'IDX_review_pickup_reviews_upload_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_reviews_upload_001] ON [dbo].[review_pickup_reviews]
(
	[character_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_reviews]') AND name = N'IDX_review_pickup_reviews_upload_002')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_reviews_upload_002] ON [dbo].[review_pickup_reviews]
(
	[upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_reviews]') AND name = N'IDX_review_pickup_reviews_upload_003')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_reviews_upload_003] ON [dbo].[review_pickup_reviews]
(
	[review_upload_id1] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_reviews]') AND name = N'IDX_review_pickup_reviews_upload_004')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_reviews_upload_004] ON [dbo].[review_pickup_reviews]
(
	[review_upload_id2] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_reviews]') AND name = N'IDX_review_pickup_reviews_upload_005')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_reviews_upload_005] ON [dbo].[review_pickup_reviews]
(
	[review_upload_id3] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_sp_leads]') AND name = N'IDX_review_pickup_sp_leads_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_sp_leads_001] ON [dbo].[review_pickup_sp_leads]
(
	[review_pickup_id] ASC,
	[replace_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_sp_leads]') AND name = N'IDX_review_pickup_sp_leads_upload_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_sp_leads_upload_001] ON [dbo].[review_pickup_sp_leads]
(
	[top_sp_upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_sp_leads]') AND name = N'IDX_review_pickup_sp_leads_upload_002')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_sp_leads_upload_002] ON [dbo].[review_pickup_sp_leads]
(
	[tieup_list_sp_upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_sp_leads]') AND name = N'IDX_review_pickup_sp_leads_upload_003')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_sp_leads_upload_003] ON [dbo].[review_pickup_sp_leads]
(
	[tieup_list_upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_sp_leads]') AND name = N'IDX_review_pickup_sp_leads_upload_004')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_sp_leads_upload_004] ON [dbo].[review_pickup_sp_leads]
(
	[brand_top_upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickup_sp_leads]') AND name = N'IDX_review_pickup_sp_leads_upload_005')
CREATE NONCLUSTERED INDEX [IDX_review_pickup_sp_leads_upload_005] ON [dbo].[review_pickup_sp_leads]
(
	[product_upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_pickups]') AND name = N'IDX_review_pickups_001')
CREATE NONCLUSTERED INDEX [IDX_review_pickups_001] ON [dbo].[review_pickups]
(
	[product_id] ASC,
	[reviewlist_id] ASC,
	[opened_at] ASC,
	[closed_at] ASC,
	[display_flag] ASC,
	[deleted_flag] ASC,
	[magazine_flag] ASC,
	[reviewlist_type_pc] ASC,
	[reviewlist_type_sp] ASC
)
INCLUDE([recommend_avg_display_flag],[point_display_flag],[reviews_count_display_flag],[review_link_display_flag],[price],[content]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_product_obtain_change_logs]') AND name = N'index_review_id')
CREATE NONCLUSTERED INDEX [index_review_id] ON [dbo].[review_product_obtain_change_logs]
(
	[review_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_tracking_infos]') AND name = N'IDX_review_tracking_infos_002')
CREATE NONCLUSTERED INDEX [IDX_review_tracking_infos_002] ON [dbo].[review_tracking_infos]
(
	[at_member_id] ASC,
	[product_id] ASC,
	[visitor_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_tracking_infos]') AND name = N'IDX_review_traking_infos_001')
CREATE NONCLUSTERED INDEX [IDX_review_traking_infos_001] ON [dbo].[review_tracking_infos]
(
	[created_at] ASC,
	[at_member_id] ASC,
	[product_id] ASC,
	[visitor_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_useful_review_candidate_datas]') AND name = N'uk_review_useful_review_candidate_datas_review_id')
CREATE UNIQUE NONCLUSTERED INDEX [uk_review_useful_review_candidate_datas_review_id] ON [dbo].[review_useful_review_candidate_datas]
(
	[review_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'IDX_reviews_001')
CREATE NONCLUSTERED INDEX [IDX_reviews_001] ON [dbo].[reviews]
(
	[draft_flag] ASC,
	[description_existence] ASC,
	[site_type] ASC,
	[check_status] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[product_id],[at_member_id],[recommend],[sample_flag],[display_date],[updated_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'_dta_index_reviews_5_1830297580__K11_K33_K12_K6_K1_K2')
CREATE NONCLUSTERED INDEX [_dta_index_reviews_5_1830297580__K11_K33_K12_K6_K1_K2] ON [dbo].[reviews]
(
	[description_existence] ASC,
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[id] ASC,
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'by_product_by_date')
CREATE NONCLUSTERED INDEX [by_product_by_date] ON [dbo].[reviews]
(
	[product_id] ASC,
	[display_date] ASC
)
INCLUDE([id],[description_existence],[recommend],[then_generation],[then_skin_type_id],[then_hair_type_id],[then_hair_volume_id],[purchase_channel_id],[sample_flag],[repeat_flag],[favorite_points]) 
WHERE ([deleted_flag]=(0) AND [site_type]=(0) AND [draft_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'by_product_by_description_by_date')
CREATE NONCLUSTERED INDEX [by_product_by_description_by_date] ON [dbo].[reviews]
(
	[product_id] ASC,
	[description_existence] ASC,
	[display_date] ASC
)
INCLUDE([id],[recommend],[then_generation],[then_skin_type_id],[then_hair_type_id],[then_hair_volume_id],[purchase_channel_id],[sample_flag],[repeat_flag],[favorite_points]) 
WHERE ([deleted_flag]=(0) AND [site_type]=(0) AND [draft_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'for_new_entries_by_at_member')
CREATE NONCLUSTERED INDEX [for_new_entries_by_at_member] ON [dbo].[reviews]
(
	[at_member_id] ASC,
	[display_date] DESC
)
INCLUDE([id]) 
WHERE ([deleted_flag]=(0) AND [site_type]=(0) AND [draft_flag]=(0) AND [description_existence]=(1))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'idx_reviews_001')
CREATE NONCLUSTERED INDEX [idx_reviews_001] ON [dbo].[reviews]
(
	[product_id] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[site_type] ASC,
	[then_skin_type_id] ASC,
	[deleted_flag] ASC,
	[display_date] ASC
)
INCLUDE([id],[at_member_id],[purchase_channel_id],[recommend],[sample_flag],[repeat_flag],[then_age]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_for_admin_review_aggregate')
CREATE NONCLUSTERED INDEX [index_for_admin_review_aggregate] ON [dbo].[reviews]
(
	[draft_flag] ASC,
	[channel_to_entry] ASC,
	[description_existence] ASC,
	[site_type] ASC,
	[deleted_flag] ASC,
	[recommend] ASC,
	[created_at] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_for_admin_review_proof')
CREATE NONCLUSTERED INDEX [index_for_admin_review_proof] ON [dbo].[reviews]
(
	[check_status] ASC,
	[description_existence] ASC,
	[deleted_flag] ASC,
	[draft_flag] ASC,
	[id] ASC
)
INCLUDE([display_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_for_admin_review_revision')
CREATE NONCLUSTERED INDEX [index_for_admin_review_revision] ON [dbo].[reviews]
(
	[description_existence] ASC,
	[deleted_flag] ASC,
	[draft_flag] ASC,
	[id] ASC
)
INCLUDE([display_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_for_bc_review_cloud')
CREATE NONCLUSTERED INDEX [index_for_bc_review_cloud] ON [dbo].[reviews]
(
	[site_type] ASC
)
INCLUDE([id],[product_id],[recommend],[draft_flag],[display_date],[description_existence],[favorite_points],[then_skin_type_id],[then_hair_type_id],[then_hair_volume_id],[then_generation],[updated_at],[deleted_at],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_for_product_reviews_mblopn')
CREATE NONCLUSTERED INDEX [index_for_product_reviews_mblopn] ON [dbo].[reviews]
(
	[product_id] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[site_type] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[display_date],[favorite_points]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_at_member_tags')
CREATE NONCLUSTERED INDEX [index_reviews_at_member_tags] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[at_member_id] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_check_reviews_01')
CREATE NONCLUSTERED INDEX [index_reviews_for_check_reviews_01] ON [dbo].[reviews]
(
	[draft_flag] ASC,
	[description_existence] ASC,
	[site_type] ASC,
	[check_status] ASC,
	[deleted_flag] ASC,
	[monitor_status] ASC,
	[recommend] ASC,
	[display_date] ASC
)
INCLUDE([id],[updated_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_favorite')
CREATE NONCLUSTERED INDEX [index_reviews_for_favorite] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[description_existence] ASC
)
INCLUDE([id],[product_id],[at_member_id],[favorite_points]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_new_review')
CREATE NONCLUSTERED INDEX [index_reviews_for_new_review] ON [dbo].[reviews]
(
	[product_id] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[display_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_one_products_point')
CREATE NONCLUSTERED INDEX [index_reviews_for_one_products_point] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[product_id] ASC,
	[display_date] ASC
)
INCLUDE([recommend]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_one_products_recommend_avg')
CREATE NONCLUSTERED INDEX [index_reviews_for_one_products_recommend_avg] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[product_id] ASC,
	[display_date] ASC
)
INCLUDE([recommend]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_other_good_product1')
CREATE NONCLUSTERED INDEX [index_reviews_for_other_good_product1] ON [dbo].[reviews]
(
	[site_type] ASC,
	[deleted_flag] ASC,
	[recommend] ASC,
	[updated_at] ASC
)
INCLUDE([product_id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_other_good_product2')
CREATE NONCLUSTERED INDEX [index_reviews_for_other_good_product2] ON [dbo].[reviews]
(
	[product_id] ASC,
	[site_type] ASC,
	[deleted_flag] ASC,
	[recommend] ASC,
	[updated_at] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_point')
CREATE NONCLUSTERED INDEX [index_reviews_for_point] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[display_date] ASC,
	[product_id] ASC
)
INCLUDE([id],[recommend]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_product_id')
CREATE NONCLUSTERED INDEX [index_reviews_for_product_id] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[product_id] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_real_time_ranking')
CREATE NONCLUSTERED INDEX [index_reviews_for_real_time_ranking] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[display_date] ASC
)
INCLUDE([id],[product_id],[recommend],[description_existence],[sample_flag],[repeat_flag],[then_skin_type_id],[then_hair_type_id],[then_hair_volume_id],[then_age],[then_age_category],[then_generation],[purchase_channel_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_real_time_ranking_by_products')
CREATE NONCLUSTERED INDEX [index_reviews_for_real_time_ranking_by_products] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[product_id] ASC,
	[display_date] ASC
)
INCLUDE([id],[recommend],[description_existence],[sample_flag],[repeat_flag],[then_skin_type_id],[then_hair_type_id],[then_hair_volume_id],[then_age],[then_age_category],[then_generation],[purchase_channel_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_recommend_avg')
CREATE NONCLUSTERED INDEX [index_reviews_for_recommend_avg] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[display_date] ASC
)
INCLUDE([product_id],[recommend]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_recommend_search_candidate')
CREATE NONCLUSTERED INDEX [index_reviews_for_recommend_search_candidate] ON [dbo].[reviews]
(
	[at_member_id] ASC,
	[site_type] ASC,
	[deleted_flag] ASC,
	[recommend] ASC
)
INCLUDE([product_id],[then_age]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_recommend_search_reviews')
CREATE NONCLUSTERED INDEX [index_reviews_for_recommend_search_reviews] ON [dbo].[reviews]
(
	[product_id] ASC,
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[display_date] ASC,
	[at_member_id] ASC,
	[recommend] ASC,
	[then_age] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_trends_generation')
CREATE NONCLUSTERED INDEX [index_reviews_for_trends_generation] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[recommend] ASC,
	[product_id] ASC
)
INCLUDE([then_generation],[then_skin_type_id],[then_hair_type_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_trends_generation_by_product')
CREATE NONCLUSTERED INDEX [index_reviews_for_trends_generation_by_product] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[product_id] ASC,
	[recommend] ASC,
	[then_generation] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_trends_hair_type_by_product')
CREATE NONCLUSTERED INDEX [index_reviews_for_trends_hair_type_by_product] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[product_id] ASC,
	[recommend] ASC,
	[then_hair_type_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_trends_skin_type_by_product')
CREATE NONCLUSTERED INDEX [index_reviews_for_trends_skin_type_by_product] ON [dbo].[reviews]
(
	[deleted_flag] ASC,
	[site_type] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[product_id] ASC,
	[recommend] ASC,
	[then_skin_type_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_cosmetic_preferences]') AND name = N'index_reviews_cosmetic_preferences')
CREATE NONCLUSTERED INDEX [index_reviews_cosmetic_preferences] ON [dbo].[reviews_cosmetic_preferences]
(
	[deleted_flag] ASC,
	[cosmetic_preference_id] ASC,
	[review_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_effects]') AND name = N'IDX_reviews_effects001')
CREATE NONCLUSTERED INDEX [IDX_reviews_effects001] ON [dbo].[reviews_effects]
(
	[effect_id] ASC
)
INCLUDE([review_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_effects]') AND name = N'index_for_view_products_effects')
CREATE NONCLUSTERED INDEX [index_for_view_products_effects] ON [dbo].[reviews_effects]
(
	[review_id] ASC,
	[id] ASC,
	[effect_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_effects]') AND name = N'index_reviews_effects')
CREATE NONCLUSTERED INDEX [index_reviews_effects] ON [dbo].[reviews_effects]
(
	[deleted_flag] ASC,
	[effect_id] ASC,
	[review_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_skin_condition]') AND name = N'UQ_reviews_skin_condition_01')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_reviews_skin_condition_01] ON [dbo].[reviews_skin_condition]
(
	[review_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_tags]') AND name = N'index_reviews_tags')
CREATE NONCLUSTERED INDEX [index_reviews_tags] ON [dbo].[reviews_tags]
(
	[deleted_flag] ASC,
	[tag_id] ASC,
	[review_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_tags]') AND name = N'index_reviews_tags_by_review')
CREATE NONCLUSTERED INDEX [index_reviews_tags_by_review] ON [dbo].[reviews_tags]
(
	[deleted_flag] ASC,
	[review_id] ASC,
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_uploads]') AND name = N'IDX_reviews_uploads_001')
CREATE NONCLUSTERED INDEX [IDX_reviews_uploads_001] ON [dbo].[reviews_uploads]
(
	[upload_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([review_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_uploads]') AND name = N'_dta_index_reviews_uploads_6_788197858__K13_K2_K3')
CREATE NONCLUSTERED INDEX [_dta_index_reviews_uploads_6_788197858__K13_K2_K3] ON [dbo].[reviews_uploads]
(
	[deleted_flag] ASC,
	[review_id] ASC,
	[upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_uploads]') AND name = N'_dta_index_reviews_uploads_6_788197858__K2_K3D_K13')
CREATE NONCLUSTERED INDEX [_dta_index_reviews_uploads_6_788197858__K2_K3D_K13] ON [dbo].[reviews_uploads]
(
	[review_id] ASC,
	[upload_id] DESC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_uploads]') AND name = N'by_review_id')
CREATE NONCLUSTERED INDEX [by_review_id] ON [dbo].[reviews_uploads]
(
	[review_id] ASC,
	[upload_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_uploads]') AND name = N'by_upload_id')
CREATE NONCLUSTERED INDEX [by_upload_id] ON [dbo].[reviews_uploads]
(
	[upload_id] ASC,
	[review_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_variations]') AND name = N'UQ_reviews_variations_01')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_reviews_variations_01] ON [dbo].[reviews_variations]
(
	[review_id] ASC,
	[sku_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_variations]') AND name = N'UQ_reviews_variations_02')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_reviews_variations_02] ON [dbo].[reviews_variations]
(
	[sku_id] ASC,
	[review_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_videos]') AND name = N'UQ_IDX_reviews_videos_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_IDX_reviews_videos_001] ON [dbo].[reviews_videos]
(
	[review_id] ASC,
	[video_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[room_enquete_answers]') AND name = N'for_answers_by_option')
CREATE NONCLUSTERED INDEX [for_answers_by_option] ON [dbo].[room_enquete_answers]
(
	[room_enquete_option_id] ASC,
	[deleted_flag] ASC,
	[room_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[room_enquete_answers]') AND name = N'for_answers_by_room')
CREATE NONCLUSTERED INDEX [for_answers_by_room] ON [dbo].[room_enquete_answers]
(
	[room_id] ASC,
	[room_enquete_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([room_enquete_option_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[room_enquete_answers]') AND name = N'index_enquete_at_member_id')
CREATE NONCLUSTERED INDEX [index_enquete_at_member_id] ON [dbo].[room_enquete_answers]
(
	[room_id] ASC,
	[room_enquete_id] ASC,
	[at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[room_news]') AND name = N'index_at_member_id')
CREATE NONCLUSTERED INDEX [index_at_member_id] ON [dbo].[room_news]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[room_news_theme_id],[display_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[room_news]') AND name = N'index_room_news_theme_id')
CREATE NONCLUSTERED INDEX [index_room_news_theme_id] ON [dbo].[room_news]
(
	[room_news_theme_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[display_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[room_news_favorite_counts]') AND name = N'by_room_news_id')
CREATE NONCLUSTERED INDEX [by_room_news_id] ON [dbo].[room_news_favorite_counts]
(
	[room_news_id] ASC
)
INCLUDE([point]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[search_conditions]') AND name = N'IDX_search_conditions_001')
CREATE NONCLUSTERED INDEX [IDX_search_conditions_001] ON [dbo].[search_conditions]
(
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[search_conditions_save_counts]') AND name = N'IDX_search_conditions_save_counts_001')
CREATE NONCLUSTERED INDEX [IDX_search_conditions_save_counts_001] ON [dbo].[search_conditions_save_counts]
(
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[search_related_pages]') AND name = N'IDX_search_related_pages_001')
CREATE NONCLUSTERED INDEX [IDX_search_related_pages_001] ON [dbo].[search_related_pages]
(
	[device] ASC,
	[uri] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[search_related_pages_effects]') AND name = N'IDX_search_related_pages_effects_001')
CREATE NONCLUSTERED INDEX [IDX_search_related_pages_effects_001] ON [dbo].[search_related_pages_effects]
(
	[effect_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[search_related_pages_freewords]') AND name = N'IDX_search_related_pages_freewords_001')
CREATE NONCLUSTERED INDEX [IDX_search_related_pages_freewords_001] ON [dbo].[search_related_pages_freewords]
(
	[freeword] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[search_related_pages_item_categories]') AND name = N'IDX_search_related_pages_item_categories_001')
CREATE NONCLUSTERED INDEX [IDX_search_related_pages_item_categories_001] ON [dbo].[search_related_pages_item_categories]
(
	[item_category_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[seo_keyword_files]') AND name = N'uni_seo_keyword_files')
CREATE UNIQUE NONCLUSTERED INDEX [uni_seo_keyword_files] ON [dbo].[seo_keyword_files]
(
	[keyword] ASC,
	[ad_group] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[seo_keywords]') AND name = N'seo_keywords_IX1')
CREATE UNIQUE NONCLUSTERED INDEX [seo_keywords_IX1] ON [dbo].[seo_keywords]
(
	[keyword] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[shop_profiles]') AND name = N'IDX_shop_profiles_001')
CREATE NONCLUSTERED INDEX [IDX_shop_profiles_001] ON [dbo].[shop_profiles]
(
	[brand_id] ASC,
	[group_id] ASC,
	[client_stop_flag] ASC,
	[istyle_stop_flag] ASC,
	[global_latitude] ASC,
	[global_longitude] ASC
)
INCLUDE([id],[shop_name],[regular_holiday],[business_hours],[channel],[upload_id],[start_at],[end_at],[updated_at]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[specifics]') AND name = N'index_by_id')
CREATE NONCLUSTERED INDEX [index_by_id] ON [dbo].[specifics]
(
	[deleted_flag] ASC,
	[id] ASC
)
INCLUDE([name]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[stamp_card_histories]') AND name = N'_dta_index_stamp_card_histories_6_1363796216__K2_K3_K17_1_4_5_6_7')
CREATE NONCLUSTERED INDEX [_dta_index_stamp_card_histories_6_1363796216__K2_K3_K17_1_4_5_6_7] ON [dbo].[stamp_card_histories]
(
	[stamp_card_id] ASC,
	[at_member_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[bingo_count],[coin_count],[invest_flag],[invest_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[stamp_histories]') AND name = N'_dta_index_stamp_histories_6_1667797299__K4_K2_K14_K3')
CREATE NONCLUSTERED INDEX [_dta_index_stamp_histories_6_1667797299__K4_K2_K14_K3] ON [dbo].[stamp_histories]
(
	[at_member_id] ASC,
	[stamp_card_id] ASC,
	[deleted_flag] ASC,
	[stamp_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tag_to_bt_categories]') AND name = N'IDX_tag_to_bt_categories_001')
CREATE NONCLUSTERED INDEX [IDX_tag_to_bt_categories_001] ON [dbo].[tag_to_bt_categories]
(
	[tag_id] ASC,
	[tag_type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags]') AND name = N'index_tags_PK')
CREATE NONCLUSTERED INDEX [index_tags_PK] ON [dbo].[tags]
(
	[deleted_flag] ASC,
	[id] ASC
)
INCLUDE([name]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_access_daily_sum]') AND name = N'IDX_ranking_hot_tags_detail_tags_access_daily_sum2')
CREATE NONCLUSTERED INDEX [IDX_ranking_hot_tags_detail_tags_access_daily_sum2] ON [dbo].[tags_access_daily_sum]
(
	[deleted_flag] ASC,
	[target_type] ASC
)
INCLUDE([sum_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_access_daily_sum]') AND name = N'tags_access_daily_sum_index')
CREATE NONCLUSTERED INDEX [tags_access_daily_sum_index] ON [dbo].[tags_access_daily_sum]
(
	[sum_date] ASC,
	[count] ASC,
	[target_type] ASC,
	[target_id] ASC,
	[name] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_external_articles]') AND name = N'UNIQUE_tags_external_articles_IDX2')
CREATE UNIQUE NONCLUSTERED INDEX [UNIQUE_tags_external_articles_IDX2] ON [dbo].[tags_external_articles]
(
	[ext_article_id] ASC,
	[import_no] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_external_articles]') AND name = N'tags_external_articles_IDX1')
CREATE NONCLUSTERED INDEX [tags_external_articles_IDX1] ON [dbo].[tags_external_articles]
(
	[ext_article_type] ASC,
	[ext_article_id] ASC,
	[import_no] ASC,
	[start_at] ASC,
	[end_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_external_articles]') AND name = N'tags_external_articles_IDX3')
CREATE NONCLUSTERED INDEX [tags_external_articles_IDX3] ON [dbo].[tags_external_articles]
(
	[ext_article_id] ASC,
	[import_no] ASC,
	[deleted_flag] ASC
)
INCLUDE([description],[image_url],[article_url],[start_at],[end_at],[additional_item_1]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_external_articles2]') AND name = N'UNIQUE_tags_external_articles2_IDX2')
CREATE UNIQUE NONCLUSTERED INDEX [UNIQUE_tags_external_articles2_IDX2] ON [dbo].[tags_external_articles2]
(
	[ext_article_id] ASC,
	[import_no] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_external_articles2]') AND name = N'tags_external_articles2_IDX1')
CREATE NONCLUSTERED INDEX [tags_external_articles2_IDX1] ON [dbo].[tags_external_articles2]
(
	[ext_article_type] ASC,
	[ext_article_id] ASC,
	[import_no] ASC,
	[start_at] ASC,
	[end_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_external_articles_imports]') AND name = N'tags_external_articles_imports_IDX1')
CREATE NONCLUSTERED INDEX [tags_external_articles_imports_IDX1] ON [dbo].[tags_external_articles_imports]
(
	[ext_article_type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_external_articles_tags]') AND name = N'tags_external_articles_tags_IDX1')
CREATE NONCLUSTERED INDEX [tags_external_articles_tags_IDX1] ON [dbo].[tags_external_articles_tags]
(
	[ext_article_type] ASC,
	[external_tags_id] ASC,
	[ext_article_id] ASC,
	[import_no] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_external_articles_tags]') AND name = N'tags_external_articles_tags_IDX2')
CREATE NONCLUSTERED INDEX [tags_external_articles_tags_IDX2] ON [dbo].[tags_external_articles_tags]
(
	[ext_article_type] ASC,
	[import_no] ASC,
	[deleted_flag] ASC
)
INCLUDE([external_tags_id],[external_tags_name]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_external_articles_tags2]') AND name = N'tags_external_articles_tags2_IDX1')
CREATE NONCLUSTERED INDEX [tags_external_articles_tags2_IDX1] ON [dbo].[tags_external_articles_tags2]
(
	[ext_article_type] ASC,
	[external_tags_id] ASC,
	[ext_article_id] ASC,
	[import_no] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_external_articles_tags2]') AND name = N'tags_external_articles_tags2_IDX2')
CREATE NONCLUSTERED INDEX [tags_external_articles_tags2_IDX2] ON [dbo].[tags_external_articles_tags2]
(
	[ext_article_type] ASC,
	[import_no] ASC,
	[deleted_flag] ASC
)
INCLUDE([external_tags_id],[external_tags_name]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_identical_item_parents]') AND name = N'tags_identical_item_parents_IDX')
CREATE NONCLUSTERED INDEX [tags_identical_item_parents_IDX] ON [dbo].[tags_identical_item_parents]
(
	[item_category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_ingredient_blogs1]') AND name = N'tags_ingredient_blogs1_index')
CREATE NONCLUSTERED INDEX [tags_ingredient_blogs1_index] ON [dbo].[tags_ingredient_blogs1]
(
	[ingredient_id] ASC,
	[tag_id] ASC
)
INCLUDE([article_id],[relation_id],[relation_type],[title],[img_path],[file_name],[bb_profile_id],[writer_id],[first_display_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 100) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_introduction_oterat_20181128]') AND name = N'idx_tags_introduction')
CREATE NONCLUSTERED INDEX [idx_tags_introduction] ON [dbo].[tags_introduction_oterat_20181128]
(
	[target_id] ASC,
	[target_type] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_item_blogs1]') AND name = N'tags_item_blogs_index11')
CREATE NONCLUSTERED INDEX [tags_item_blogs_index11] ON [dbo].[tags_item_blogs1]
(
	[first_display_at] ASC
)
INCLUDE([item_category_id],[bt_category_id],[tag_id],[article_id],[relation_id],[relation_type],[title],[img_path],[file_name],[bb_profile_id],[writer_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 100) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_item_blogs1]') AND name = N'tags_item_blogs_index12')
CREATE NONCLUSTERED INDEX [tags_item_blogs_index12] ON [dbo].[tags_item_blogs1]
(
	[tag_id] ASC
)
INCLUDE([article_id],[relation_id],[relation_type],[title],[img_path],[file_name],[bb_profile_id],[writer_id],[first_display_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 100) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_item_blogs2]') AND name = N'tags_item_blogs_index21')
CREATE NONCLUSTERED INDEX [tags_item_blogs_index21] ON [dbo].[tags_item_blogs2]
(
	[first_display_at] ASC
)
INCLUDE([item_category_id],[bt_category_id],[tag_id],[article_id],[relation_id],[relation_type],[title],[img_path],[file_name],[bb_profile_id],[writer_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 100) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_item_blogs2]') AND name = N'tags_item_blogs_index22')
CREATE NONCLUSTERED INDEX [tags_item_blogs_index22] ON [dbo].[tags_item_blogs2]
(
	[tag_id] ASC
)
INCLUDE([article_id],[relation_id],[relation_type],[title],[img_path],[file_name],[bb_profile_id],[writer_id],[first_display_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 100) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_posts_daily_sum]') AND name = N'IDX_tags_posts_daily_sum2')
CREATE NONCLUSTERED INDEX [IDX_tags_posts_daily_sum2] ON [dbo].[tags_posts_daily_sum]
(
	[deleted_flag] ASC
)
INCLUDE([sum_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_posts_daily_sum]') AND name = N'tags_posts_daily_sum_index')
CREATE NONCLUSTERED INDEX [tags_posts_daily_sum_index] ON [dbo].[tags_posts_daily_sum]
(
	[sum_date] ASC,
	[count] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_sum_day_hist]') AND name = N'tags_sum_day_hist_index')
CREATE NONCLUSTERED INDEX [tags_sum_day_hist_index] ON [dbo].[tags_sum_day_hist]
(
	[date] ASC,
	[sum_type] ASC,
	[date_index] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_to_external_tags]') AND name = N'tags_to_external_tags_IDX1')
CREATE NONCLUSTERED INDEX [tags_to_external_tags_IDX1] ON [dbo].[tags_to_external_tags]
(
	[tags_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_to_external_tags2]') AND name = N'tags_to_external_tags2_IDX1')
CREATE NONCLUSTERED INDEX [tags_to_external_tags2_IDX1] ON [dbo].[tags_to_external_tags2]
(
	[tags_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_unpop]') AND name = N'tags_unpop_IDX')
CREATE NONCLUSTERED INDEX [tags_unpop_IDX] ON [dbo].[tags_unpop]
(
	[tags_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[uploads]') AND name = N'_dta_index_uploads_6_1845581613__K18_K1_K9_2_3')
CREATE NONCLUSTERED INDEX [_dta_index_uploads_6_1845581613__K18_K1_K9_2_3] ON [dbo].[uploads]
(
	[deleted_flag] ASC,
	[id] ASC,
	[created_at] ASC
)
INCLUDE([path],[name]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[uploads]') AND name = N'by_check_status')
CREATE NONCLUSTERED INDEX [by_check_status] ON [dbo].[uploads]
(
	[check_status] ASC,
	[deleted_flag] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[uploads]') AND name = N'idx_uploads_001')
CREATE NONCLUSTERED INDEX [idx_uploads_001] ON [dbo].[uploads]
(
	[created_at] ASC,
	[id] ASC
)
INCLUDE([path],[name],[check_status],[deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[uploads_remarks]') AND name = N'idx_uploads_remarks_001')
CREATE NONCLUSTERED INDEX [idx_uploads_remarks_001] ON [dbo].[uploads_remarks]
(
	[upload_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([ng_reason],[note]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[violation_reports]') AND name = N'by_entity_by_at_member')
CREATE NONCLUSTERED INDEX [by_entity_by_at_member] ON [dbo].[violation_reports]
(
	[target_entity_type] ASC,
	[target_entity_id] ASC,
	[at_member_id] ASC
)
INCLUDE([id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[violation_reports_gizmo]') AND name = N'index_at_member_id')
CREATE NONCLUSTERED INDEX [index_at_member_id] ON [dbo].[violation_reports_gizmo]
(
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[violation_reports_gizmo]') AND name = N'index_gizmo_id')
CREATE NONCLUSTERED INDEX [index_gizmo_id] ON [dbo].[violation_reports_gizmo]
(
	[gizmo_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_brands_summaries]') AND name = N'IDX_view_at_members_brands_summaries_001')
CREATE NONCLUSTERED INDEX [IDX_view_at_members_brands_summaries_001] ON [dbo].[view_at_members_brands_summaries]
(
	[count] ASC
)
INCLUDE([brand_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_boards_for_search]') AND name = N'by_age_category')
CREATE NONCLUSTERED INDEX [by_age_category] ON [dbo].[view_boards_for_search]
(
	[age_category] ASC,
	[date] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_boards_for_search]') AND name = N'by_generation')
CREATE NONCLUSTERED INDEX [by_generation] ON [dbo].[view_boards_for_search]
(
	[generation] ASC,
	[date] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_maker_color_code_vote_histories_summaries]') AND name = N'IDX_view_maker_color_code_vote_histories_summaries_001')
CREATE NONCLUSTERED INDEX [IDX_view_maker_color_code_vote_histories_summaries_001] ON [dbo].[view_maker_color_code_vote_histories_summaries]
(
	[cnt] ASC
)
INCLUDE([product_grade_sku_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_products_effects]') AND name = N'index_by_effect')
CREATE NONCLUSTERED INDEX [index_by_effect] ON [dbo].[view_products_effects]
(
	[effect_id] ASC,
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_reviews_item_categories]') AND name = N'by_item_category_id')
CREATE NONCLUSTERED INDEX [by_item_category_id] ON [dbo].[view_reviews_item_categories]
(
	[item_category_id] ASC,
	[display_date] ASC,
	[review_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_reviews_item_categories]') AND name = N'by_item_category_id_review_id')
CREATE NONCLUSTERED INDEX [by_item_category_id_review_id] ON [dbo].[view_reviews_item_categories]
(
	[item_category_id] ASC,
	[review_id] ASC,
	[display_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'for_community_mail')
CREATE NONCLUSTERED INDEX [for_community_mail] ON [dbo].[at_members]
(
	[receive_community_mail] ASC,
	[istyle_id] ASC,
	[id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'IDX_at_members_002')
CREATE NONCLUSTERED INDEX [IDX_at_members_002] ON [dbo].[at_members]
(
	[created_at] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'index_at_members_birthday')
CREATE NONCLUSTERED INDEX [index_at_members_birthday] ON [dbo].[at_members]
(
	[birthday] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_at_members]') AND name = N'IDX_at_members_at_members_002')
CREATE NONCLUSTERED INDEX [IDX_at_members_at_members_002] ON [dbo].[at_members_at_members]
(
	[favorite_at_member_id] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_at_members]') AND name = N'idx_at_members_at_members_01')
CREATE NONCLUSTERED INDEX [idx_at_members_at_members_01] ON [dbo].[at_members_at_members]
(
	[deleted_flag] ASC
)
INCLUDE([favorite_at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_at_members]') AND name = N'index_for_admin_favorite_member_aggregate')
CREATE NONCLUSTERED INDEX [index_for_admin_favorite_member_aggregate] ON [dbo].[at_members_at_members]
(
	[deleted_flag] ASC,
	[created_at] ASC,
	[created_type] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_boards]') AND name = N'index_for_admin_favorite_board_aggregate')
CREATE NONCLUSTERED INDEX [index_for_admin_favorite_board_aggregate] ON [dbo].[at_members_boards]
(
	[deleted_flag] ASC,
	[created_at] ASC,
	[created_type] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_brands]') AND name = N'index_for_admin_favorite_brand_aggregate')
CREATE NONCLUSTERED INDEX [index_for_admin_favorite_brand_aggregate] ON [dbo].[at_members_brands]
(
	[deleted_flag] ASC,
	[created_at] ASC,
	[created_type] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_cosmetic_preferences]') AND name = N'index_for_abs')
CREATE NONCLUSTERED INDEX [index_for_abs] ON [dbo].[at_members_cosmetic_preferences]
(
	[deleted_flag] ASC,
	[at_member_id] ASC
)
INCLUDE([cosmetic_preference_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_have_products]') AND name = N'index_by_product_id_deleted_flag')
CREATE NONCLUSTERED INDEX [index_by_product_id_deleted_flag] ON [dbo].[at_members_have_products]
(
	[product_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_products]') AND name = N'index_by_product_id_deleted_flag')
CREATE NONCLUSTERED INDEX [index_by_product_id_deleted_flag] ON [dbo].[at_members_products]
(
	[product_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([at_member_id],[istyle_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_products]') AND name = N'index_for_admin_favorite_product_aggregate')
CREATE NONCLUSTERED INDEX [index_for_admin_favorite_product_aggregate] ON [dbo].[at_members_products]
(
	[deleted_flag] ASC,
	[created_at] ASC,
	[created_type] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_reviews]') AND name = N'index_for_admin_favorite_review_aggregate')
CREATE NONCLUSTERED INDEX [index_for_admin_favorite_review_aggregate] ON [dbo].[at_members_reviews]
(
	[deleted_flag] ASC,
	[created_at] ASC,
	[created_type] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_uploads]') AND name = N'IDX_at_members_uploads_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_uploads_001] ON [dbo].[at_members_uploads]
(
	[upload_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([at_member_id],[created_at],[updated_at],[deleted_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[board_replies]') AND name = N'by_created_at')
CREATE NONCLUSTERED INDEX [by_created_at] ON [dbo].[board_replies]
(
	[created_at] ASC
)
INCLUDE([board_id],[at_member_id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[board_reply_favorites_histories]') AND name = N'index_for_admin_board_reply_thanks_aggregate')
CREATE NONCLUSTERED INDEX [index_for_admin_board_reply_thanks_aggregate] ON [dbo].[board_reply_favorites_histories]
(
	[channel_to_vote] ASC,
	[voted_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[favorite_user_counts]') AND name = N'IDX_favorite_user_counts_001')
CREATE NONCLUSTERED INDEX [IDX_favorite_user_counts_003] ON [dbo].[favorite_user_counts]
(
	[brand_id] ASC,
	[calculate_date] ASC,
	[deleted_flag] ASC
)
INCLUDE([count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[help_analysis]') AND name = N'index_help_analysis_002')
CREATE NONCLUSTERED INDEX [index_help_analysis_002] ON [dbo].[help_analysis]
(
	[visitor_id] ASC,
	[help_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[horoscopes]') AND name = N'index_horoscopes_date')
CREATE NONCLUSTERED INDEX [index_horoscopes_date] ON [dbo].[horoscopes]
(
	[date] ASC,
	[deleted_flag] ASC,
	[ranking] ASC
)
INCLUDE([constellation_id],[blood_type_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[jan_codes]') AND name = N'IDX_jan_code_002')
CREATE NONCLUSTERED INDEX [IDX_jan_code_002] ON [dbo].[jan_codes]
(
	[product_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[keywords_reviews_detail_replica]') AND name = N'by_display_order')
CREATE NONCLUSTERED INDEX [by_display_order] ON [dbo].[keywords_reviews_detail_replica]
(
	[entity_type] ASC,
	[entity_id] ASC,
	[sort_type] ASC,
	[display_order] ASC
)
INCLUDE([review_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[keywords_reviews_detail_replica]') AND name = N'by_photo_display_order')
CREATE NONCLUSTERED INDEX [by_photo_display_order] ON [dbo].[keywords_reviews_detail_replica]
(
	[entity_type] ASC,
	[entity_id] ASC,
	[sort_type] ASC,
	[photo_display_order] ASC
)
INCLUDE([review_id],[photo_count]) 
WHERE ([photo_display_order] IS NOT NULL)
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[mail_ok_user_counts]') AND name = N'IDX_mail_ok_user_counts_001')
CREATE NONCLUSTERED INDEX [IDX_mail_ok_user_counts_001] ON [dbo].[mail_ok_user_counts]
(
	[brand_id] ASC,
	[calculate_date] ASC,
	[deleted_flag] ASC
)
INCLUDE([count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[maker_color_code_vote_histories]') AND name = N'IDX_maker_color_code_vote_histories_001')
CREATE NONCLUSTERED INDEX [IDX_maker_color_code_vote_histories_001] ON [dbo].[maker_color_code_vote_histories]
(
	[product_grade_sku_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[moderator_check]') AND name = N'index_for_admin_review_revision')
CREATE NONCLUSTERED INDEX [index_for_admin_review_revision] ON [dbo].[moderator_check]
(
	[chk_comment_id] ASC
)
INCLUDE([update_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pouches_products]') AND name = N'pouches_products_idx001')
CREATE NONCLUSTERED INDEX [pouches_products_idx001] ON [dbo].[pouches_products]
(
	[pouch_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_common_subscribes]') AND name = N'IDX_present_common_subscribes_002')
CREATE NONCLUSTERED INDEX [IDX_present_common_subscribes_002] ON [dbo].[present_common_subscribes]
(
	[present_common_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'index_present_subscribes_created_type')
CREATE NONCLUSTERED INDEX [index_present_subscribes_created_type] ON [dbo].[present_subscribes]
(
	[present_id] ASC
)
INCLUDE([created_type]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'index_resent_subscribes_at_member_id_lucky_code')
CREATE NONCLUSTERED INDEX [index_resent_subscribes_at_member_id_lucky_code] ON [dbo].[present_subscribes]
(
	[at_member_id] ASC,
	[lucky_code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[presents_at_members_counts]') AND name = N'ix_presents_at_members_counts_at_member_id')
CREATE NONCLUSTERED INDEX [ix_presents_at_members_counts_at_member_id] ON [dbo].[presents_at_members_counts]
(
	[at_member_id] ASC
)
INCLUDE([elections_count],[reviews_count],[applicants_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades]') AND name = N'for_abs')
CREATE NONCLUSTERED INDEX [for_abs] ON [dbo].[product_grades]
(
	[deleted_flag] ASC,
	[product_id] ASC,
	[id] ASC,
	[closed_at] ASC
)
INCLUDE([content],[type]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grades_uploads]') AND name = N'for_abs')
CREATE NONCLUSTERED INDEX [for_abs] ON [dbo].[product_grades_uploads]
(
	[deleted_flag] ASC,
	[upload_id] ASC,
	[id] ASC,
	[display_order] ASC,
	[product_grade_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_all_products_detail]') AND name = N'IDX_pv_all_products_detail_001')
CREATE NONCLUSTERED INDEX [IDX_pv_all_products_detail_001] ON [dbo].[pv_all_products_detail]
(
	[pv_all_product_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([product_id],[pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_products]') AND name = N'IDX_pv_products_001')
CREATE NONCLUSTERED INDEX [IDX_pv_products_001] ON [dbo].[pv_products]
(
	[brand_id] ASC,
	[calculate_date] ASC,
	[deleted_flag] ASC
)
INCLUDE([product_id],[pv],[visitor]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_keyword]') AND name = N'index_by_date_key_id_first_key_display_order')
CREATE NONCLUSTERED INDEX [index_by_date_key_id_first_key_display_order] ON [dbo].[ranking_keyword]
(
	[date] ASC,
	[key_id] ASC,
	[first_key] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_reviewer_detail]') AND name = N'IDX_ranking_reviewer_detail_002')
CREATE NONCLUSTERED INDEX [IDX_ranking_reviewer_detail_002] ON [dbo].[ranking_reviewer_detail]
(
	[at_member_id] ASC
)
INCLUDE([ranking_reviewer_id],[point],[rank],[rank_diff],[display_order]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_tags_detail]') AND name = N'IX_ranking_tags_detail_002')
CREATE NONCLUSTERED INDEX [IX_ranking_tags_detail_002] ON [dbo].[ranking_tags_detail]
(
	[display_order] ASC
)
INCLUDE([date],[tag_id],[use_count],[use_count_diff],[product_id],[rank],[rank_diff]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_contrived]') AND name = N'IDX_review_contrived_001')
CREATE NONCLUSTERED INDEX [IDX_review_contrived_001] ON [dbo].[review_contrived]
(
	[deleted_flag] ASC,
	[entrance_type] ASC
)
INCLUDE([review_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_contrived]') AND name = N'IDX_review_contrived_002')
CREATE NONCLUSTERED INDEX [IDX_review_contrived_002] ON [dbo].[review_contrived]
(
	[review_id] ASC,
	[deleted_flag] ASC,
	[entrance_type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_favorites_histories]') AND name = N'idx_review_favorites_histories_01')
CREATE NONCLUSTERED INDEX [idx_review_favorites_histories_01] ON [dbo].[review_favorites_histories]
(
	[review_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_tracking_infos]') AND name = N'IDX_review_tracking_infos_003')
CREATE NONCLUSTERED INDEX [IDX_review_tracking_infos_003] ON [dbo].[review_tracking_infos]
(
	[visitor_id] ASC,
	[created_at] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_tracking_infos]') AND name = N'IDX_review_tracking_infos_004')
CREATE NONCLUSTERED INDEX [IDX_review_tracking_infos_004] ON [dbo].[review_tracking_infos]
(
	[at_member_id] ASC,
	[created_at] ASC
)
INCLUDE([visitor_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'IDX_reviews_002')
CREATE NONCLUSTERED INDEX [IDX_reviews_002] ON [dbo].[reviews]
(
	[draft_flag] ASC,
	[description_existence] ASC,
	[deleted_flag] ASC
)
INCLUDE([at_member_id],[display_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'IDX_reviews_003')
CREATE NONCLUSTERED INDEX [IDX_reviews_003] ON [dbo].[reviews]
(
	[product_id] ASC,
	[description_existence] ASC,
	[deleted_flag] ASC,
	[display_date] ASC
)
INCLUDE([id],[at_member_id],[sample_flag],[monitor_status]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'idx_reviews_01')
CREATE NONCLUSTERED INDEX [IDX_reviews_005] ON [dbo].[reviews]
(
	[display_date] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[deleted_flag] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'idx_reviews_02')
CREATE NONCLUSTERED INDEX [IDX_reviews_007] ON [dbo].[reviews]
(
	[at_member_id] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[deleted_flag] ASC,
	[display_date] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'idx_reviews_03')
CREATE NONCLUSTERED INDEX [idx_reviews_03] ON [dbo].[reviews]
(
	[description_existence] ASC,
	[deleted_flag] ASC,
	[display_date] ASC
)
INCLUDE([product_id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'idx_reviews_updated_at')
CREATE NONCLUSTERED INDEX [idx_reviews_updated_at] ON [dbo].[reviews]
(
	[updated_at] ASC,
	[recommend] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[site_type] ASC,
	[check_status] ASC,
	[deleted_flag] ASC
)
INCLUDE([product_id],[at_member_id],[sample_flag],[display_date],[member_modified_at],[monitor_status]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[uploads]') AND name = N'by_id')
CREATE NONCLUSTERED INDEX [by_id] ON [dbo].[uploads]
(
	[id] ASC
)
INCLUDE([path],[name],[title]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_brands_summaries]') AND name = N'IDX_view_at_members_brands_summaries_002')
CREATE NONCLUSTERED INDEX [IDX_view_at_members_brands_summaries_002] ON [dbo].[view_at_members_brands_summaries]
(
	[brand_id] ASC,
	[count] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_present_commons_at_members_counts]') AND name = N'PK_view_present_commons_at_members_counts')
CREATE UNIQUE CLUSTERED INDEX [PK_view_present_commons_at_members_counts] ON [dbo].[view_present_commons_at_members_counts]
(
	[at_member_id] ASC,
	[type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_present_commons_subscribes_counts]') AND name = N'PK_view_present_commons_subscribes_counts')
CREATE UNIQUE CLUSTERED INDEX [PK_view_present_commons_subscribes_counts] ON [dbo].[view_present_commons_subscribes_counts]
(
	[present_common_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_tags_contents_from_external_articles]') AND name = N'IDX_view_tags_contents_from_external_articles_001')
CREATE NONCLUSTERED INDEX [IDX_view_tags_contents_from_external_articles_001] ON [dbo].[view_tags_contents_from_external_articles]
(
	[ext_article_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_tags_contents_from_external_articles]') AND name = N'PK_view_tags_contents_from_external_articles_001')
CREATE UNIQUE CLUSTERED INDEX [PK_view_tags_contents_from_external_articles_001] ON [dbo].[view_tags_contents_from_external_articles]
(
	[start_at] DESC,
	[end_at] ASC,
	[ext_article_id] ASC,
	[contentType] ASC,
	[tags_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_member_celebrities]') AND name = N'IDX_at_member_celebrities_001')
CREATE NONCLUSTERED INDEX [IDX_at_member_celebrities_001] ON [dbo].[at_member_celebrities]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_concerns]') AND name = N'IDX_at_members_concerns_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_concerns_001] ON [dbo].[at_members_concerns]
(
	[deleted_flag] ASC
)
INCLUDE([at_member_id],[concern_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_reviews]') AND name = N'IX_at_members_reviews_01')
CREATE NONCLUSTERED INDEX [IX_at_members_reviews_01] ON [dbo].[at_members_reviews]
(
	[review_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[best_awards]') AND name = N'best_awards_ix01')
CREATE NONCLUSTERED INDEX [best_awards_ix01] ON [dbo].[best_awards]
(
	[product_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[concerns]') AND name = N'IDX_concerns_001')
CREATE NONCLUSTERED INDEX [IDX_concerns_001] ON [dbo].[concerns]
(
	[target_id] ASC,
	[concern_target_type_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus_uploads]') AND name = N'UQ_IDX_product_grade_skus_uploads_002')
CREATE NONCLUSTERED INDEX [UQ_IDX_product_grade_skus_uploads_002] ON [dbo].[product_grade_skus_uploads]
(
	[product_grade_sku_id] ASC,
	[deleted_flag] ASC,
	[display_type] ASC,
	[display_order] ASC
)
INCLUDE([upload_id],[created_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_useful_reviews]') AND name = N'IDX_review_useful_reviews_review_id_deleted_flag')
CREATE NONCLUSTERED INDEX [IDX_review_useful_reviews_review_id_deleted_flag] ON [dbo].[review_useful_reviews]
(
	[review_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_local_reviews]') AND name = N'reviews_local_reviews_ix01')
CREATE NONCLUSTERED INDEX [reviews_local_reviews_ix01] ON [dbo].[reviews_local_reviews]
(
	[local_review_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([review_id],[site_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_local_reviews]') AND name = N'reviews_local_reviews_ix02')
CREATE NONCLUSTERED INDEX [reviews_local_reviews_ix02] ON [dbo].[reviews_local_reviews]
(
	[review_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([local_review_id],[site_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_variations]') AND name = N'IX_reviews_variations_01')
CREATE NONCLUSTERED INDEX [IX_reviews_variations_01] ON [dbo].[reviews_variations]
(
	[review_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[user_dictionary_keywords]') AND name = N'IDX_user_dictionary_keywords_001')
CREATE NONCLUSTERED INDEX [IDX_user_dictionary_keywords_001] ON [dbo].[user_dictionary_keywords]
(
	[user_dictionary_id] ASC,
	[name] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'index_at_members_01')
CREATE NONCLUSTERED INDEX [index_at_members_01] ON [dbo].[at_members]
(
	[deleted_flag] ASC
)
INCLUDE([id],[istyle_id],[nickname],[created_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'index_for_cosme_admin')
CREATE NONCLUSTERED INDEX [index_for_cosme_admin] ON [dbo].[at_members]
(
	[deleted_flag] ASC
)
INCLUDE([id],[istyle_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_brands]') AND name = N'idx_at_members_brands_02')
CREATE NONCLUSTERED INDEX [idx_at_members_brands_02] ON [dbo].[at_members_brands]
(
	[deleted_flag] ASC,
	[updated_at] ASC
)
INCLUDE([at_member_id],[brand_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bstcosme_brand_fan]') AND name = N'idx_bstcosme_brand_fan_01')
CREATE NONCLUSTERED INDEX [idx_bstcosme_brand_fan_01] ON [dbo].[bstcosme_brand_fan]
(
	[brand_id] ASC
)
INCLUDE([fan_count],[fan_count_all]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bstcosme_product_monitor]') AND name = N'idx_bstcosme_product_monitor_01')
CREATE NONCLUSTERED INDEX [idx_bstcosme_product_monitor_01] ON [dbo].[bstcosme_product_monitor]
(
	[product_id] ASC
)
INCLUDE([monitor_count],[cosme_monitor_count],[other_monitor_count],[all_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bstcosme_review]') AND name = N'idx_bstcosme_review_01')
CREATE NONCLUSTERED INDEX [idx_bstcosme_review_01] ON [dbo].[bstcosme_review]
(
	[description_existence] ASC
)
INCLUDE([product_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bstcosme_review]') AND name = N'idx_bstcosme_review_02')
CREATE NONCLUSTERED INDEX [idx_bstcosme_review_02] ON [dbo].[bstcosme_review]
(
	[monitor_status] ASC,
	[description_existence] ASC
)
INCLUDE([product_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bstcosme_review]') AND name = N'idx_bstcosme_review_03')
CREATE NONCLUSTERED INDEX [idx_bstcosme_review_03] ON [dbo].[bstcosme_review]
(
	[description_existence] ASC
)
INCLUDE([product_id],[upload_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bstcosme_review]') AND name = N'idx_bstcosme_review_04')
CREATE NONCLUSTERED INDEX [idx_bstcosme_review_04] ON [dbo].[bstcosme_review]
(
	[product_id] ASC,
	[description_existence] ASC
)
INCLUDE([upload_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_common_subscribes]') AND name = N'idx_present_common_subscribes_002')
CREATE NONCLUSTERED INDEX [IDX_present_common_subscribes_003] ON [dbo].[present_common_subscribes]
(
	[at_member_id] ASC,
	[present_common_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'index_present_subscribes_present_id_at_member_id')
CREATE NONCLUSTERED INDEX [index_present_subscribes_present_id_at_member_id] ON [dbo].[present_subscribes]
(
	[deleted_flag] ASC
)
INCLUDE([present_id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'index_present_subscribes_present_id_deleted_flag')
CREATE NONCLUSTERED INDEX [index_present_subscribes_present_id_deleted_flag] ON [dbo].[present_subscribes]
(
	[present_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_faked_situations]') AND name = N'idx_product_faked_situations_01')
CREATE NONCLUSTERED INDEX [idx_product_faked_situations_01] ON [dbo].[product_faked_situations]
(
	[product_id] ASC,
	[at_member_id] ASC,
	[deleted_flag] ASC,
	[created_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus]') AND name = N'IDX_product_grade_skus_001')
CREATE NONCLUSTERED INDEX [IDX_product_grade_skus_001] ON [dbo].[product_grade_skus]
(
	[product_grade_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus]') AND name = N'idx_product_grade_skus_01')
CREATE NONCLUSTERED INDEX [idx_product_grade_skus_01] ON [dbo].[product_grade_skus]
(
	[deleted_flag] ASC
)
INCLUDE([id],[product_grade_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus_uploads]') AND name = N'idx_product_grade_skus_uploads_01')
CREATE NONCLUSTERED INDEX [idx_product_grade_skus_uploads_01] ON [dbo].[product_grade_skus_uploads]
(
	[deleted_flag] ASC,
	[display_type] ASC
)
INCLUDE([product_grade_sku_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[products]') AND name = N'index_for_aggregate_ranking_shopping_product_accesses')
CREATE NONCLUSTERED INDEX [index_for_aggregate_ranking_shopping_product_accesses] ON [dbo].[products]
(
	[deleted_flag] ASC,
	[exclude_shopping_ranking] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_tracking_infos]') AND name = N'idx_review_tracking_infos_01')
CREATE NONCLUSTERED INDEX [idx_review_tracking_infos_01] ON [dbo].[review_tracking_infos]
(
	[created_at] ASC
)
INCLUDE([product_id],[visitor_id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_tracking_infos]') AND name = N'idx_review_tracking_infos_02')
CREATE NONCLUSTERED INDEX [idx_review_tracking_infos_02] ON [dbo].[review_tracking_infos]
(
	[visitor_id] ASC
)
INCLUDE([product_id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_tracking_infos]') AND name = N'idx_review_tracking_infos_03')
CREATE NONCLUSTERED INDEX [idx_review_tracking_infos_03] ON [dbo].[review_tracking_infos]
(
	[product_id] ASC,
	[created_at] ASC
)
INCLUDE([visitor_id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'idx_reviews_01')
CREATE NONCLUSTERED INDEX [IDX_reviews_006] ON [dbo].[reviews]
(
	[draft_flag] ASC,
	[site_type] ASC,
	[deleted_flag] ASC,
	[display_date] ASC
)
INCLUDE([id],[product_id],[at_member_id],[purchase_channel_id],[recommend],[description_existence],[then_age],[then_skin_type_id],[then_hair_type_id],[then_hair_volume_id],[then_occupation_id],[then_prefecture_id],[then_generation],[created_at],[monitor_status]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'idx_reviews_02')
CREATE NONCLUSTERED INDEX [IDX_reviews_008] ON [dbo].[reviews]
(
	[draft_flag] ASC,
	[description_existence] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[product_id],[at_member_id],[recommend],[monitor_status]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'idx_reviews_04')
CREATE NONCLUSTERED INDEX [idx_reviews_04] ON [dbo].[reviews]
(
	[at_member_id] ASC,
	[draft_flag] ASC,
	[description_existence] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[product_id],[recommend],[monitor_status]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_uploads]') AND name = N'idx_reviews_uploads_01')
CREATE NONCLUSTERED INDEX [idx_reviews_uploads_01] ON [dbo].[reviews_uploads]
(
	[deleted_flag] ASC
)
INCLUDE([id],[review_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tag_beauty_boards]') AND name = N'index_tag_id')
CREATE NONCLUSTERED INDEX [index_tag_id] ON [dbo].[tag_beauty_boards]
(
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_ingredient_blogs2]') AND name = N'tags_ingredient_blogs2_index')
CREATE NONCLUSTERED INDEX [tags_ingredient_blogs2_index] ON [dbo].[tags_ingredient_blogs2]
(
	[ingredient_id] ASC,
	[tag_id] ASC
)
INCLUDE([article_id],[relation_id],[relation_type],[title],[img_path],[file_name],[bb_profile_id],[writer_id],[first_display_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 100) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[uploads]') AND name = N'_dta_index_uploads_6_1845581613__K19_K18')
CREATE NONCLUSTERED INDEX [_dta_index_uploads_6_1845581613__K19_K18] ON [dbo].[uploads]
(
	[check_status] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_keywords]') AND name = N'IDX_ad_keywords_001')
CREATE NONCLUSTERED INDEX [IDX_ad_keywords_001] ON [dbo].[ad_keywords]
(
	[category_id] ASC,
	[keyword_division] ASC,
	[deleted_flag] ASC
)
INCLUDE([ad_id],[category_table_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ads]') AND name = N'IDX_ads_001')
CREATE NONCLUSTERED INDEX [IDX_ads_001] ON [dbo].[ads]
(
	[banner_display_flag] ASC,
	[stop_flag] ASC,
	[deleted_flag] ASC,
	[opened_at] ASC,
	[closed_at] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ads]') AND name = N'IDX_ads_002')
CREATE NONCLUSTERED INDEX [IDX_ads_002] ON [dbo].[ads]
(
	[brand_id] ASC,
	[stop_flag] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_member_post_stats]') AND name = N'idx_at_member_post_stats_002')
CREATE NONCLUSTERED INDEX [idx_at_member_post_stats_002] ON [dbo].[at_member_post_stats]
(
	[last_post_date] DESC,
	[at_member_id] ASC,
	[post_type] ASC
)
WHERE ([post_type]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_brands]') AND name = N'idx_at_members_brands_002')
CREATE NONCLUSTERED INDEX [idx_at_members_brands_002] ON [dbo].[at_members_brands]
(
	[brand_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_at_members]') AND name = N'nix_at_members_at_members_at_member_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_at_members_at_members_at_member_id_deleted_flag] ON [dbo].[at_members_at_members]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([favorite_at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_at_members]') AND name = N'nix_at_members_at_members_favorite_at_member_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_at_members_at_members_favorite_at_member_id_deleted_flag] ON [dbo].[at_members_at_members]
(
	[favorite_at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_messages]') AND name = N'nix_at_members_messages_at_member_id_reaqd_on_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_at_members_messages_at_member_id_reaqd_on_deleted_flag] ON [dbo].[at_members_messages]
(
	[at_member_id] ASC,
	[read_on] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_products]') AND name = N'nix_at_members_products_at_member_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_at_members_products_at_member_id_deleted_flag] ON [dbo].[at_members_products]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([product_id],[created_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_products_details]') AND name = N'IDX_at_members_products_details_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_products_details_002] ON [dbo].[at_members_products_details]
(
	[at_members_products_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_products_clip_labels]') AND name = N'nix_at_members_products_clip_labels_at_members_products_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_at_members_products_clip_labels_at_members_products_id_deleted_flag] ON [dbo].[at_members_products_clip_labels]
(
	[at_members_products_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([clip_label_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_reviews]') AND name = N'nix_at_members_reviews_at_member_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_at_members_reviews_at_member_id_deleted_flag] ON [dbo].[at_members_reviews]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_rooms]') AND name = N'nix_at_members_rooms_at_member_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_at_members_rooms_at_member_id_deleted_flag] ON [dbo].[at_members_rooms]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_uploads]') AND name = N'nix_at_members_uploads_at_member_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_at_members_uploads_at_member_id_deleted_flag] ON [dbo].[at_members_uploads]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([upload_id],[created_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members]') AND name = N'IDX_at_members_002')
CREATE NONCLUSTERED INDEX [IDX_at_members_003] ON [dbo].[at_members]
(
	[deleted_flag] ASC
)
INCLUDE([id],[review_count],[supporter_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[beauty_news_bases]') AND name = N'IDX_beauty_news_bases_003')
CREATE NONCLUSTERED INDEX [IDX_beauty_news_bases_003] ON [dbo].[beauty_news_bases]
(
	[deleted_flag] ASC,
	[device_pc] ASC,
	[carry_date] ASC
)
INCLUDE([brand_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[beauty_news_bases]') AND name = N'nix_beauty_news_bases_brand_id_deleted_flag_device_pc')
CREATE NONCLUSTERED INDEX [nix_beauty_news_bases_brand_id_deleted_flag_device_pc] ON [dbo].[beauty_news_bases]
(
	[brand_id] ASC,
	[deleted_flag] ASC,
	[device_pc] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[beauty_news_layouts]') AND name = N'IDX_beauty_news_layouts_001')
CREATE NONCLUSTERED INDEX [IDX_beauty_news_layouts_001] ON [dbo].[beauty_news_layouts]
(
	[news_id] ASC,
	[layout_id] ASC
)
INCLUDE([comment]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bestcosme_ranking_details]') AND name = N'index_bestcosme_ranking_details_brand_id')
CREATE NONCLUSTERED INDEX [index_bestcosme_ranking_details_brand_id] ON [dbo].[bestcosme_ranking_details]
(
	[brand_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bestcosme_ranking_details]') AND name = N'nix_bestcosme_ranking_details_bestcosme_category_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_bestcosme_ranking_details_bestcosme_category_id_deleted_flag] ON [dbo].[bestcosme_ranking_details]
(
	[bestcosme_category_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[rank],[brand_id],[brand_name],[product_id],[product_name],[last_rank],[recommend_avg],[review_count],[note],[sales_copy]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[board_replies]') AND name = N'nix_board_replies_at_member_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_board_replies_at_member_id_deleted_flag] ON [dbo].[board_replies]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[board_replies_brands]') AND name = N'IDX_board_replies_brands_001')
CREATE NONCLUSTERED INDEX [IDX_board_replies_brands_001] ON [dbo].[board_replies_brands]
(
	[brand_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([board_reply_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[board_replies_tags]') AND name = N'IDX_board_replies_tags_001')
CREATE NONCLUSTERED INDEX [IDX_board_replies_tags_001] ON [dbo].[board_replies_tags]
(
	[tag_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[boards_brands]') AND name = N'IDX_boards_brands_001')
CREATE NONCLUSTERED INDEX [IDX_boards_brands_001] ON [dbo].[boards_brands]
(
	[brand_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([board_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[boards_tags]') AND name = N'index_boards_tags')
CREATE NONCLUSTERED INDEX [index_boards_tags_02] ON [dbo].[boards_tags]
(
	[board_id] ASC,
	[tag_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_click_urls]') AND name = N'IDX_brand_click_urls_002')
CREATE NONCLUSTERED INDEX [IDX_brand_click_urls_002] ON [dbo].[brand_click_urls]
(
	[brand_id] ASC,
	[brand_service_id] ASC,
	[brand_content_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_contract_informations]') AND name = N'idx_brand_contract_informations_blog_relation_id')
CREATE NONCLUSTERED INDEX [idx_brand_contract_informations_blog_relation_id] ON [dbo].[brand_contract_informations]
(
	[blog_relation_id] ASC,
	[blog_flag] ASC,
	[deleted_flag] ASC
)
INCLUDE([brand_contract_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_contract_informations]') AND name = N'idx_brand_contract_informations_brand_contract_id_blog_relation_id')
CREATE NONCLUSTERED INDEX [idx_brand_contract_informations_brand_contract_id_blog_relation_id] ON [dbo].[brand_contract_informations]
(
	[brand_contract_id] ASC,
	[blog_relation_id] ASC,
	[deleted_flag] ASC,
	[blog_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_hot_rankings_data]') AND name = N'IDX_brand_hot_rankings_data_001')
CREATE NONCLUSTERED INDEX [IDX_brand_hot_rankings_data_001] ON [dbo].[brand_hot_rankings_data]
(
	[deleted_flag] ASC
)
INCLUDE([brand_hot_ranking_id],[rank],[product_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brand_mini_panels]') AND name = N'nix_brand_mini_panels_brand_id_01')
CREATE NONCLUSTERED INDEX [nix_brand_mini_panels_brand_id_01] ON [dbo].[brand_mini_panels]
(
	[brand_id] ASC,
	[group_id] ASC,
	[client_stop_flag] ASC,
	[istyle_stop_flag] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[brands]') AND name = N'nix_brands_name_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_brands_name_deleted_flag] ON [dbo].[brands]
(
	[name] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'IDX_fileterd_reviews_004')
CREATE NONCLUSTERED INDEX [IDX_fileterd_reviews_004] ON [dbo].[filtered_reviews]
(
	[product_id] ASC,
	[recommend] ASC,
	[description_existence] ASC,
	[draft_flag] ASC,
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'IDX_fileterd_reviews_005')
CREATE NONCLUSTERED INDEX [IDX_fileterd_reviews_005] ON [dbo].[filtered_reviews]
(
	[at_member_id] ASC,
	[product_id] ASC,
	[recommend] ASC,
	[description_existence] ASC,
	[draft_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[filtered_reviews]') AND name = N'IDX_filtered_reviews_003')
CREATE NONCLUSTERED INDEX [IDX_filtered_reviews_003] ON [dbo].[filtered_reviews]
(
	[draft_flag] ASC,
	[display_date] ASC
)
INCLUDE([id],[favorite_points]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_beauty_girl_from_effects]') AND name = N'IDX_index_at_beauty_girl_from_effects_001')
CREATE NONCLUSTERED INDEX [IDX_index_at_beauty_girl_from_effects_001] ON [dbo].[index_at_beauty_girl_from_effects]
(
	[effect_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[sortDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_beauty_girl_from_effects]') AND name = N'PK_index_at_beauty_girl_from_effects_001')
CREATE UNIQUE CLUSTERED INDEX [PK_index_at_beauty_girl_from_effects_001] ON [dbo].[index_at_beauty_girl_from_effects]
(
	[id] ASC,
	[key_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_beauty_girl_from_item_categorys]') AND name = N'IDX_index_at_beauty_girl_from_item_categorys_001')
CREATE NONCLUSTERED INDEX [IDX_index_at_beauty_girl_from_item_categorys_001] ON [dbo].[index_at_beauty_girl_from_item_categorys]
(
	[item_category_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[sortDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_beauty_girl_from_item_categorys]') AND name = N'PK_index_at_beauty_girl_from_item_categorys_001')
CREATE UNIQUE CLUSTERED INDEX [PK_index_at_beauty_girl_from_item_categorys_001] ON [dbo].[index_at_beauty_girl_from_item_categorys]
(
	[id] ASC,
	[key_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_beauty_girl_from_tags]') AND name = N'IDX_index_at_beauty_girl_from_tags_001')
CREATE NONCLUSTERED INDEX [IDX_index_at_beauty_girl_from_tags_001] ON [dbo].[index_at_beauty_girl_from_tags]
(
	[tag_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[sortDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_beauty_girl_from_tags]') AND name = N'PK_index_at_beauty_girl_from_tags_001')
CREATE UNIQUE CLUSTERED INDEX [PK_index_at_beauty_girl_from_tags_001] ON [dbo].[index_at_beauty_girl_from_tags]
(
	[id] ASC,
	[key_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_free_special_from_effects]') AND name = N'IDX_index_at_free_special_from_effects_001')
CREATE NONCLUSTERED INDEX [IDX_index_at_free_special_from_effects_001] ON [dbo].[index_at_free_special_from_effects]
(
	[effect_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[sortDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_free_special_from_effects]') AND name = N'PK_index_at_free_special_from_effects_001')
CREATE UNIQUE CLUSTERED INDEX [PK_index_at_free_special_from_effects_001] ON [dbo].[index_at_free_special_from_effects]
(
	[id] ASC,
	[key_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_free_special_from_item_categorys]') AND name = N'IDX_index_at_free_special_from_item_categorys_001')
CREATE NONCLUSTERED INDEX [IDX_index_at_free_special_from_item_categorys_001] ON [dbo].[index_at_free_special_from_item_categorys]
(
	[item_category_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[sortDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_free_special_from_item_categorys]') AND name = N'PK_index_at_free_special_from_item_categorys_001')
CREATE UNIQUE CLUSTERED INDEX [PK_index_at_free_special_from_item_categorys_001] ON [dbo].[index_at_free_special_from_item_categorys]
(
	[id] ASC,
	[key_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_free_special_from_tags]') AND name = N'IDX_index_at_free_special_from_tags_001')
CREATE NONCLUSTERED INDEX [IDX_index_at_free_special_from_tags_001] ON [dbo].[index_at_free_special_from_tags]
(
	[tag_id] ASC,
	[start_at] ASC,
	[end_at] ASC,
	[sortDate] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[index_at_free_special_from_tags]') AND name = N'PK_index_at_free_special_from_tags_001')
CREATE UNIQUE CLUSTERED INDEX [PK_index_at_free_special_from_tags_001] ON [dbo].[index_at_free_special_from_tags]
(
	[id] ASC,
	[key_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[keyword_page_brand_infos]') AND name = N'IDX_keyword_page_brand_infos_001')
CREATE NONCLUSTERED INDEX [IDX_keyword_page_brand_infos_001] ON [dbo].[keyword_page_brand_infos]
(
	[keyword_type] ASC,
	[parent_type] ASC,
	[deleted_flag] ASC
)
INCLUDE([keyword_id],[parent_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[keyword_page_brand_infos]') AND name = N'nix_keyword_page_brand_infos_keyword_type01')
CREATE NONCLUSTERED INDEX [nix_keyword_page_brand_infos_keyword_type01] ON [dbo].[keyword_page_brand_infos]
(
	[keyword_type] ASC,
	[parent_type] ASC,
	[parent_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[keyword_page_brand_infos]') AND name = N'nix_keyword_page_brand_infos_parent_type_parent_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_keyword_page_brand_infos_parent_type_parent_id_deleted_flag] ON [dbo].[keyword_page_brand_infos]
(
	[parent_type] ASC,
	[parent_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_commons]') AND name = N'IDX_present_commons_002')
CREATE NONCLUSTERED INDEX [IDX_present_commons_002] ON [dbo].[present_commons]
(
	[type] ASC,
	[deleted_flag] ASC
)
INCLUDE([parent_id],[device],[start_at],[end_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[presents]') AND name = N'IDX_presents_001')
CREATE NONCLUSTERED INDEX [IDX_presents_001] ON [dbo].[presents]
(
	[year] ASC,
	[month] ASC,
	[period_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([brand_id],[device]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus]') AND name = N'IDX_product_grade_skus_002')
CREATE NONCLUSTERED INDEX [IDX_product_grade_skus_002] ON [dbo].[product_grade_skus]
(
	[deleted_flag] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus_uploads]') AND name = N'product_grade_skus_uploads_002')
CREATE NONCLUSTERED INDEX [product_grade_skus_uploads_002] ON [dbo].[product_grade_skus_uploads]
(
	[image_type] ASC,
	[deleted_flag] ASC,
	[display_type] ASC
)
INCLUDE([id],[product_grade_sku_id],[display_order]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[product_grade_skus_uploads]') AND name = N'product_grade_skus_uploads_003')
CREATE NONCLUSTERED INDEX [product_grade_skus_uploads_003] ON [dbo].[product_grade_skus_uploads]
(
	[product_grade_sku_id] ASC
)
INCLUDE([id],[display_type],[image_type]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pv_all_products_detail]') AND name = N'index_pv_all_products_detail_for_deleted_flag')
CREATE NONCLUSTERED INDEX [index_pv_all_products_detail_for_deleted_flag] ON [dbo].[pv_all_products_detail]
(
	[deleted_flag] ASC
)
INCLUDE([pv_all_product_id],[product_id],[pv]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_keyword]') AND name = N'IDX_ranking_keyword_01')
CREATE NONCLUSTERED INDEX [IDX_ranking_keyword_01] ON [dbo].[ranking_keyword]
(
	[key_id] ASC,
	[first_key] ASC
)
INCLUDE([date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_products_detail]') AND name = N'IDX_ranking_products_detail_001')
CREATE NONCLUSTERED INDEX [IDX_ranking_products_detail_001] ON [dbo].[ranking_products_detail]
(
	[date] ASC
)
INCLUDE([product_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_shopping_product_accesses_detail]') AND name = N'IDX_ranking_shopping_product_accesses_detail_001')
CREATE NONCLUSTERED INDEX [IDX_ranking_shopping_product_accesses_detail_001] ON [dbo].[ranking_shopping_product_accesses_detail]
(
	[ranking_shopping_product_accesses_id] ASC
)
INCLUDE([product_id],[pv],[display_order]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_tags_detail]') AND name = N'IX_ranking_tags_detail_001')
CREATE NONCLUSTERED INDEX [IX_ranking_tags_detail_001] ON [dbo].[ranking_tags_detail]
(
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[review_drafts]') AND name = N'IDX_review_drafts_001')
CREATE NONCLUSTERED INDEX [IDX_review_drafts_001] ON [dbo].[review_drafts]
(
	[product_id] ASC,
	[at_member_id] ASC,
	[site_type] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[recommend],[draft_flag],[display_date]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews]') AND name = N'index_reviews_for_review_point')
CREATE NONCLUSTERED INDEX [index_reviews_for_review_point] ON [dbo].[reviews]
(
	[description_existence] ASC,
	[site_type] ASC,
	[deleted_flag] ASC,
	[created_at] ASC
)
INCLUDE([id],[product_id],[at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reviews_uploads]') AND name = N'by_review_id_with_display_order')
CREATE NONCLUSTERED INDEX [by_review_id_with_display_order] ON [dbo].[reviews_uploads]
(
	[review_id] ASC,
	[upload_id] ASC
)
INCLUDE([display_order]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[room_news_uploads]') AND name = N'nix_room_news_uploads_room_news_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_room_news_uploads_room_news_id_deleted_flag] ON [dbo].[room_news_uploads]
(
	[room_news_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[search_related_pages_freewords]') AND name = N'IDX_search_related_pages_freewords_002')
CREATE NONCLUSTERED INDEX [IDX_search_related_pages_freewords_002] ON [dbo].[search_related_pages_freewords]
(
	[search_related_page_id] ASC
)
INCLUDE([id],[freeword],[start_at],[end_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[seo_checker_result_detail]') AND name = N'IDX_seo_checker_result_detail_001')
CREATE NONCLUSTERED INDEX [IDX_seo_checker_result_detail_001] ON [dbo].[seo_checker_result_detail]
(
	[result_id] ASC,
	[guideline_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[shop_infos]') AND name = N'idx_shop_infos01')
CREATE NONCLUSTERED INDEX [idx_shop_infos01] ON [dbo].[shop_infos]
(
	[shop_profile_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[shop_profiles]') AND name = N'idx_shop_profiles02')
CREATE NONCLUSTERED INDEX [idx_shop_profiles02] ON [dbo].[shop_profiles]
(
	[brand_id] ASC,
	[group_id] ASC,
	[client_stop_flag] ASC,
	[istyle_stop_flag] ASC,
	[deleted_flag] ASC,
	[global_latitude] ASC,
	[global_longitude] ASC
)
INCLUDE([id],[shop_name],[regular_holiday],[business_hours],[channel],[upload_id],[start_at],[end_at],[updated_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[shop_profiles_shop_coupons]') AND name = N'idx_shop_profiles_shop_coupons01')
CREATE NONCLUSTERED INDEX [idx_shop_profiles_shop_coupons01] ON [dbo].[shop_profiles_shop_coupons]
(
	[brand_id] ASC,
	[shop_profile_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([shop_coupon_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[stamp_histories]') AND name = N'nix_stamp_histories_stamp_card_id_at_member_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_stamp_histories_stamp_card_id_at_member_id_deleted_flag] ON [dbo].[stamp_histories]
(
	[stamp_card_id] ASC,
	[at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_posts_daily_sum]') AND name = N'IDX3_tags_posts_daily_sum')
CREATE NONCLUSTERED INDEX [IDX3_tags_posts_daily_sum] ON [dbo].[tags_posts_daily_sum]
(
	[deleted_flag] ASC
)
INCLUDE([sum_date],[target_id],[target_type],[name],[count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tags_posts_daily_sum]') AND name = N'IDX4_tags_posts_daily_sum')
CREATE NONCLUSTERED INDEX [IDX4_tags_posts_daily_sum] ON [dbo].[tags_posts_daily_sum]
(
	[sum_date] ASC,
	[deleted_flag] ASC
)
INCLUDE([target_id],[target_type],[name],[count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[uploads]') AND name = N'IDX_uploads_001')
CREATE NONCLUSTERED INDEX [idx_uploads_002] ON [dbo].[uploads]
(
	[name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_like_pickups_sum]') AND name = N'PK_view_at_members_like_pickups_sum')
CREATE UNIQUE CLUSTERED INDEX [PK_view_at_members_like_pickups_sum] ON [dbo].[view_at_members_like_pickups_sum]
(
	[pickup_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = ON, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_at_members_like_tags_sum]') AND name = N'PK_view_at_members_like_tags_sum')
CREATE UNIQUE CLUSTERED INDEX [PK_view_at_members_like_tags_sum] ON [dbo].[view_at_members_like_tags_sum]
(
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = ON, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
