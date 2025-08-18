USE [cosme_blog]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_theme_entries_stats_by_theme_entry]') AND name = N'PK_view_theme_entries_stats_by_theme_entry')
CREATE UNIQUE CLUSTERED INDEX [PK_view_theme_entries_stats_by_theme_entry] ON [dbo].[view_theme_entries_stats_by_theme_entry]
(
	[theme_id] ASC,
	[blog_entry_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_theme_entries_stats_by_theme]'))
EXEC dbo.sp_executesql @statement = N'

-- テーマ別投稿数取得用view 2011.05.25 kase change by 20121017 takagiy
CREATE VIEW [dbo].[view_theme_entries_stats_by_theme](theme_id, cnt)
AS
SELECT theme_id , COUNT_BIG(*)
FROM view_theme_entries_stats_by_theme_entry WITH (NOEXPAND) 
GROUP BY theme_id

' 
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_entry_clips_stats_by_blog_entry]'))
EXEC dbo.sp_executesql @statement = N'

-- 記事別クリップ数取得用view 2011.05.25 kase
CREATE VIEW [dbo].[view_entry_clips_stats_by_blog_entry](blog_entry_id, blog_id, cnt)
    WITH SCHEMABINDING
AS
SELECT 
    ambe.blog_entry_id,
    be.blog_id,
    COUNT_BIG(*)
FROM dbo.at_members_blog_entries ambe
INNER JOIN dbo.blog_entries be
  ON be.id = ambe.blog_entry_id
  AND be.deleted_flag = 0
  AND be.hidden = 0
  AND be.draft_flag = 0
WHERE ambe.deleted_flag = 0
GROUP BY ambe.blog_entry_id, be.blog_id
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
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_entry_clips_stats_by_blog_entry]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_entry_clips_stats_by_blog_entry]
(
	[blog_entry_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_entry_comments_stats_by_blog_entry]'))
EXEC dbo.sp_executesql @statement = N'
-- 記事別のコメント数取得用view
CREATE VIEW [dbo].[view_entry_comments_stats_by_blog_entry](blog_entry_id, blog_id, cnt)
    WITH SCHEMABINDING
AS
SELECT 
    ec.blog_entry_id,
    be.blog_id,
    COUNT_BIG(*)
FROM dbo.entry_comments ec
INNER JOIN dbo.blog_entries be ON be.id = ec.blog_entry_id
WHERE ec.deleted_flag = 0
AND ec.hidden = 0
GROUP BY ec.blog_entry_id, be.blog_id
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
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_entry_comments_stats_by_blog_entry]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_entry_comments_stats_by_blog_entry]
(
	[blog_entry_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_entry_votes_stats_by_blog_entry]'))
EXEC dbo.sp_executesql @statement = N'
-- 記事別の投票数取得用view
CREATE VIEW [dbo].[view_entry_votes_stats_by_blog_entry](blog_entry_id, blog_id, cnt)
    WITH SCHEMABINDING
AS
SELECT 
    ev.blog_entry_id,
    be.blog_id,
    COUNT_BIG(*)
FROM dbo.entry_votes ev
INNER JOIN dbo.blog_entries be ON be.id = ev.blog_entry_id
WHERE ev.deleted_flag = 0
GROUP BY ev.blog_entry_id, be.blog_id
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
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_entry_votes_stats_by_blog_entry]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_entry_votes_stats_by_blog_entry]
(
	[blog_entry_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_theme_clips_stats_by_theme]'))
EXEC dbo.sp_executesql @statement = N'
-- テーマ別参加メンバー数取得用view 2011.05.25 kase
CREATE VIEW [dbo].[view_theme_clips_stats_by_theme](theme_id, cnt)
    WITH SCHEMABINDING
AS
SELECT 
    amt.theme_id,
    COUNT_BIG(*)
FROM dbo.at_members_themes amt
INNER JOIN dbo.themes t ON t.id = amt.theme_id
WHERE amt.deleted_flag = 0
GROUP BY amt.theme_id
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
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_theme_clips_stats_by_theme]') AND name = N'index_PK')
CREATE UNIQUE CLUSTERED INDEX [index_PK] ON [dbo].[view_theme_clips_stats_by_theme]
(
	[theme_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[article_comments]') AND name = N'IDX_article_comments_001')
CREATE NONCLUSTERED INDEX [IDX_article_comments_001] ON [dbo].[article_comments]
(
	[article_id] ASC,
	[parent_comment_id] ASC,
	[admin_bid_display_flag] ASC,
	[admin_display_flag] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[article_contents]') AND name = N'IDX_article_contents_001')
CREATE NONCLUSTERED INDEX [IDX_article_contents_001] ON [dbo].[article_contents]
(
	[article_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'IDX_articles_001')
CREATE NONCLUSTERED INDEX [IDX_articles_001] ON [dbo].[articles]
(
	[draft_flag] ASC,
	[display_at] ASC,
	[admin_display_flag] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[publisher_id],[title],[updated_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'IDX_articles_002')
CREATE NONCLUSTERED INDEX [IDX_articles_002] ON [dbo].[articles]
(
	[publisher_id] ASC,
	[draft_flag] ASC,
	[display_at] ASC,
	[admin_display_flag] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[title],[updated_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'IDX_articles_003')
CREATE NONCLUSTERED INDEX [IDX_articles_003] ON [dbo].[articles]
(
	[writer_id] ASC,
	[draft_flag] ASC,
	[admin_display_flag] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'IX_articles_001')
CREATE NONCLUSTERED INDEX [IX_articles_001] ON [dbo].[articles]
(
	[publisher_id] ASC,
	[draft_flag] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[writer_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_bt_categories]') AND name = N'IDX_articles_bt_categories_001')
CREATE NONCLUSTERED INDEX [IDX_articles_bt_categories_001] ON [dbo].[articles_bt_categories]
(
	[article_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_bt_themes]') AND name = N'IDX_articles_bt_themes_001')
CREATE NONCLUSTERED INDEX [IDX_articles_bt_themes_001] ON [dbo].[articles_bt_themes]
(
	[article_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_likes]') AND name = N'IDX_articles_likes_001')
CREATE NONCLUSTERED INDEX [IDX_articles_likes_001] ON [dbo].[articles_likes]
(
	[article_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_products]') AND name = N'IDX_articles_products_001')
CREATE NONCLUSTERED INDEX [IDX_articles_products_001] ON [dbo].[articles_products]
(
	[article_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_tags]') AND name = N'IDX_articles_tags_001')
CREATE NONCLUSTERED INDEX [IDX_articles_tags_001] ON [dbo].[articles_tags]
(
	[article_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_uploads]') AND name = N'IDX_articles_uploads_001')
CREATE NONCLUSTERED INDEX [IDX_articles_uploads_001] ON [dbo].[articles_uploads]
(
	[article_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_views]') AND name = N'IDX_articles_views_001')
CREATE NONCLUSTERED INDEX [IDX_articles_views_001] ON [dbo].[articles_views]
(
	[article_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_blog_entries]') AND name = N'index_unique_blog_entry')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_blog_entry] ON [dbo].[at_members_blog_entries]
(
	[at_member_id] ASC,
	[blog_entry_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_blog_page_views]') AND name = N'IDX_at_members_blog_page_views_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_blog_page_views_001] ON [dbo].[at_members_blog_page_views]
(
	[at_member_id] ASC,
	[read_at] ASC
)
INCLUDE([read_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_blog_page_views]') AND name = N'IDX_at_members_blog_page_views_002')
CREATE NONCLUSTERED INDEX [IDX_at_members_blog_page_views_002] ON [dbo].[at_members_blog_page_views]
(
	[at_member_id] ASC,
	[blog_page_view_id] ASC,
	[read_at] ASC
)
INCLUDE([id],[read_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_themes]') AND name = N'index_unique_theme')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_theme] ON [dbo].[at_members_themes]
(
	[at_member_id] ASC,
	[theme_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_article_socials]') AND name = N'IDX_bb_article_socials')
CREATE NONCLUSTERED INDEX [IDX_bb_article_socials] ON [dbo].[bb_article_socials]
(
	[article_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_bids]') AND name = N'UQ_bids')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_bids] ON [dbo].[bb_bids]
(
	[bid] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_blog_contract_salons]') AND name = N'IDX_bb_blog_contract_salons_001')
CREATE NONCLUSTERED INDEX [IDX_bb_blog_contract_salons_001] ON [dbo].[bb_blog_contract_salons]
(
	[sid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_blog_contracts_object_syncs]') AND name = N'UQ_bb_blog_contracts_object_syncs_001')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_bb_blog_contracts_object_syncs_001] ON [dbo].[bb_blog_contracts_object_syncs]
(
	[bb_blog_contract_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries]') AND name = N'IDX_blog_entries_001')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_001] ON [dbo].[blog_entries]
(
	[blog_id] ASC,
	[draft_flag] ASC,
	[hidden] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[display_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_blog_categories]') AND name = N'index_by_blog_category_id')
CREATE NONCLUSTERED INDEX [index_by_blog_category_id] ON [dbo].[blog_entries_blog_categories]
(
	[blog_category_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_blog_categories]') AND name = N'index_unique_blog_category')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_blog_category] ON [dbo].[blog_entries_blog_categories]
(
	[blog_entry_id] ASC,
	[blog_category_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_blog_page_views]') AND name = N'IDX_blog_entries_blog_page_views_001')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_blog_page_views_001] ON [dbo].[blog_entries_blog_page_views]
(
	[blog_entry_id] ASC,
	[read_at] ASC
)
INCLUDE([read_count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_products]') AND name = N'index_unique_product')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_product] ON [dbo].[blog_entries_products]
(
	[blog_entry_id] ASC,
	[product_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_tags]') AND name = N'index_unique_tag')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_tag] ON [dbo].[blog_entries_tags]
(
	[blog_entry_id] ASC,
	[tag_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_themes]') AND name = N'index_by_theme_id')
CREATE NONCLUSTERED INDEX [index_by_theme_id] ON [dbo].[blog_entries_themes]
(
	[theme_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_themes]') AND name = N'index_unique_blog_entry')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_blog_entry] ON [dbo].[blog_entries_themes]
(
	[blog_entry_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_uploads]') AND name = N'index_blog_entries_uploads_for_deleteuploads')
CREATE NONCLUSTERED INDEX [index_blog_entries_uploads_for_deleteuploads] ON [dbo].[blog_entries_uploads]
(
	[upload_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_uploads]') AND name = N'index_unique_upload')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_upload] ON [dbo].[blog_entries_uploads]
(
	[blog_entry_id] ASC,
	[upload_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blogs]') AND name = N'index_unique_at_member')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_at_member] ON [dbo].[blogs]
(
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bt_categories]') AND name = N'IDX_bt_categories_001')
CREATE NONCLUSTERED INDEX [IDX_bt_categories_001] ON [dbo].[bt_categories]
(
	[id] ASC,
	[parent_id] ASC,
	[display_order] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bt_themes_follows]') AND name = N'IDX_bt_themes_follows_001')
CREATE NONCLUSTERED INDEX [IDX_bt_themes_follows_001] ON [dbo].[bt_themes_follows]
(
	[bt_theme_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[entry_comments]') AND name = N'IDX_entry_comments_001')
CREATE NONCLUSTERED INDEX [IDX_entry_comments_001] ON [dbo].[entry_comments]
(
	[blog_entry_id] ASC,
	[hidden] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[followers]') AND name = N'IDX_followers_001')
CREATE NONCLUSTERED INDEX [IDX_followers_001] ON [dbo].[followers]
(
	[follow_at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[followers]') AND name = N'index_unique_follow_at_member')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_follow_at_member] ON [dbo].[followers]
(
	[at_member_id] ASC,
	[follow_at_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[publishers]') AND name = N'IDX_publishers_001')
CREATE NONCLUSTERED INDEX [IDX_publishers_001] ON [dbo].[publishers]
(
	[relation_type] ASC,
	[relation_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[themes_blog_categories]') AND name = N'index_unique_blog_category')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_blog_category] ON [dbo].[themes_blog_categories]
(
	[theme_id] ASC,
	[blog_category_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[themes_uploads]') AND name = N'index_unique_upload')
CREATE UNIQUE NONCLUSTERED INDEX [index_unique_upload] ON [dbo].[themes_uploads]
(
	[theme_id] ASC,
	[upload_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writer_event_logs]') AND name = N'IDX_writer_event_logs_001')
CREATE NONCLUSTERED INDEX [IDX_writer_event_logs_001] ON [dbo].[writer_event_logs]
(
	[writer_id] ASC,
	[event_type] ASC,
	[read_flag] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writer_informations]') AND name = N'IDX_writer_informations_001')
CREATE NONCLUSTERED INDEX [IDX_writer_informations_001] ON [dbo].[writer_informations]
(
	[writer_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([content]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writer_notification_settings]') AND name = N'IDX_writer_notification_settings_001')
CREATE NONCLUSTERED INDEX [IDX_writer_notification_settings_001] ON [dbo].[writer_notification_settings]
(
	[writer_id] ASC,
	[notification_type] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writer_social_uids]') AND name = N'IDX_writer_social_uids_001')
CREATE NONCLUSTERED INDEX [IDX_writer_social_uids_001] ON [dbo].[writer_social_uids]
(
	[writer_id] ASC,
	[sns_provider_type] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writers]') AND name = N'IDX_writers_001')
CREATE NONCLUSTERED INDEX [IDX_writers_001] ON [dbo].[writers]
(
	[user_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writers_follows]') AND name = N'IDX_writers_follows_001')
CREATE NONCLUSTERED INDEX [IDX_writers_follows_001] ON [dbo].[writers_follows]
(
	[writer_id] ASC,
	[follow_writer_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writers_likes]') AND name = N'IDX_writers_likes_001')
CREATE NONCLUSTERED INDEX [IDX_writers_likes_001] ON [dbo].[writers_likes]
(
	[writer_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([article_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[article_contents]') AND name = N'idx_article_contents_01')
CREATE NONCLUSTERED INDEX [idx_article_contents_01] ON [dbo].[article_contents]
(
	[created_at] ASC,
	[deleted_flag] ASC
)
INCLUDE([article_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[article_contents]') AND name = N'idx_article_contents_02')
CREATE NONCLUSTERED INDEX [idx_article_contents_02] ON [dbo].[article_contents]
(
	[article_id] ASC,
	[created_at] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'IDX_articles_001')
CREATE NONCLUSTERED INDEX [IDX_articles_007] ON [dbo].[articles]
(
	[writer_id] ASC,
	[draft_flag] ASC,
	[display_at] ASC,
	[admin_display_flag] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'IDX_articles_002')
CREATE NONCLUSTERED INDEX [IDX_articles_008] ON [dbo].[articles]
(
	[draft_flag] ASC,
	[admin_display_flag] ASC,
	[deleted_flag] ASC,
	[ispot_pref_cd] ASC,
	[display_at] ASC
)
INCLUDE([id],[publisher_id],[writer_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'IDX_articles_003')
CREATE NONCLUSTERED INDEX [IDX_articles_009] ON [dbo].[articles]
(
	[draft_flag] ASC,
	[admin_display_flag] ASC,
	[deleted_flag] ASC,
	[display_at] DESC
)
INCLUDE([id],[publisher_id],[writer_id],[title],[title_image_path],[title_image_id],[title_image_ext],[first_display_at],[bb_profile_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'IDX_articles_004')
CREATE NONCLUSTERED INDEX [IDX_articles_004] ON [dbo].[articles]
(
	[publisher_id] ASC,
	[draft_flag] ASC,
	[admin_display_flag] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'IDX_articles_006')
CREATE NONCLUSTERED INDEX [IDX_articles_006] ON [dbo].[articles]
(
	[draft_flag] ASC,
	[include_image_flag] ASC,
	[admin_display_flag] ASC,
	[deleted_flag] ASC,
	[display_at] ASC
)
INCLUDE([id],[publisher_id],[writer_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'idx_articles_01')
CREATE NONCLUSTERED INDEX [idx_articles_01] ON [dbo].[articles]
(
	[draft_flag] ASC,
	[import_flag] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[writer_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'idx_articles_02')
CREATE NONCLUSTERED INDEX [idx_articles_02] ON [dbo].[articles]
(
	[writer_id] ASC,
	[draft_flag] ASC,
	[import_flag] ASC,
	[deleted_flag] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_bt_categories]') AND name = N'IDX_articles_bt_categories_001')
CREATE NONCLUSTERED INDEX [IDX_articles_bt_categories_003] ON [dbo].[articles_bt_categories]
(
	[article_id] ASC,
	[bt_category_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_likes]') AND name = N'IDX_articles_likes_001')
CREATE NONCLUSTERED INDEX [IDX_articles_likes_002] ON [dbo].[articles_likes]
(
	[article_id] ASC
)
INCLUDE([count]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[at_members_blog_entries]') AND name = N'IDX_at_members_blog_entries_001')
CREATE NONCLUSTERED INDEX [IDX_at_members_blog_entries_001] ON [dbo].[at_members_blog_entries]
(
	[blog_entry_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries]') AND name = N'IDX_blog_entries_002')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_002] ON [dbo].[blog_entries]
(
	[draft_flag] ASC,
	[hidden] ASC,
	[id] ASC
)
INCLUDE([blog_id],[display_at]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries]') AND name = N'IDX_blog_entries_003')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_003] ON [dbo].[blog_entries]
(
	[id] ASC,
	[deleted_flag] ASC,
	[draft_flag] ASC,
	[hidden] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries]') AND name = N'IDX_blog_entries_004')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_004] ON [dbo].[blog_entries]
(
	[draft_flag] ASC,
	[hidden] ASC,
	[deleted_flag] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries]') AND name = N'index_for_new_favorite')
CREATE NONCLUSTERED INDEX [index_for_new_favorite] ON [dbo].[blog_entries]
(
	[blog_id] ASC,
	[draft_flag] ASC,
	[hidden] ASC,
	[deleted_flag] ASC
)
INCLUDE([id],[title],[content],[display_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_blog_categories]') AND name = N'IDX_blog_entries_blog_categories_001')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_blog_categories_001] ON [dbo].[blog_entries_blog_categories]
(
	[blog_entry_id] ASC,
	[deleted_flag] ASC,
	[blog_category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_blog_categories]') AND name = N'IDX_blog_entries_blog_categories_002')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_blog_categories_002] ON [dbo].[blog_entries_blog_categories]
(
	[blog_category_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([blog_entry_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_themes]') AND name = N'IDX_blog_entries_themes_001')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_themes_001] ON [dbo].[blog_entries_themes]
(
	[blog_entry_id] ASC
)
INCLUDE([theme_id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_themes]') AND name = N'IDX_blog_entries_themes_002')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_themes_002] ON [dbo].[blog_entries_themes]
(
	[theme_id] ASC,
	[id] ASC,
	[blog_entry_id] ASC,
	[deleted_flag] ASC,
	[display_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_uploads]') AND name = N'IDX_blog_entries_uploads_001')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_uploads_001] ON [dbo].[blog_entries_uploads]
(
	[upload_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([blog_entry_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blogs]') AND name = N'IDX_blogs_001')
CREATE NONCLUSTERED INDEX [IDX_blogs_001] ON [dbo].[blogs]
(
	[hidden] ASC,
	[deleted_flag] ASC,
	[id] ASC
)
INCLUDE([at_member_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[entry_comments]') AND name = N'IDX_entry_comments_001')
CREATE NONCLUSTERED INDEX [IDX_entry_comments_004] ON [dbo].[entry_comments]
(
	[hidden] ASC
)
INCLUDE([blog_entry_id],[at_member_id],[content],[display_at]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[entry_comments]') AND name = N'IDX_entry_comments_002')
CREATE NONCLUSTERED INDEX [IDX_entry_comments_002] ON [dbo].[entry_comments]
(
	[blog_entry_id] ASC,
	[hidden] ASC,
	[display_at] ASC
)
INCLUDE([at_member_id],[content]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[entry_comments]') AND name = N'IDX_entry_comments_003')
CREATE NONCLUSTERED INDEX [IDX_entry_comments_003] ON [dbo].[entry_comments]
(
	[at_member_id] ASC,
	[hidden] ASC,
	[deleted_flag] ASC,
	[display_at] ASC
)
INCLUDE([blog_entry_id],[content]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[entry_votes]') AND name = N'IDX_entry_votes_001')
CREATE NONCLUSTERED INDEX [IDX_entry_votes_001] ON [dbo].[entry_votes]
(
	[blog_entry_id] ASC,
	[vote_at] ASC
)
INCLUDE([at_member_id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[entry_votes]') AND name = N'IDX_entry_votes_002')
CREATE NONCLUSTERED INDEX [IDX_entry_votes_002] ON [dbo].[entry_votes]
(
	[at_member_id] ASC,
	[deleted_flag] ASC,
	[vote_at] ASC
)
INCLUDE([blog_entry_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[followers]') AND name = N'IDX_followers_001')
CREATE NONCLUSTERED INDEX [IDX_followers_004] ON [dbo].[followers]
(
	[at_member_id] ASC,
	[follow_at_member_id] ASC,
	[follow_at] ASC
)
INCLUDE([id]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[publishers]') AND name = N'idx_publishers_02')
CREATE NONCLUSTERED INDEX [idx_publishers_02] ON [dbo].[publishers]
(
	[relation_type] ASC,
	[relation_id] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_blog_entries]') AND name = N'IDX_ranking_blog_entries_001')
CREATE NONCLUSTERED INDEX [IDX_ranking_blog_entries_001] ON [dbo].[ranking_blog_entries]
(
	[blog_category_id] ASC,
	[date_index] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_blog_entry_detail]') AND name = N'IDX_ranking_blog_entry_detail_001')
CREATE NONCLUSTERED INDEX [IDX_ranking_blog_entry_detail_001] ON [dbo].[ranking_blog_entry_detail]
(
	[display_order] ASC
)
INCLUDE([ranking_blog_entry_id],[blog_entry_id],[point],[rank],[rank_diff]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_blog_entry_detail]') AND name = N'IDX_ranking_blog_entry_detail_002')
CREATE NONCLUSTERED INDEX [IDX_ranking_blog_entry_detail_002] ON [dbo].[ranking_blog_entry_detail]
(
	[ranking_blog_entry_id] ASC,
	[rank] ASC
)
INCLUDE([id],[blog_entry_id],[point],[rank_diff],[display_order]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_writer_detail]') AND name = N'IDX_ranking_writer_detail_001')
CREATE NONCLUSTERED INDEX [IDX_ranking_writer_detail_001] ON [dbo].[ranking_writer_detail]
(
	[display_order] ASC
)
INCLUDE([ranking_writer_id],[at_member_id],[point],[rank],[rank_diff]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_writers]') AND name = N'IDX_ranking_writers_001')
CREATE NONCLUSTERED INDEX [IDX_ranking_writers_001] ON [dbo].[ranking_writers]
(
	[blog_category_id] ASC,
	[date_index] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writer_event_logs]') AND name = N'nix_writer_event_logs_event_type_deleted_flag_log_at')
CREATE NONCLUSTERED INDEX [nix_writer_event_logs_event_type_deleted_flag_log_at] ON [dbo].[writer_event_logs]
(
	[event_type] ASC,
	[deleted_flag] ASC,
	[log_at] ASC
)
INCLUDE([writer_id],[acttion_writer_id],[article_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writer_event_logs]') AND name = N'nix_writer_event_logs_ranking_type_deleted_flag_log_at')
CREATE NONCLUSTERED INDEX [nix_writer_event_logs_ranking_type_deleted_flag_log_at] ON [dbo].[writer_event_logs]
(
	[ranking_type] ASC,
	[deleted_flag] ASC,
	[log_at] ASC
)
INCLUDE([id],[writer_id],[event_type],[acttion_writer_id],[article_id],[bt_category_id],[rank],[news_id],[read_flag],[threshold],[created_at],[created_by],[created_type],[updated_at],[updated_by],[updated_type],[deleted_at],[deleted_by],[deleted_type]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writers]') AND name = N'idx_writers_01')
CREATE NONCLUSTERED INDEX [idx_writers_01] ON [dbo].[writers]
(
	[publisher_id] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries]') AND name = N'IDX_blog_entries_001')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_006] ON [dbo].[blog_entries]
(
	[draft_flag] ASC,
	[hidden] ASC
)
INCLUDE([id],[blog_id],[display_at]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries]') AND name = N'by_draft_flag')
CREATE NONCLUSTERED INDEX [by_draft_flag] ON [dbo].[blog_entries]
(
	[draft_flag] ASC,
	[hidden] ASC,
	[display_at] ASC
)
INCLUDE([id],[blog_id],[title],[content]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries]') AND name = N'by_id')
CREATE NONCLUSTERED INDEX [by_id] ON [dbo].[blog_entries]
(
	[id] ASC
)
INCLUDE([blog_id],[title],[content],[draft_flag],[hidden],[display_at]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_uploads]') AND name = N'IDX_blog_entries_uploads_002')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_uploads_002] ON [dbo].[blog_entries_uploads]
(
	[display_order] ASC,
	[blog_entry_id] ASC,
	[id] ASC,
	[upload_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_uploads]') AND name = N'IDX_blog_entries_uploads_003')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_uploads_003] ON [dbo].[blog_entries_uploads]
(
	[display_order] ASC,
	[blog_entry_id] ASC,
	[upload_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_uploads]') AND name = N'by_blog_entry_id')
CREATE NONCLUSTERED INDEX [by_blog_entry_id] ON [dbo].[blog_entries_uploads]
(
	[blog_entry_id] ASC,
	[display_order] ASC,
	[upload_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blogs]') AND name = N'by_id')
CREATE NONCLUSTERED INDEX [by_id] ON [dbo].[blogs]
(
	[id] ASC
)
INCLUDE([at_member_id],[title],[hidden]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[entry_comments]') AND name = N'by_at_member_id')
CREATE NONCLUSTERED INDEX [by_at_member_id] ON [dbo].[entry_comments]
(
	[at_member_id] ASC,
	[hidden] ASC,
	[display_at] ASC
)
INCLUDE([blog_entry_id],[content]) 
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[entry_votes]') AND name = N'by_at_member_id')
CREATE NONCLUSTERED INDEX [by_at_member_id] ON [dbo].[entry_votes]
(
	[at_member_id] ASC,
	[blog_entry_id] ASC,
	[vote_at] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[followers]') AND name = N'by_at_member_id')
CREATE NONCLUSTERED INDEX [by_at_member_id] ON [dbo].[followers]
(
	[at_member_id] ASC,
	[follow_at_member_id] ASC,
	[follow_at] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_blog_entry_detail]') AND name = N'IDX_ranking_blog_entry_detail_003')
CREATE NONCLUSTERED INDEX [IDX_ranking_blog_entry_detail_003] ON [dbo].[ranking_blog_entry_detail]
(
	[blog_entry_id] ASC
)
INCLUDE([ranking_blog_entry_id],[point],[rank],[rank_diff],[display_order]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[article_contents]') AND name = N'idx_article_contents_deleted_flag')
CREATE NONCLUSTERED INDEX [idx_article_contents_deleted_flag] ON [dbo].[article_contents]
(
	[article_id] ASC
)
INCLUDE([deleted_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[article_contents]') AND name = N'IDX_article_contents_001')
CREATE NONCLUSTERED INDEX [IDX_article_contents_003] ON [dbo].[article_contents]
(
	[article_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([content]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[article_contents]') AND name = N'IDX_article_contents_002')
CREATE NONCLUSTERED INDEX [IDX_article_contents_002] ON [dbo].[article_contents]
(
	[deleted_flag] ASC
)
INCLUDE([article_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[article_total_rankings]') AND name = N'IDX_TOTAL_RANKING_001')
CREATE NONCLUSTERED INDEX [IDX_TOTAL_RANKING_001] ON [dbo].[article_total_rankings]
(
	[ranking_index] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'IDX_articles_005')
CREATE NONCLUSTERED INDEX [IDX_articles_005] ON [dbo].[articles]
(
	[first_display_at] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles]') AND name = N'index_articles_for_prev_article')
CREATE NONCLUSTERED INDEX [index_articles_for_prev_article] ON [dbo].[articles]
(
	[publisher_id] ASC,
	[writer_id] ASC,
	[draft_flag] ASC,
	[admin_display_flag] ASC,
	[deleted_flag] ASC,
	[id] ASC,
	[display_at] ASC
)
INCLUDE([title]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_bt_categories]') AND name = N'IDX_articles_bt_categories_002')
CREATE NONCLUSTERED INDEX [IDX_articles_bt_categories_002] ON [dbo].[articles_bt_categories]
(
	[article_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_bt_categories]') AND name = N'IDX_articles_bt_categories_delete_flag_bt_category_id')
CREATE NONCLUSTERED INDEX [IDX_articles_bt_categories_delete_flag_bt_category_id] ON [dbo].[articles_bt_categories]
(
	[bt_category_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([article_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_bt_themes]') AND name = N'IDX_articles_bt_themes_001')
CREATE NONCLUSTERED INDEX [IDX_articles_bt_themes_004] ON [dbo].[articles_bt_themes]
(
	[bt_theme_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([article_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_bt_themes]') AND name = N'IDX_articles_bt_themes_002')
CREATE NONCLUSTERED INDEX [IDX_articles_bt_themes_002] ON [dbo].[articles_bt_themes]
(
	[deleted_flag] ASC
)
INCLUDE([article_id],[bt_theme_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_bt_themes]') AND name = N'IDX_articles_bt_themes_003')
CREATE NONCLUSTERED INDEX [IDX_articles_bt_themes_003] ON [dbo].[articles_bt_themes]
(
	[article_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([bt_theme_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_products]') AND name = N'IDX_articles_products_002')
CREATE NONCLUSTERED INDEX [IDX_articles_products_002] ON [dbo].[articles_products]
(
	[product_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_products]') AND name = N'IDX_articles_products_003')
CREATE NONCLUSTERED INDEX [IDX_articles_products_003] ON [dbo].[articles_products]
(
	[article_id] ASC,
	[product_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_products]') AND name = N'IDX_articles_products_004')
CREATE NONCLUSTERED INDEX [IDX_articles_products_004] ON [dbo].[articles_products]
(
	[deleted_flag] ASC
)
INCLUDE([article_id],[product_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_tags]') AND name = N'IDX_articles_tags_002')
CREATE NONCLUSTERED INDEX [IDX_articles_tags_002] ON [dbo].[articles_tags]
(
	[tag_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([article_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_uploads]') AND name = N'IDX_articles_uploads_002')
CREATE NONCLUSTERED INDEX [IDX_articles_uploads_002] ON [dbo].[articles_uploads]
(
	[upload_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[articles_views]') AND name = N'IDX_articles_views_001')
CREATE NONCLUSTERED INDEX [IDX_articles_views_002] ON [dbo].[articles_views]
(
	[article_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_blog_actions]') AND name = N'IDX_bb_blog_actions_001')
CREATE NONCLUSTERED INDEX [IDX_bb_blog_actions_001] ON [dbo].[bb_blog_actions]
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_blog_contract_brands]') AND name = N'idx_bb_blog_contract_brands_brand_id')
CREATE NONCLUSTERED INDEX [idx_bb_blog_contract_brands_brand_id] ON [dbo].[bb_blog_contract_brands]
(
	[brand_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_blog_contract_pros]') AND name = N'IDX_bb_blog_contract_pros_001')
CREATE NONCLUSTERED INDEX [IDX_bb_blog_contract_pros_001] ON [dbo].[bb_blog_contract_pros]
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_blog_contract_pros]') AND name = N'bb_blog_contract_pros_pro_contract_id_index')
CREATE NONCLUSTERED INDEX [bb_blog_contract_pros_pro_contract_id_index] ON [dbo].[bb_blog_contract_pros]
(
	[pro_contract_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_import_image_logs]') AND name = N'IDX_bb_import_image_logs_001')
CREATE NONCLUSTERED INDEX [IDX_bb_import_image_logs_001] ON [dbo].[bb_import_image_logs]
(
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries]') AND name = N'IDX_blog_entries_005')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_005] ON [dbo].[blog_entries]
(
	[id] ASC,
	[deleted_flag] ASC
)
INCLUDE([updated_at],[deleted_at]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[blog_entries_products]') AND name = N'IDX_blog_entries_products_001')
CREATE NONCLUSTERED INDEX [IDX_blog_entries_products_001] ON [dbo].[blog_entries_products]
(
	[product_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([blog_entry_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bt_themes_follows]') AND name = N'nix_bt_themes_follows_bt_theme_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_bt_themes_follows_bt_theme_id_deleted_flag] ON [dbo].[bt_themes_follows]
(
	[bt_theme_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[followers]') AND name = N'IDX_followers_002')
CREATE NONCLUSTERED INDEX [IDX_followers_002] ON [dbo].[followers]
(
	[follow_at_member_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[followers]') AND name = N'IDX_followers_003')
CREATE NONCLUSTERED INDEX [IDX_followers_003] ON [dbo].[followers]
(
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[publishers]') AND name = N'IDX_publishers_001')
CREATE NONCLUSTERED INDEX [IDX_publishers_003] ON [dbo].[publishers]
(
	[relation_type] ASC,
	[deleted_flag] ASC
)
INCLUDE([relation_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ranking_writer_detail]') AND name = N'IDX_ranking_writer_detail_002')
CREATE NONCLUSTERED INDEX [IDX_ranking_writer_detail_002] ON [dbo].[ranking_writer_detail]
(
	[at_member_id] ASC
)
INCLUDE([ranking_writer_id],[point],[rank],[rank_diff],[display_order]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writer_event_logs]') AND name = N'nix_writer_event_logs_writer_id_event_type_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_writer_event_logs_writer_id_event_type_deleted_flag] ON [dbo].[writer_event_logs]
(
	[writer_id] ASC,
	[event_type] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writers_follows]') AND name = N'IDX_writers_follows_002')
CREATE NONCLUSTERED INDEX [IDX_writers_follows_002] ON [dbo].[writers_follows]
(
	[follow_writer_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writers_likes]') AND name = N'nix_writers_likes_writer_id_article_id_deleted_flag')
CREATE NONCLUSTERED INDEX [nix_writers_likes_writer_id_article_id_deleted_flag] ON [dbo].[writers_likes]
(
	[writer_id] ASC,
	[article_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[writer_notification_settings]') AND name = N'IDX_writer_notification_settings_001')
CREATE NONCLUSTERED INDEX [IDX_writer_notification_settings_002] ON [dbo].[writer_notification_settings]
(
	[writer_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
