USE [wisdom]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[anonymous_answers]') AND name = N'anonymous_answers_answer_id_visitor_index')
CREATE NONCLUSTERED INDEX [anonymous_answers_answer_id_visitor_index] ON [dbo].[anonymous_answers]
(
	[answer_id] ASC,
	[visitor] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_archives]') AND name = N'answer_archives_answer_id_uindex')
CREATE UNIQUE NONCLUSTERED INDEX [answer_archives_answer_id_uindex] ON [dbo].[answer_archives]
(
	[answer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_experiences]') AND name = N'ANSWER_EXP_IDX_2')
CREATE NONCLUSTERED INDEX [ANSWER_EXP_IDX_2] ON [dbo].[answer_experiences]
(
	[answer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_storages]') AND name = N'answer_storages_storage_id_answer_id_display_order_uindex')
CREATE UNIQUE NONCLUSTERED INDEX [answer_storages_storage_id_answer_id_display_order_uindex] ON [dbo].[answer_storages]
(
	[storage_id] ASC,
	[answer_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_tags]') AND name = N'ANSWER_TAG_IDX')
CREATE UNIQUE NONCLUSTERED INDEX [ANSWER_TAG_IDX] ON [dbo].[answer_tags]
(
	[answer_id] ASC,
	[tag_id] ASC,
	[display_order] ASC,
	[visibility] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answers]') AND name = N'answers_answer_id_question_id_index')
CREATE NONCLUSTERED INDEX [answers_answer_id_question_id_index] ON [dbo].[answers]
(
	[answer_id] ASC,
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answers]') AND name = N'answers_question_id_answer_id')
CREATE NONCLUSTERED INDEX [answers_question_id_answer_id] ON [dbo].[answers]
(
	[question_id] ASC,
	[answer_id] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_answer_drafts]') AND name = N'UQ_bb_answer_drafts')
CREATE UNIQUE NONCLUSTERED INDEX [UQ_bb_answer_drafts] ON [dbo].[bb_answer_drafts]
(
	[question_id] ASC,
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_answer_labels]') AND name = N'c_answer_labels_answer_id_author_id_index')
CREATE NONCLUSTERED INDEX [c_answer_labels_answer_id_author_id_index] ON [dbo].[c_answer_labels]
(
	[answer_id] ASC,
	[author_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_answer_states]') AND name = N'c_answer_state_answer_id_is_anonymous_index')
CREATE NONCLUSTERED INDEX [c_answer_state_answer_id_is_anonymous_index] ON [dbo].[c_answer_states]
(
	[answer_id] ASC,
	[is_anonymous] ASC,
	[is_rankable] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_brand_answer_articles]') AND name = N'ANSWER_ARTICLE_IDX')
CREATE NONCLUSTERED INDEX [ANSWER_ARTICLE_IDX] ON [dbo].[c_brand_answer_articles]
(
	[brand_id] ASC,
	[user_id] ASC,
	[answer_id] ASC,
	[c_brand_article_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_brand_articles]') AND name = N'ARTICLE_INDEX')
CREATE NONCLUSTERED INDEX [ARTICLE_INDEX] ON [dbo].[c_brand_articles]
(
	[c_brand_article_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_brand_question_articles]') AND name = N'QUESTION_ARTICLE_IDX')
CREATE NONCLUSTERED INDEX [QUESTION_ARTICLE_IDX] ON [dbo].[c_brand_question_articles]
(
	[brand_id] ASC,
	[user_id] ASC,
	[question_id] ASC,
	[c_brand_article_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_points]') AND name = N'c_points_point_user_id_index')
CREATE NONCLUSTERED INDEX [c_points_point_user_id_index] ON [dbo].[c_points]
(
	[point] ASC,
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_categories]') AND name = N'c_question_categories_question_id_category_id_index')
CREATE NONCLUSTERED INDEX [c_question_categories_question_id_category_id_index] ON [dbo].[c_question_categories]
(
	[question_id] ASC,
	[category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_rank_archives]') AND name = N'c_question_rank_archives_question_id_c_question_rank_archive_id_index')
CREATE NONCLUSTERED INDEX [c_question_rank_archives_question_id_c_question_rank_archive_id_index] ON [dbo].[c_question_rank_archives]
(
	[question_id] ASC,
	[c_question_rank_archive_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_rank_categories]') AND name = N'c_question_rank_categories_aggregate_at_score_index')
CREATE NONCLUSTERED INDEX [c_question_rank_categories_aggregate_at_score_index] ON [dbo].[c_question_rank_categories]
(
	[aggregate_at] ASC,
	[score] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_ranks]') AND name = N'c_question_ranks_aggregate_at_score_index')
CREATE NONCLUSTERED INDEX [c_question_ranks_aggregate_at_score_index] ON [dbo].[c_question_ranks]
(
	[aggregate_at] ASC,
	[score] DESC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_states]') AND name = N'c_question_states_question_id_is_anonymous_index')
CREATE NONCLUSTERED INDEX [c_question_states_question_id_is_anonymous_index] ON [dbo].[c_question_states]
(
	[question_id] ASC,
	[is_anonymous] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_recommend_questions]') AND name = N'c_recommend_questions_user_id_is_skipped_index')
CREATE NONCLUSTERED INDEX [c_recommend_questions_user_id_is_skipped_index] ON [dbo].[c_recommend_questions]
(
	[user_id] ASC,
	[is_skipped] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_total_points]') AND name = N'c_total_points_updated_at_total_point_index')
CREATE NONCLUSTERED INDEX [c_total_points_updated_at_total_point_index] ON [dbo].[c_total_points]
(
	[updated_at] ASC,
	[total_point] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_videos]') AND name = N'c_videos_c_video_id_type_identifer_index')
CREATE NONCLUSTERED INDEX [c_videos_c_video_id_type_identifer_index] ON [dbo].[c_videos]
(
	[c_video_id] ASC,
	[type] ASC,
	[identifier] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[categories]') AND name = N'categories_category_id_display_order_index')
CREATE NONCLUSTERED INDEX [categories_category_id_display_order_index] ON [dbo].[categories]
(
	[category_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[categories]') AND name = N'categories_category_name_uindex')
CREATE UNIQUE NONCLUSTERED INDEX [categories_category_name_uindex] ON [dbo].[categories]
(
	[category_name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[notification_users]') AND name = N'notification_users_notification_id_user_id_is_read_index')
CREATE NONCLUSTERED INDEX [notification_users_notification_id_user_id_is_read_index] ON [dbo].[notification_users]
(
	[notification_id] ASC,
	[user_id] ASC,
	[is_read] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[notifications]') AND name = N'notifications_closed_at_opened_at_type_index')
CREATE NONCLUSTERED INDEX [notifications_closed_at_opened_at_type_index] ON [dbo].[notifications]
(
	[closed_at] ASC,
	[opened_at] ASC,
	[type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[question_accesses]') AND name = N'count')
CREATE NONCLUSTERED INDEX [count] ON [dbo].[question_accesses]
(
	[count] ASC,
	[date] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[question_archives]') AND name = N'question_archives_question_id_index')
CREATE NONCLUSTERED INDEX [question_archives_question_id_index] ON [dbo].[question_archives]
(
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[question_archives]') AND name = N'question_archives_question_id_question_archive_id_index')
CREATE NONCLUSTERED INDEX [question_archives_question_id_question_archive_id_index] ON [dbo].[question_archives]
(
	[question_id] ASC,
	[question_archive_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[question_experiences]') AND name = N'question_experiences_question_id_index')
CREATE NONCLUSTERED INDEX [question_experiences_question_id_index] ON [dbo].[question_experiences]
(
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[question_storages]') AND name = N'question_storages_question_id_storage_id_display_order_index')
CREATE NONCLUSTERED INDEX [question_storages_question_id_storage_id_display_order_index] ON [dbo].[question_storages]
(
	[question_id] ASC,
	[storage_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[question_tags]') AND name = N'question_tags_question_id_tag_id_display_order_visibility_uindex')
CREATE UNIQUE NONCLUSTERED INDEX [question_tags_question_id_tag_id_display_order_visibility_uindex] ON [dbo].[question_tags]
(
	[question_id] ASC,
	[tag_id] ASC,
	[display_order] ASC,
	[visibility] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[questions]') AND name = N'questions_question_id_user_id')
CREATE NONCLUSTERED INDEX [questions_question_id_user_id] ON [dbo].[questions]
(
	[question_id] DESC,
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sage_answer_experiences]') AND name = N'SAGE_ANSWER_EXP_IDX')
CREATE NONCLUSTERED INDEX [SAGE_ANSWER_EXP_IDX] ON [dbo].[sage_answer_experiences]
(
	[answer_experience_id] ASC,
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[storages]') AND name = N'storages_storage_id_user_id_uindex')
CREATE UNIQUE NONCLUSTERED INDEX [storages_storage_id_user_id_uindex] ON [dbo].[storages]
(
	[storage_id] ASC,
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sub_categories]') AND name = N'sub_categories_category_id_sub_category_id_display_order_index')
CREATE NONCLUSTERED INDEX [sub_categories_category_id_sub_category_id_display_order_index] ON [dbo].[sub_categories]
(
	[category_id] ASC,
	[sub_category_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sub_categories]') AND name = N'sub_categories_category_id_sub_category_name_uindex')
CREATE UNIQUE NONCLUSTERED INDEX [sub_categories_category_id_sub_category_name_uindex] ON [dbo].[sub_categories]
(
	[category_id] ASC,
	[sub_category_name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[then_answers]') AND name = N'IDX_ANSWER_THEN')
CREATE NONCLUSTERED INDEX [IDX_ANSWER_THEN] ON [dbo].[then_answers]
(
	[answer_id] ASC,
	[user_name] ASC,
	[then_age_id] ASC,
	[then_skin_type_id] ASC,
	[then_hair_type_id] ASC,
	[then_hair_volume_id] ASC,
	[then_occupation_id] ASC,
	[then_prefecture_id] ASC,
	[then_age_category_id] ASC,
	[then_generation_id] ASC,
	[then_prefecture_code] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[then_questions]') AND name = N'IDX_QUESTION_THEN')
CREATE NONCLUSTERED INDEX [IDX_QUESTION_THEN] ON [dbo].[then_questions]
(
	[question_id] ASC,
	[user_name] ASC,
	[then_age_id] ASC,
	[then_skin_type_id] ASC,
	[then_hair_type_id] ASC,
	[then_hair_volume_id] ASC,
	[then_occupation_id] ASC,
	[then_prefecture_id] ASC,
	[then_age_category_id] ASC,
	[then_generation_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[user_identifiers]') AND name = N'user_identifiers_identifier_user_type_index')
CREATE NONCLUSTERED INDEX [user_identifiers_identifier_user_type_index] ON [dbo].[user_identifiers]
(
	[identifier] ASC,
	[user_type] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[user_storages]') AND name = N'user_storages_storage_id_upload_id_uindex')
CREATE UNIQUE NONCLUSTERED INDEX [user_storages_storage_id_upload_id_uindex] ON [dbo].[user_storages]
(
	[storage_id] ASC,
	[upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[users]') AND name = N'users_user_id_created_at_index')
CREATE NONCLUSTERED INDEX [users_user_id_created_at_index] ON [dbo].[users]
(
	[user_id] ASC,
	[created_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[vendor_storages]') AND name = N'vendor_storages_storage_id_uindex')
CREATE UNIQUE NONCLUSTERED INDEX [vendor_storages_storage_id_uindex] ON [dbo].[vendor_storages]
(
	[storage_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_archives]') AND name = N'ANSWER_ARCHIVES_IDX')
CREATE NONCLUSTERED INDEX [ANSWER_ARCHIVES_IDX] ON [dbo].[answer_archives]
(
	[answer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_experiences]') AND name = N'ANSWER_EXP_IDX_1')
CREATE NONCLUSTERED INDEX [ANSWER_EXP_IDX_1] ON [dbo].[answer_experiences]
(
	[answer_id] ASC,
	[created_at] ASC,
	[answer_experience_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_replies]') AND name = N'ANSWER_REPLIES_IDX')
CREATE NONCLUSTERED INDEX [ANSWER_REPLIES_IDX] ON [dbo].[answer_replies]
(
	[answer_id] ASC,
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_reply_archives]') AND name = N'index_answer_reply_archives_for_answer_id')
CREATE NONCLUSTERED INDEX [index_answer_reply_archives_for_answer_id] ON [dbo].[answer_reply_archives]
(
	[answer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_storages]') AND name = N'ANSWER_STORAGES_IDX')
CREATE NONCLUSTERED INDEX [ANSWER_STORAGES_IDX] ON [dbo].[answer_storages]
(
	[answer_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_storages]') AND name = N'ANSWER_STORAGE_IDX')
CREATE NONCLUSTERED INDEX [ANSWER_STORAGE_IDX] ON [dbo].[answer_storages]
(
	[answer_id] ASC,
	[storage_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_tags]') AND name = N'ANSWER_TAGGABLE_NAME_IDX')
CREATE NONCLUSTERED INDEX [ANSWER_TAGGABLE_NAME_IDX] ON [dbo].[answer_tags]
(
	[tag_name] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_tags]') AND name = N'ANSWER_TAGS_IDX')
CREATE NONCLUSTERED INDEX [ANSWER_TAGS_IDX] ON [dbo].[answer_tags]
(
	[answer_id] ASC,
	[tag_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_tags]') AND name = N'ANSWER_TAG_IDX')
CREATE UNIQUE NONCLUSTERED INDEX [ANSWER_TAG_IDX_002] ON [dbo].[answer_tags]
(
	[visibility] ASC,
	[answer_id] ASC,
	[display_order] ASC,
	[tag_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answer_tags]') AND name = N'TAGGABLE_ANSWER_INDEX')
CREATE NONCLUSTERED INDEX [TAGGABLE_ANSWER_INDEX] ON [dbo].[answer_tags]
(
	[tag_id] ASC,
	[answer_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[answers]') AND name = N'ANSWER_INDEX')
CREATE NONCLUSTERED INDEX [ANSWER_INDEX] ON [dbo].[answers]
(
	[question_id] ASC,
	[answer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_contracts]') AND name = N'CONTRACT_IDX')
CREATE NONCLUSTERED INDEX [CONTRACT_IDX] ON [dbo].[bb_contracts]
(
	[service_stop_flag] ASC,
	[type] ASC,
	[status] ASC,
	[relation_id] ASC,
	[start_at] ASC,
	[end_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_answer_brands]') AND name = N'C_ANSWER_BRAND_IDX')
CREATE NONCLUSTERED INDEX [C_ANSWER_BRAND_IDX] ON [dbo].[c_answer_brands]
(
	[brand_id] ASC,
	[answer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_answer_products]') AND name = N'C_ANSWER_PRODUCT_IDX')
CREATE NONCLUSTERED INDEX [C_ANSWER_PRODUCT_IDX] ON [dbo].[c_answer_products]
(
	[answer_id] ASC,
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_answer_states]') AND name = N'CHIECO_ANSWER_STATE_IDX')
CREATE NONCLUSTERED INDEX [CHIECO_ANSWER_STATE_IDX] ON [dbo].[c_answer_states]
(
	[answer_id] ASC,
	[is_rankable] ASC,
	[is_anonymous] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_beautycoin_answer_experiences]') AND name = N'C_BEAUTYCOIN_AE_IDX')
CREATE NONCLUSTERED INDEX [C_BEAUTYCOIN_AE_IDX] ON [dbo].[c_beautycoin_answer_experiences]
(
	[answer_id] ASC,
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_beautycoin_answers]') AND name = N'C_BEAUTYCOIN_IDX')
CREATE NONCLUSTERED INDEX [C_BEAUTYCOIN_IDX] ON [dbo].[c_beautycoin_answers]
(
	[answer_id] ASC,
	[c_beautycoin_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_beautycoin_question_experiences]') AND name = N'C_BEAUTYCOIN_QE_IDX')
CREATE NONCLUSTERED INDEX [C_BEAUTYCOIN_QE_IDX] ON [dbo].[c_beautycoin_question_experiences]
(
	[question_id] ASC,
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_beautycoins]') AND name = N'BEAUTYCOIN_IDX')
CREATE NONCLUSTERED INDEX [BEAUTYCOIN_IDX] ON [dbo].[c_beautycoins]
(
	[user_id] ASC,
	[c_beautycoin_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_enquetes]') AND name = N'c_enquetes_question_id_index')
CREATE NONCLUSTERED INDEX [c_enquetes_question_id_index] ON [dbo].[c_enquetes]
(
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_brands]') AND name = N'C_QUESTION_BRAND_IDX')
CREATE NONCLUSTERED INDEX [C_QUESTION_BRAND_IDX] ON [dbo].[c_question_brands]
(
	[question_id] ASC,
	[brand_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_brands]') AND name = N'c_question_brands_brand_id_question_id_index')
CREATE NONCLUSTERED INDEX [c_question_brands_brand_id_question_id_index] ON [dbo].[c_question_brands]
(
	[brand_id] ASC,
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_categories]') AND name = N'C_QUESTION_CATE_IDX')
CREATE NONCLUSTERED INDEX [C_QUESTION_CATE_IDX] ON [dbo].[c_question_categories]
(
	[question_id] ASC,
	[category_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_products]') AND name = N'C_QUESTION_PRODUCT_IDX')
CREATE NONCLUSTERED INDEX [C_QUESTION_PRODUCT_IDX] ON [dbo].[c_question_products]
(
	[question_id] ASC,
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_products]') AND name = N'c_question_products_question_id_index')
CREATE NONCLUSTERED INDEX [c_question_products_question_id_index] ON [dbo].[c_question_products]
(
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_states]') AND name = N'C_QUESTION_STATE_IDX_1')
CREATE NONCLUSTERED INDEX [C_QUESTION_STATE_IDX_1] ON [dbo].[c_question_states]
(
	[is_anonymous] ASC,
	[is_resolved] ASC,
	[is_hard] ASC,
	[is_rankable] ASC,
	[is_urgent] ASC,
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_states]') AND name = N'C_QUESTION_STATE_IDX_2')
CREATE NONCLUSTERED INDEX [C_QUESTION_STATE_IDX_2] ON [dbo].[c_question_states]
(
	[question_id] ASC,
	[is_hard] ASC,
	[is_anonymous] ASC,
	[is_resolved] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_states]') AND name = N'c_question_states_question_id_index')
CREATE NONCLUSTERED INDEX [c_question_states_question_id_index] ON [dbo].[c_question_states]
(
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_recommend_questions]') AND name = N'C_RECOMMEND_Q')
CREATE NONCLUSTERED INDEX [C_RECOMMEND_Q] ON [dbo].[c_recommend_questions]
(
	[user_id] ASC,
	[is_skipped] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[categories]') AND name = N'CATEGORY_IDX')
CREATE NONCLUSTERED INDEX [CATEGORY_IDX] ON [dbo].[categories]
(
	[category_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[notification_users]') AND name = N'NOTIFY_USER_IDX')
CREATE NONCLUSTERED INDEX [NOTIFY_USER_IDX] ON [dbo].[notification_users]
(
	[user_id] ASC,
	[notification_id] ASC,
	[is_read] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[notifications]') AND name = N'NOTIFY_IDX_2')
CREATE NONCLUSTERED INDEX [NOTIFY_IDX_2] ON [dbo].[notifications]
(
	[notification_id] ASC,
	[type] ASC,
	[opened_at] ASC,
	[closed_at] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[question_archives]') AND name = N'QUESTION_ARCHIVES_IDENTIFIER_IDX')
CREATE NONCLUSTERED INDEX [QUESTION_ARCHIVES_IDENTIFIER_IDX] ON [dbo].[question_archives]
(
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[question_experiences]') AND name = N'QUESTION_EXP_IDX')
CREATE NONCLUSTERED INDEX [QUESTION_EXP_IDX] ON [dbo].[question_experiences]
(
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[question_storages]') AND name = N'QUESTION_STORAGES_IDX')
CREATE NONCLUSTERED INDEX [QUESTION_STORAGES_IDX] ON [dbo].[question_storages]
(
	[question_id] ASC,
	[storage_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[question_tags]') AND name = N'QUESTIONS_TAGS_IDX')
CREATE NONCLUSTERED INDEX [QUESTIONS_TAGS_IDX] ON [dbo].[question_tags]
(
	[question_id] ASC,
	[tag_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[question_tags]') AND name = N'question_tags_visibility_tag_id_question_id_display_order_uindex')
CREATE UNIQUE NONCLUSTERED INDEX [question_tags_visibility_tag_id_question_id_display_order_uindex] ON [dbo].[question_tags]
(
	[visibility] ASC,
	[tag_id] ASC,
	[question_id] ASC,
	[display_order] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[questions]') AND name = N'QUESTIONS_IDX')
CREATE NONCLUSTERED INDEX [QUESTIONS_IDX] ON [dbo].[questions]
(
	[user_id] ASC,
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sage_answers]') AND name = N'SAGE_ANSWER_IDX')
CREATE NONCLUSTERED INDEX [SAGE_ANSWER_IDX] ON [dbo].[sage_answers]
(
	[answer_id] ASC,
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sage_answers]') AND name = N'SAGE_ANSWER_USER_IDX')
CREATE NONCLUSTERED INDEX [SAGE_ANSWER_USER_IDX] ON [dbo].[sage_answers]
(
	[user_id] ASC,
	[answer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sage_question_experiences]') AND name = N'SAGE_QUESTION_EXP_IDX')
CREATE NONCLUSTERED INDEX [SAGE_QUESTION_EXP_IDX] ON [dbo].[sage_question_experiences]
(
	[question_experience_id] ASC,
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[storages]') AND name = N'STORAGES_IDX')
CREATE NONCLUSTERED INDEX [STORAGES_IDX] ON [dbo].[storages]
(
	[user_id] ASC,
	[storage_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[then_answers]') AND name = N'THEN_ANSWER_IDX')
CREATE NONCLUSTERED INDEX [THEN_ANSWER_IDX] ON [dbo].[then_answers]
(
	[answer_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[then_questions]') AND name = N'THEN_QUESTION_GEN_IDX')
CREATE NONCLUSTERED INDEX [THEN_QUESTION_GEN_IDX] ON [dbo].[then_questions]
(
	[then_generation_id] ASC,
	[then_age_id] ASC,
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[then_questions]') AND name = N'THEN_QUESTION_IDX')
CREATE NONCLUSTERED INDEX [THEN_QUESTION_IDX] ON [dbo].[then_questions]
(
	[question_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[user_identifiers]') AND name = N'IDENTIFIER_IDX')
CREATE NONCLUSTERED INDEX [IDENTIFIER_IDX] ON [dbo].[user_identifiers]
(
	[user_type] ASC,
	[user_id] ASC,
	[contract] ASC,
	[identifier] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[user_identifiers]') AND name = N'IDX_user_identifiers_001')
CREATE NONCLUSTERED INDEX [IDX_user_identifiers_001] ON [dbo].[user_identifiers]
(
	[identifier] ASC,
	[user_type] ASC
)
INCLUDE([user_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[user_identifiers]') AND name = N'user_identifiers_user_id_identifier_index')
CREATE NONCLUSTERED INDEX [user_identifiers_user_id_identifier_index] ON [dbo].[user_identifiers]
(
	[user_id] ASC,
	[identifier] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[user_storages]') AND name = N'USER_STORAGES_IDX')
CREATE NONCLUSTERED INDEX [USER_STORAGES_IDX] ON [dbo].[user_storages]
(
	[storage_id] ASC,
	[upload_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[users]') AND name = N'USERS_IDX')
CREATE NONCLUSTERED INDEX [USERS_IDX] ON [dbo].[users]
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[vendor_storages]') AND name = N'VENDOR_STORAGE_IDX')
CREATE NONCLUSTERED INDEX [VENDOR_STORAGE_IDX] ON [dbo].[vendor_storages]
(
	[storage_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_contracts]') AND name = N'idx_bb_contracts01')
CREATE NONCLUSTERED INDEX [idx_bb_contracts01] ON [dbo].[bb_contracts]
(
	[status] ASC,
	[service_stop_flag] ASC,
	[start_at] ASC,
	[end_at] ASC
)
INCLUDE([bb_contract_id],[type],[relation_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_contracts]') AND name = N'nix_bb_contracts_type_relation_id')
CREATE NONCLUSTERED INDEX [nix_bb_contracts_type_relation_id] ON [dbo].[bb_contracts]
(
	[type] ASC,
	[relation_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[bb_contracts_bids]') AND name = N'nix_bb_contracts_bids_bb_contract_id_admin_flag')
CREATE NONCLUSTERED INDEX [nix_bb_contracts_bids_bb_contract_id_admin_flag] ON [dbo].[bb_contracts_bids]
(
	[bb_contract_id] ASC,
	[admin_flag] ASC
)
INCLUDE([bb_contracts_bid_id],[bid]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_answer_products]') AND name = N'idx_user_products_product_id')
CREATE NONCLUSTERED INDEX [idx_user_products_product_id] ON [dbo].[c_answer_products]
(
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_beautycoins]') AND name = N'IDX_action_01')
CREATE NONCLUSTERED INDEX [IDX_action_01] ON [dbo].[c_beautycoins]
(
	[user_id] ASC,
	[action] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[c_question_products]') AND name = N'idx_c_question_products_product_id')
CREATE NONCLUSTERED INDEX [idx_c_question_products_product_id] ON [dbo].[c_question_products]
(
	[product_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sage_answer_experiences]') AND name = N'nix_sage_answer_experiences_user_id')
CREATE NONCLUSTERED INDEX [nix_sage_answer_experiences_user_id] ON [dbo].[sage_answer_experiences]
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[sage_question_experiences]') AND name = N'nix_sage_question_experiences_user_id')
CREATE NONCLUSTERED INDEX [nix_sage_question_experiences_user_id] ON [dbo].[sage_question_experiences]
(
	[user_id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[then_answers]') AND name = N'nix_then_answers_then_prefecture_code')
CREATE NONCLUSTERED INDEX [nix_then_answers_then_prefecture_code] ON [dbo].[then_answers]
(
	[then_prefecture_code] ASC
)
INCLUDE([answer_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE object_id = OBJECT_ID(N'[dbo].[user_identifiers]') AND name = N'nix_user_identifiers_contract')
CREATE NONCLUSTERED INDEX [nix_user_identifiers_contract] ON [dbo].[user_identifiers]
(
	[contract] ASC
)
INCLUDE([user_id]) WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
