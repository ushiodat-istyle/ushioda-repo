USE [point_program]
GO
SET ARITHABORT ON
SET CONCAT_NULL_YIELDS_NULL ON
SET QUOTED_IDENTIFIER ON
SET ANSI_NULLS ON
SET ANSI_PADDING ON
SET ANSI_WARNINGS ON
SET NUMERIC_ROUNDABORT OFF
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_omikuji_at_members_summary]') AND name = N'PK_view_omikuji_at_members_summary')
CREATE UNIQUE CLUSTERED INDEX [PK_view_omikuji_at_members_summary] ON [dbo].[view_omikuji_at_members_summary]
(
	[point_master_id] ASC,
	[exec_year] ASC,
	[exec_month] ASC,
	[point_master_detail_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
IF NOT EXISTS (SELECT * FROM sys.views WHERE object_id = OBJECT_ID(N'[dbo].[view_slots_at_members_summary]'))
EXEC dbo.sp_executesql @statement = N'


CREATE VIEW [dbo].[view_slots_at_members_summary]
    WITH SCHEMABINDING
AS
SELECT 
	 point_master_id
	,YEAR(exec_date) exec_year
	,MONTH(exec_date) exec_month
	,point_master_detail_id 
	,COUNT_BIG(*) total_count
	,SUM(earn_coin) total_coin
FROM [dbo].[slots_at_members] 
WHERE 
	point_master_detail_id IS NOT NULL
AND
	deleted_flag = 0
GROUP BY 
	 point_master_id 
	,YEAR(exec_date) 
	,MONTH(exec_date) 
	,point_master_detail_id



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
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[view_slots_at_members_summary]') AND name = N'PK_view_slots_at_members_summary')
CREATE UNIQUE CLUSTERED INDEX [PK_view_slots_at_members_summary] ON [dbo].[view_slots_at_members_summary]
(
	[point_master_id] ASC,
	[exec_year] ASC,
	[exec_month] ASC,
	[point_master_detail_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[ad_commodities]') AND name = N'IDX_ad_commodities_001')
CREATE NONCLUSTERED INDEX [IDX_ad_commodities_001] ON [dbo].[ad_commodities]
(
	[ad_commodity_id] ASC,
	[ad_company_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[af_click_is_members]') AND name = N'IDX_af_click_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_af_click_is_members_001] ON [dbo].[af_click_is_members]
(
	[istyle_id] ASC,
	[ad_id] ASC,
	[ad_company_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[af_data_is_members]') AND name = N'IDX_af_data_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_af_data_is_members_001] ON [dbo].[af_data_is_members]
(
	[proc_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[af_data_is_members]') AND name = N'IDX_af_data_is_members_002')
CREATE NONCLUSTERED INDEX [IDX_af_data_is_members_002] ON [dbo].[af_data_is_members]
(
	[point] ASC,
	[ad_company_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[af_data_is_members]') AND name = N'IDX_af_data_is_members_003')
CREATE NONCLUSTERED INDEX [IDX_af_data_is_members_003] ON [dbo].[af_data_is_members]
(
	[istyle_id] ASC,
	[ad_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[article_is_members]') AND name = N'IDX_article_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_article_is_members_001] ON [dbo].[article_is_members]
(
	[article_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[article_is_members]') AND name = N'IDX_article_is_members_002')
CREATE NONCLUSTERED INDEX [IDX_article_is_members_002] ON [dbo].[article_is_members]
(
	[article_id] ASC,
	[is_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[article_sections]') AND name = N'IDX_article_sections_001')
CREATE NONCLUSTERED INDEX [IDX_article_sections_001] ON [dbo].[article_sections]
(
	[article_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[contents_frames]') AND name = N'IDX_contents_frames_001')
CREATE NONCLUSTERED INDEX [IDX_contents_frames_001] ON [dbo].[contents_frames]
(
	[display_date_from] ASC,
	[display_date_to] ASC,
	[display_flag] ASC,
	[top_display_flag] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[coupon_campaign_page]') AND name = N'IDX_coupon_campaign_page_001')
CREATE NONCLUSTERED INDEX [IDX_coupon_campaign_page_001] ON [dbo].[coupon_campaign_page]
(
	[coupon_campaign_id] ASC,
	[display_date_from] ASC,
	[display_date_to] ASC,
	[display_flag] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[diagnose_is_members]') AND name = N'index_diagnose_is_members_001')
CREATE NONCLUSTERED INDEX [index_diagnose_is_members_001] ON [dbo].[diagnose_is_members]
(
	[diagnose_id] ASC,
	[istyle_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[enquete_is_members]') AND name = N'IDX_enquete_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_enquete_is_members_001] ON [dbo].[enquete_is_members]
(
	[enquete_id] ASC,
	[question_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[enquete_is_members]') AND name = N'IDX_question_is_members_002')
CREATE NONCLUSTERED INDEX [IDX_question_is_members_002] ON [dbo].[enquete_is_members]
(
	[enquete_id] ASC,
	[is_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[enquete_questions]') AND name = N'IDX_enquete_questions_001')
CREATE NONCLUSTERED INDEX [IDX_enquete_questions_001] ON [dbo].[enquete_questions]
(
	[enquete_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[fb_click_is_members]') AND name = N'IDX_fb_click_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_fb_click_is_members_001] ON [dbo].[fb_click_is_members]
(
	[istyle_id] ASC,
	[like_url] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[game_group_masters]') AND name = N'IDX_game_group_masters_001')
CREATE NONCLUSTERED INDEX [IDX_game_group_masters_001] ON [dbo].[game_group_masters]
(
	[group_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gamecomp_at_members]') AND name = N'IDX_gamecomp_at_members_001')
CREATE NONCLUSTERED INDEX [IDX_gamecomp_at_members_001] ON [dbo].[gamecomp_at_members]
(
	[point_gadget_masters_id] ASC,
	[at_member_id] ASC,
	[exec_date] ASC,
	[deleted_flag] ASC
)
INCLUDE([id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gamepark_at_members]') AND name = N'<Name of Missing Index, sysname,>')
CREATE NONCLUSTERED INDEX [<Name of Missing Index, sysname,>] ON [dbo].[gamepark_at_members]
(
	[game_id] ASC,
	[deleted_flag] ASC,
	[exec_date] ASC,
	[distribute_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gamepark_at_members]') AND name = N'IDX_gamepark_at_members_001')
CREATE NONCLUSTERED INDEX [IDX_gamepark_at_members_001] ON [dbo].[gamepark_at_members]
(
	[prize_id] ASC,
	[play_date] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gamepark_at_members]') AND name = N'IDX_gamepark_at_members_002')
CREATE NONCLUSTERED INDEX [IDX_gamepark_at_members_002] ON [dbo].[gamepark_at_members]
(
	[play_date] ASC,
	[game_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gamepark_at_members]') AND name = N'IDX_gamepark_at_members_02')
CREATE NONCLUSTERED INDEX [IDX_gamepark_at_members_02] ON [dbo].[gamepark_at_members]
(
	[game_id] ASC,
	[at_member_id] ASC,
	[deleted_flag] ASC,
	[play_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gamepark_complete_banners]') AND name = N'IDX_gamepark_complete_banners_001')
CREATE NONCLUSTERED INDEX [IDX_gamepark_complete_banners_001] ON [dbo].[gamepark_complete_banners]
(
	[game_id] ASC,
	[display_date_from] ASC,
	[display_date_to] ASC,
	[display_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gamepark_customer_distribute_rules]') AND name = N'IDX_gamepark_customer_distribute_rules_001')
CREATE NONCLUSTERED INDEX [IDX_gamepark_customer_distribute_rules_001] ON [dbo].[gamepark_customer_distribute_rules]
(
	[game_id] ASC,
	[redirect_start_at] ASC,
	[redirect_end_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gmo_enquetes_history]') AND name = N'IDX_gmo_enquetes_history_001')
CREATE NONCLUSTERED INDEX [IDX_gmo_enquetes_history_001] ON [dbo].[gmo_enquetes_history]
(
	[member_id] ASC,
	[survey_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gmo_is_members]') AND name = N'IDX_gmo_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_gmo_is_members_001] ON [dbo].[gmo_is_members]
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[login_bonus]') AND name = N'IDX_login_bonus_001')
CREATE NONCLUSTERED INDEX [IDX_login_bonus_001] ON [dbo].[login_bonus]
(
	[istyle_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[main_banners]') AND name = N'IDX_main_banners_001')
CREATE NONCLUSTERED INDEX [IDX_main_banners_001] ON [dbo].[main_banners]
(
	[point_site_type] ASC,
	[display_type] ASC,
	[link_type] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[main_banners]') AND name = N'IDX_main_banners_002')
CREATE NONCLUSTERED INDEX [IDX_main_banners_002] ON [dbo].[main_banners]
(
	[display_date_from] ASC,
	[display_date_to] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[omikuji_at_members]') AND name = N'IDX_omikuji_at_members_001')
CREATE NONCLUSTERED INDEX [IDX_omikuji_at_members_001] ON [dbo].[omikuji_at_members]
(
	[at_member_id] ASC
)
INCLUDE([point_master_id],[exec_date],[earn_coin],[point_master_detail_id],[coin_receipt_flag],[prize_creative_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[omikuji_at_members]') AND name = N'IDX_omikuji_at_members_002')
CREATE NONCLUSTERED INDEX [IDX_omikuji_at_members_002] ON [dbo].[omikuji_at_members]
(
	[point_master_id] ASC,
	[at_member_id] ASC,
	[exec_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[omikuji_at_members]') AND name = N'IDX_omikuji_at_members_003')
CREATE NONCLUSTERED INDEX [IDX_omikuji_at_members_003] ON [dbo].[omikuji_at_members]
(
	[deleted_flag] ASC,
	[point_master_detail_id] ASC
)
INCLUDE([point_master_id],[exec_date],[earn_coin]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[omikuji_at_members]') AND name = N'IDX_omikuji_at_members_004')
CREATE NONCLUSTERED INDEX [IDX_omikuji_at_members_004] ON [dbo].[omikuji_at_members]
(
	[exec_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[omikuji_creative_display_histories]') AND name = N'IDX_omikuji_creative_display_histories_001')
CREATE NONCLUSTERED INDEX [IDX_omikuji_creative_display_histories_001] ON [dbo].[omikuji_creative_display_histories]
(
	[history_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[otokuapp_client_ids]') AND name = N'IDX_otokuapp_client_ids_001')
CREATE NONCLUSTERED INDEX [IDX_otokuapp_client_ids_001] ON [dbo].[otokuapp_client_ids]
(
	[uuid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[otokuapp_client_ids]') AND name = N'IDX_otokuapp_client_ids_002')
CREATE NONCLUSTERED INDEX [IDX_otokuapp_client_ids_002] ON [dbo].[otokuapp_client_ids]
(
	[client_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[otokuapp_mainte_schedule]') AND name = N'IDX_otokuapp_mainte_schedule_001')
CREATE NONCLUSTERED INDEX [IDX_otokuapp_mainte_schedule_001] ON [dbo].[otokuapp_mainte_schedule]
(
	[start_time] ASC,
	[end_time] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[otokuapp_manual_push]') AND name = N'IDX_otokuapp_manual_push_001')
CREATE NONCLUSTERED INDEX [IDX_otokuapp_manual_push_001] ON [dbo].[otokuapp_manual_push]
(
	[push_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[otokuapp_pre_registrations]') AND name = N'IDX_otokuapp_pre_registrations_001')
CREATE NONCLUSTERED INDEX [IDX_otokuapp_pre_registrations_001] ON [dbo].[otokuapp_pre_registrations]
(
	[pre_register_code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[otokuapp_push_reg]') AND name = N'IDX_otokuapp_push_reg_001')
CREATE NONCLUSTERED INDEX [IDX_otokuapp_push_reg_001] ON [dbo].[otokuapp_push_reg]
(
	[istyle_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[otokuapp_push_reg]') AND name = N'IDX_otokuapp_push_reg_002')
CREATE NONCLUSTERED INDEX [IDX_otokuapp_push_reg_002] ON [dbo].[otokuapp_push_reg]
(
	[reg_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[otokuapp_push_result]') AND name = N'IDX_otokuapp_push_result_001')
CREATE NONCLUSTERED INDEX [IDX_otokuapp_push_result_001] ON [dbo].[otokuapp_push_result]
(
	[push_id] ASC,
	[push_time] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[pickup]') AND name = N'IDX_pickup_001')
CREATE NONCLUSTERED INDEX [IDX_pickup_001] ON [dbo].[pickup]
(
	[display_date_from] ASC,
	[display_date_to] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[point_campaign_master_details]') AND name = N'UQ_point_campaign_master_details')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_point_campaign_master_details] ON [dbo].[point_campaign_master_details]
(
	[campaign_master_id] ASC,
	[member_status] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[point_campaign_masters]') AND name = N'UQ_point_campaign_masters')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_point_campaign_masters] ON [dbo].[point_campaign_masters]
(
	[point_master_id] ASC,
	[point_site_type] ASC,
	[display_date_from] ASC,
	[display_date_to] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[point_master_detail_points]') AND name = N'UQ_point_master_detail_points')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_point_master_detail_points] ON [dbo].[point_master_detail_points]
(
	[point_master_detail_id] ASC,
	[member_status] ASC,
	[started_at] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[point_master_details]') AND name = N'UQ_point_master_details')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_point_master_details] ON [dbo].[point_master_details]
(
	[point_master_id] ASC,
	[point_master_detail_code] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[point_masters]') AND name = N'UQ_point_masters')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_point_masters] ON [dbo].[point_masters]
(
	[point_master_code] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'IDX_present_subscribes_001')
CREATE NONCLUSTERED INDEX [IDX_present_subscribes_001] ON [dbo].[present_subscribes]
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([present_id],[elect_flag],[units]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'IDX_present_subscribes_002')
CREATE NONCLUSTERED INDEX [IDX_present_subscribes_002] ON [dbo].[present_subscribes]
(
	[present_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'IDX_present_subscribes_003')
CREATE NONCLUSTERED INDEX [IDX_present_subscribes_003] ON [dbo].[present_subscribes]
(
	[present_id] ASC
)
INCLUDE([at_member_id],[elect_flag]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[present_subscribes]') AND name = N'UK_present_subscribes_001')
CREATE UNIQUE NONCLUSTERED INDEX [UK_present_subscribes_001] ON [dbo].[present_subscribes]
(
	[present_id] ASC,
	[at_member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[qualify_play_log]') AND name = N'IDX_qualify_play_log_001')
CREATE NONCLUSTERED INDEX [IDX_qualify_play_log_001] ON [dbo].[qualify_play_log]
(
	[istyle_id] ASC,
	[log_time] ASC,
	[log_type] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[qualify_play_log]') AND name = N'IDX_qualify_play_log_002')
CREATE NONCLUSTERED INDEX [IDX_qualify_play_log_002] ON [dbo].[qualify_play_log]
(
	[log_type] ASC
)
INCLUDE([istyle_id],[log_time],[set_id],[question_no]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[qualify_score]') AND name = N'IDX_qualify_score_001')
CREATE NONCLUSTERED INDEX [IDX_qualify_score_001] ON [dbo].[qualify_score]
(
	[istyle_id] ASC,
	[clear_date] ASC,
	[set_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[realworld_enquetes_is_members]') AND name = N'IDX_realworld_enquetes_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_realworld_enquetes_is_members_001] ON [dbo].[realworld_enquetes_is_members]
(
	[user_id] ASC,
	[survey_id] ASC,
	[survey_name] ASC,
	[answer_date] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sansan_member_file]') AND name = N'IDX_sansan_member_file_001')
CREATE NONCLUSTERED INDEX [IDX_sansan_member_file_001] ON [dbo].[sansan_member_file]
(
	[file_date] ASC,
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[shop_research_checkin_histories]') AND name = N'IDX_shop_research_checkin_histories_001')
CREATE NONCLUSTERED INDEX [IDX_shop_research_checkin_histories_001] ON [dbo].[shop_research_checkin_histories]
(
	[shop_research_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[shop_research_checkin_histories]') AND name = N'IDX_shop_research_checkin_histories_002')
CREATE NONCLUSTERED INDEX [IDX_shop_research_checkin_histories_002] ON [dbo].[shop_research_checkin_histories]
(
	[istyle_id] ASC,
	[checkin_status] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[slot_creative_click_histories]') AND name = N'IDX_slot_creative_click_histories_001')
CREATE NONCLUSTERED INDEX [IDX_slot_creative_click_histories_001] ON [dbo].[slot_creative_click_histories]
(
	[history_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[slots_at_members]') AND name = N'IDX_slots_at_members_001')
CREATE NONCLUSTERED INDEX [IDX_slots_at_members_001] ON [dbo].[slots_at_members]
(
	[at_member_id] ASC
)
INCLUDE([point_master_id],[exec_date],[earn_coin],[point_master_detail_id],[coin_receipt_flag],[prize_creative_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[slots_at_members]') AND name = N'IDX_slots_at_members_002')
CREATE NONCLUSTERED INDEX [IDX_slots_at_members_002] ON [dbo].[slots_at_members]
(
	[deleted_flag] ASC,
	[point_master_detail_id] ASC
)
INCLUDE([point_master_id],[exec_date],[earn_coin]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[slots_at_members]') AND name = N'IDX_slots_at_members_003')
CREATE NONCLUSTERED INDEX [IDX_slots_at_members_003] ON [dbo].[slots_at_members]
(
	[at_member_id] ASC,
	[exec_date] ASC,
	[point_master_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[slots_at_members]') AND name = N'IDX_slots_at_members_004')
CREATE NONCLUSTERED INDEX [IDX_slots_at_members_004] ON [dbo].[slots_at_members]
(
	[exec_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[stamp_cards_at_members]') AND name = N'IDX_stamp_cards_at_members_001')
CREATE NONCLUSTERED INDEX [IDX_stamp_cards_at_members_001] ON [dbo].[stamp_cards_at_members]
(
	[earn_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sugoroku_af_is_members]') AND name = N'IDX_sugoroku_af_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_sugoroku_af_is_members_001] ON [dbo].[sugoroku_af_is_members]
(
	[approval_at] ASC,
	[ad_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sugoroku_af_is_members]') AND name = N'IDX_sugoroku_af_is_members_002')
CREATE NONCLUSTERED INDEX [IDX_sugoroku_af_is_members_002] ON [dbo].[sugoroku_af_is_members]
(
	[session_id] ASC,
	[is_member_id] ASC,
	[point] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sugoroku_game_is_members]') AND name = N'IDX_sugoroku_game_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_sugoroku_game_is_members_001] ON [dbo].[sugoroku_game_is_members]
(
	[exec_date] ASC,
	[point_site_type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sugoroku_game_is_members]') AND name = N'IDX_sugoroku_game_is_members_002')
CREATE NONCLUSTERED INDEX [IDX_sugoroku_game_is_members_002] ON [dbo].[sugoroku_game_is_members]
(
	[is_member_id] ASC,
	[exec_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[tieup_redirect_stop_lists]') AND name = N'IDX_tieup_redirect_stop_lists_001')
CREATE NONCLUSTERED INDEX [IDX_tieup_redirect_stop_lists_001] ON [dbo].[tieup_redirect_stop_lists]
(
	[tieup_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[coupon]') AND name = N'IDX_coupon_001')
CREATE NONCLUSTERED INDEX [IDX_coupon_001] ON [dbo].[coupon]
(
	[coupon_campaign_id] ASC,
	[get_date_from] ASC,
	[get_date_to] ASC,
	[disp_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[coupon]') AND name = N'IDX_coupon_002')
CREATE NONCLUSTERED INDEX [IDX_coupon_002] ON [dbo].[coupon]
(
	[use_date_from] ASC,
	[use_date_to] ASC,
	[disp_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[coupon]') AND name = N'IDX_coupon_003')
CREATE NONCLUSTERED INDEX [IDX_coupon_003] ON [dbo].[coupon]
(
	[use_date_to] ASC,
	[disp_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[coupon_area_code_big]') AND name = N'IDX_coupon_area_code_big_001')
CREATE NONCLUSTERED INDEX [IDX_coupon_area_code_big_001] ON [dbo].[coupon_area_code_big]
(
	[coupon_campaign_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[coupon_area_code_middle]') AND name = N'IDX_coupon_area_code_middle_001')
CREATE NONCLUSTERED INDEX [IDX_coupon_area_code_middle_001] ON [dbo].[coupon_area_code_middle]
(
	[area_code_big] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[coupon_area_code_small]') AND name = N'IDX_coupon_area_code_small_001')
CREATE NONCLUSTERED INDEX [IDX_coupon_area_code_small_001] ON [dbo].[coupon_area_code_small]
(
	[area_code_middle] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[coupon_campaign_page]') AND name = N'IDX_coupon_campaign_page_001')
CREATE NONCLUSTERED INDEX [IDX_coupon_campaign_page_002] ON [dbo].[coupon_campaign_page]
(
	[display_date_from] ASC,
	[display_date_to] ASC,
	[coupon_campaign_id] ASC,
	[display_flag] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[coupon_member_rel]') AND name = N'IDX_coupon_member_rel_001')
CREATE NONCLUSTERED INDEX [IDX_coupon_member_rel_001] ON [dbo].[coupon_member_rel]
(
	[user_id] ASC,
	[coupon_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[coupon_store]') AND name = N'IDX_coupon_store_001')
CREATE NONCLUSTERED INDEX [IDX_coupon_store_001] ON [dbo].[coupon_store]
(
	[coupon_id] ASC,
	[area_code_big] ASC,
	[area_code_middle] ASC,
	[area_code_small] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[cpn_click_is_members]') AND name = N'IDX_cpn_click_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_cpn_click_is_members_001] ON [dbo].[cpn_click_is_members]
(
	[cpn_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[expire_point]') AND name = N'IDX_expire_point_001')
CREATE NONCLUSTERED INDEX [IDX_expire_point_001] ON [dbo].[expire_point]
(
	[istyle_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gamecomp_at_members]') AND name = N'IDX_gamecomp_at_members_001')
CREATE NONCLUSTERED INDEX [IDX_gamecomp_at_members_003] ON [dbo].[gamecomp_at_members]
(
	[point_gadget_masters_id] ASC,
	[at_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gamecomp_at_members]') AND name = N'IDX_gamecomp_at_members_002')
CREATE NONCLUSTERED INDEX [IDX_gamecomp_at_members_002] ON [dbo].[gamecomp_at_members]
(
	[at_member_id] ASC,
	[exec_date] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[omikuji_at_members]') AND name = N'IDX_omikuji_at_members_001')
CREATE NONCLUSTERED INDEX [IDX_omikuji_at_members_005] ON [dbo].[omikuji_at_members]
(
	[point_master_detail_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([point_master_id],[exec_date],[earn_coin]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[qualify_play_log]') AND name = N'IDX_qualify_play_log')
CREATE NONCLUSTERED INDEX [IDX_qualify_play_log] ON [dbo].[qualify_play_log]
(
	[istyle_id] ASC,
	[log_type] ASC,
	[set_id] ASC,
	[id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[qualify_play_log]') AND name = N'IDX_qualify_play_log_002')
CREATE NONCLUSTERED INDEX [IDX_qualify_play_log_003] ON [dbo].[qualify_play_log]
(
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reado_game_batch_is_members]') AND name = N'IDX_reado_game_batch_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_reado_game_batch_is_members_001] ON [dbo].[reado_game_batch_is_members]
(
	[user_id] ASC,
	[grant_date] ASC,
	[game_type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[reado_game_is_members]') AND name = N'IDX_reado_game_is_members_001')
CREATE NONCLUSTERED INDEX [IDX_reado_game_is_members_001] ON [dbo].[reado_game_is_members]
(
	[user_id] ASC,
	[point] ASC,
	[game_type] ASC,
	[grant_timestamp] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[shop_research_master]') AND name = N'IDX_shop_research_master_001')
CREATE NONCLUSTERED INDEX [IDX_shop_research_master_001] ON [dbo].[shop_research_master]
(
	[name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[shop_research_master]') AND name = N'IDX_shop_research_master_002')
CREATE NONCLUSTERED INDEX [IDX_shop_research_master_002] ON [dbo].[shop_research_master]
(
	[display_date_from] ASC,
	[display_date_to] ASC,
	[activated_at] ASC,
	[expire_at] ASC,
	[display_finish_flag] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[slots_at_members]') AND name = N'IDX_slots_at_members_001')
CREATE NONCLUSTERED INDEX [IDX_slots_at_members_006] ON [dbo].[slots_at_members]
(
	[point_master_detail_id] ASC,
	[deleted_flag] ASC
)
INCLUDE([point_master_id],[exec_date],[earn_coin]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_coupon_result]') AND name = N'IDX_temp_coupon_result_001')
CREATE NONCLUSTERED INDEX [IDX_temp_coupon_result_001] ON [dbo].[temp_coupon_result]
(
	[istyle_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_member]') AND name = N'IDX_temp_member_001')
CREATE NONCLUSTERED INDEX [IDX_temp_member_001] ON [dbo].[temp_member]
(
	[istyle_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_member]') AND name = N'IDX_temp_member_002')
CREATE NONCLUSTERED INDEX [IDX_temp_member_002] ON [dbo].[temp_member]
(
	[member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_member_all]') AND name = N'IDX_temp_member_all_001')
CREATE NONCLUSTERED INDEX [IDX_temp_member_all_001] ON [dbo].[temp_member_all]
(
	[istyle_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_member_all]') AND name = N'IDX_temp_member_all_002')
CREATE NONCLUSTERED INDEX [IDX_temp_member_all_002] ON [dbo].[temp_member_all]
(
	[member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_target_coupons_1]') AND name = N'IDX_target_coupons_1_001')
CREATE NONCLUSTERED INDEX [IDX_target_coupons_1_001] ON [dbo].[temp_target_coupons_1]
(
	[coupon_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_target_coupons_1]') AND name = N'IDX_target_coupons_1_002')
CREATE NONCLUSTERED INDEX [IDX_target_coupons_1_002] ON [dbo].[temp_target_coupons_1]
(
	[valid_from_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_target_coupons_1]') AND name = N'IDX_target_coupons_1_003')
CREATE NONCLUSTERED INDEX [IDX_target_coupons_1_003] ON [dbo].[temp_target_coupons_1]
(
	[valid_to_date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_uniq_member]') AND name = N'IDX_temp_uniq_member_001')
CREATE NONCLUSTERED INDEX [IDX_temp_uniq_member_001] ON [dbo].[temp_uniq_member]
(
	[istyle_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_uniq_member]') AND name = N'IDX_temp_uniq_member_002')
CREATE NONCLUSTERED INDEX [IDX_temp_uniq_member_002] ON [dbo].[temp_uniq_member]
(
	[member_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_user_coupons_1]') AND name = N'IDX_user_coupons_1_001')
CREATE NONCLUSTERED INDEX [IDX_user_coupons_1_001] ON [dbo].[temp_user_coupons_1]
(
	[istyle_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_user_coupons_2]') AND name = N'IDX_user_coupons_2_001')
CREATE NONCLUSTERED INDEX [IDX_user_coupons_2_001] ON [dbo].[temp_user_coupons_2]
(
	[istyle_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[temp_user_coupons_all]') AND name = N'IDX_user_coupons_all_001')
CREATE NONCLUSTERED INDEX [IDX_user_coupons_all_001] ON [dbo].[temp_user_coupons_all]
(
	[istyle_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[shop_research_master]') AND name = N'IDX_shop_research_master_003')
CREATE NONCLUSTERED INDEX [IDX_shop_research_master_003] ON [dbo].[shop_research_master]
(
	[id] ASC,
	[lat] ASC,
	[lon] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[gamepark_at_members]') AND name = N'IDX_gamepark_at_members_01')
CREATE NONCLUSTERED INDEX [IDX_gamepark_at_members_01] ON [dbo].[gamepark_at_members]
(
	[deleted_flag] ASC,
	[play_date] ASC,
	[prize_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[slots_at_members]') AND name = N'IDX_slots_at_members_001')
CREATE NONCLUSTERED INDEX [IDX_slots_at_members_005] ON [dbo].[slots_at_members]
(
	[deleted_flag] ASC,
	[point_master_detail_id] ASC
)
INCLUDE([point_master_id],[exec_date],[earn_coin]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
