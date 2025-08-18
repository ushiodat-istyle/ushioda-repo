USE [cosme_blog]
GO

CREATE SYNONYM [dbo].[writers_likes] FOR
[stg_cosme_cosme_blog].dbo.writers_likes;
CREATE SYNONYM [dbo].[writers_follows] FOR
[stg_cosme_cosme_blog].dbo.writers_follows;
CREATE SYNONYM [dbo].[writers] FOR
[stg_cosme_cosme_blog].dbo.writers;
CREATE SYNONYM [dbo].[writer_total_rankings] FOR
[stg_cosme_cosme_blog].dbo.writer_total_rankings;
CREATE SYNONYM [dbo].[writer_social_uids] FOR
[stg_cosme_cosme_blog].dbo.writer_social_uids;
CREATE SYNONYM [dbo].[writer_notification_settings] FOR
[stg_cosme_cosme_blog].dbo.writer_notification_settings;
CREATE SYNONYM [dbo].[writer_member_rankings] FOR
[stg_cosme_cosme_blog].dbo.writer_member_rankings;
CREATE SYNONYM [dbo].[writer_informations_uploads] FOR
[stg_cosme_cosme_blog].dbo.writer_informations_uploads;
CREATE SYNONYM [dbo].[writer_informations] FOR
[stg_cosme_cosme_blog].dbo.writer_informations;
CREATE SYNONYM [dbo].[writer_event_logs] FOR
[stg_cosme_cosme_blog].dbo.writer_event_logs;
CREATE SYNONYM [dbo].[writer_beautist_rankings] FOR
[stg_cosme_cosme_blog].dbo.writer_beautist_rankings;
CREATE SYNONYM [dbo].[upload_image_relations] FOR
[stg_cosme_cosme_blog].dbo.upload_image_relations;
CREATE SYNONYM [dbo].[tmp_images_move_uids] FOR
[stg_cosme_cosme_blog].dbo.tmp_images_move_uids;
CREATE SYNONYM [dbo].[tmp_images_move_bids] FOR
[stg_cosme_cosme_blog].dbo.tmp_images_move_bids;
CREATE SYNONYM [dbo].[themes_uploads] FOR
[stg_cosme_cosme_blog].dbo.themes_uploads;
CREATE SYNONYM [dbo].[themes_template_tags] FOR
[stg_cosme_cosme_blog].dbo.themes_template_tags;
CREATE SYNONYM [dbo].[themes_blog_categories] FOR
[stg_cosme_cosme_blog].dbo.themes_blog_categories;
CREATE SYNONYM [dbo].[themes] FOR
[stg_cosme_cosme_blog].dbo.themes;
CREATE SYNONYM [dbo].[ranking_writers] FOR
[stg_cosme_cosme_blog].dbo.ranking_writers;
CREATE SYNONYM [dbo].[ranking_writer_detail_temp] FOR
[stg_cosme_cosme_blog].dbo.ranking_writer_detail_temp;
CREATE SYNONYM [dbo].[ranking_writer_detail] FOR
[stg_cosme_cosme_blog].dbo.ranking_writer_detail;
CREATE SYNONYM [dbo].[ranking_indexes] FOR
[stg_cosme_cosme_blog].dbo.ranking_indexes;
CREATE SYNONYM [dbo].[ranking_blog_entry_detail_temp] FOR
[stg_cosme_cosme_blog].dbo.ranking_blog_entry_detail_temp;
CREATE SYNONYM [dbo].[ranking_blog_entry_detail] FOR
[stg_cosme_cosme_blog].dbo.ranking_blog_entry_detail;
CREATE SYNONYM [dbo].[ranking_blog_entries] FOR
[stg_cosme_cosme_blog].dbo.ranking_blog_entries;
CREATE SYNONYM [dbo].[ranking_blacklists] FOR
[stg_cosme_cosme_blog].dbo.ranking_blacklists;
CREATE SYNONYM [dbo].[queues] FOR
[stg_cosme_cosme_blog].dbo.queues;
CREATE SYNONYM [dbo].[push_articles] FOR
[stg_cosme_cosme_blog].dbo.push_articles;
CREATE SYNONYM [dbo].[publishers] FOR
[stg_cosme_cosme_blog].dbo.publishers;
CREATE SYNONYM [dbo].[posting_histories] FOR
[stg_cosme_cosme_blog].dbo.posting_histories;
CREATE SYNONYM [dbo].[latest_articles] FOR
[stg_cosme_cosme_blog].dbo.latest_articles;
CREATE SYNONYM [dbo].[hot_users_indexes] FOR
[stg_cosme_cosme_blog].dbo.hot_users_indexes;
CREATE SYNONYM [dbo].[hot_users_histories] FOR
[stg_cosme_cosme_blog].dbo.hot_users_histories;
CREATE SYNONYM [dbo].[hot_users] FOR
[stg_cosme_cosme_blog].dbo.hot_users;
CREATE SYNONYM [dbo].[hot_tags] FOR
[stg_cosme_cosme_blog].dbo.hot_tags;
CREATE SYNONYM [dbo].[hot_articles] FOR
[stg_cosme_cosme_blog].dbo.hot_articles;
CREATE SYNONYM [dbo].[followers] FOR
[stg_cosme_cosme_blog].dbo.followers;
CREATE SYNONYM [dbo].[failed_jobs] FOR
[stg_cosme_cosme_blog].dbo.failed_jobs;
CREATE SYNONYM [dbo].[entry_votes] FOR
[stg_cosme_cosme_blog].dbo.entry_votes;
CREATE SYNONYM [dbo].[entry_comments] FOR
[stg_cosme_cosme_blog].dbo.entry_comments;
CREATE SYNONYM [dbo].[cancel_at_members] FOR
[stg_cosme_cosme_blog].dbo.cancel_at_members;
CREATE SYNONYM [dbo].[bt_themes_uploads] FOR
[stg_cosme_cosme_blog].dbo.bt_themes_uploads;
CREATE SYNONYM [dbo].[bt_themes_follows] FOR
[stg_cosme_cosme_blog].dbo.bt_themes_follows;
CREATE SYNONYM [dbo].[bt_themes] FOR
[stg_cosme_cosme_blog].dbo.bt_themes;
CREATE SYNONYM [dbo].[bt_theme_category_permissions] FOR
[stg_cosme_cosme_blog].dbo.bt_theme_category_permissions;
CREATE SYNONYM [dbo].[bt_theme_categories] FOR
[stg_cosme_cosme_blog].dbo.bt_theme_categories;
CREATE SYNONYM [dbo].[bt_news] FOR
[stg_cosme_cosme_blog].dbo.bt_news;
CREATE SYNONYM [dbo].[bt_categories_maps] FOR
[stg_cosme_cosme_blog].dbo.bt_categories_maps;
CREATE SYNONYM [dbo].[bt_categories] FOR
[stg_cosme_cosme_blog].dbo.bt_categories;
CREATE SYNONYM [dbo].[blogs] FOR
[stg_cosme_cosme_blog].dbo.blogs;
CREATE SYNONYM [dbo].[blog_page_views] FOR
[stg_cosme_cosme_blog].dbo.blog_page_views;
CREATE SYNONYM [dbo].[blog_entry_topics] FOR
[stg_cosme_cosme_blog].dbo.blog_entry_topics;
CREATE SYNONYM [dbo].[blog_entries_uploads] FOR
[stg_cosme_cosme_blog].dbo.blog_entries_uploads;
CREATE SYNONYM [dbo].[blog_entries_themes] FOR
[stg_cosme_cosme_blog].dbo.blog_entries_themes;
CREATE SYNONYM [dbo].[blog_entries_tags] FOR
[stg_cosme_cosme_blog].dbo.blog_entries_tags;
CREATE SYNONYM [dbo].[blog_entries_room_news] FOR
[stg_cosme_cosme_blog].dbo.blog_entries_room_news;
CREATE SYNONYM [dbo].[blog_entries_room_columns] FOR
[stg_cosme_cosme_blog].dbo.blog_entries_room_columns;
CREATE SYNONYM [dbo].[blog_entries_products] FOR
[stg_cosme_cosme_blog].dbo.blog_entries_products;
CREATE SYNONYM [dbo].[blog_entries_blog_page_views] FOR
[stg_cosme_cosme_blog].dbo.blog_entries_blog_page_views;
CREATE SYNONYM [dbo].[blog_entries_blog_categories] FOR
[stg_cosme_cosme_blog].dbo.blog_entries_blog_categories;
CREATE SYNONYM [dbo].[blog_entries_beauty_news] FOR
[stg_cosme_cosme_blog].dbo.blog_entries_beauty_news;
CREATE SYNONYM [dbo].[blog_entries] FOR
[stg_cosme_cosme_blog].dbo.blog_entries;
CREATE SYNONYM [dbo].[blog_categories] FOR
[stg_cosme_cosme_blog].dbo.blog_categories;
CREATE SYNONYM [dbo].[bb_rotation_article_targets] FOR
[stg_cosme_cosme_blog].dbo.bb_rotation_article_targets;
CREATE SYNONYM [dbo].[bb_rotation_article_options] FOR
[stg_cosme_cosme_blog].dbo.bb_rotation_article_options;
CREATE SYNONYM [dbo].[bb_import_image_logs] FOR
[stg_cosme_cosme_blog].dbo.bb_import_image_logs;
CREATE SYNONYM [dbo].[bb_blog_contracts_object_syncs] FOR
[stg_cosme_cosme_blog].dbo.bb_blog_contracts_object_syncs;
CREATE SYNONYM [dbo].[bb_blog_contracts_bids] FOR
[stg_cosme_cosme_blog].dbo.bb_blog_contracts_bids;
CREATE SYNONYM [dbo].[bb_blog_contracts] FOR
[stg_cosme_cosme_blog].dbo.bb_blog_contracts;
CREATE SYNONYM [dbo].[bb_blog_contract_theme_suggestions] FOR
[stg_cosme_cosme_blog].dbo.bb_blog_contract_theme_suggestions;
CREATE SYNONYM [dbo].[bb_blog_contract_salons_bk20161216] FOR
[stg_cosme_cosme_blog].dbo.bb_blog_contract_salons_bk20161216;
CREATE SYNONYM [dbo].[bb_blog_contract_salons] FOR
[stg_cosme_cosme_blog].dbo.bb_blog_contract_salons;
CREATE SYNONYM [dbo].[bb_blog_contract_sales] FOR
[stg_cosme_cosme_blog].dbo.bb_blog_contract_sales;
CREATE SYNONYM [dbo].[bb_blog_contract_pros] FOR
[stg_cosme_cosme_blog].dbo.bb_blog_contract_pros;
CREATE SYNONYM [dbo].[bb_blog_contract_brands] FOR
[stg_cosme_cosme_blog].dbo.bb_blog_contract_brands;
CREATE SYNONYM [dbo].[bb_blog_actions] FOR
[stg_cosme_cosme_blog].dbo.bb_blog_actions;
CREATE SYNONYM [dbo].[bb_bids] FOR
[stg_cosme_cosme_blog].dbo.bb_bids;
CREATE SYNONYM [dbo].[bb_bid_uploads] FOR
[stg_cosme_cosme_blog].dbo.bb_bid_uploads;
CREATE SYNONYM [dbo].[bb_bfc_sync_batch_exec_dates] FOR
[stg_cosme_cosme_blog].dbo.bb_bfc_sync_batch_exec_dates;
CREATE SYNONYM [dbo].[bb_article_socials] FOR
[stg_cosme_cosme_blog].dbo.bb_article_socials;
CREATE SYNONYM [dbo].[bb_article_present] FOR
[stg_cosme_cosme_blog].dbo.bb_article_present;
CREATE SYNONYM [dbo].[at_members_themes] FOR
[stg_cosme_cosme_blog].dbo.at_members_themes;
CREATE SYNONYM [dbo].[at_members_blog_page_views] FOR
[stg_cosme_cosme_blog].dbo.at_members_blog_page_views;
CREATE SYNONYM [dbo].[at_members_blog_entries] FOR
[stg_cosme_cosme_blog].dbo.at_members_blog_entries;
CREATE SYNONYM [dbo].[articles_views] FOR
[stg_cosme_cosme_blog].dbo.articles_views;
CREATE SYNONYM [dbo].[articles_uploads] FOR
[stg_cosme_cosme_blog].dbo.articles_uploads;
CREATE SYNONYM [dbo].[articles_tags] FOR
[stg_cosme_cosme_blog].dbo.articles_tags;
CREATE SYNONYM [dbo].[articles_products] FOR
[stg_cosme_cosme_blog].dbo.articles_products;
CREATE SYNONYM [dbo].[articles_likes] FOR
[stg_cosme_cosme_blog].dbo.articles_likes;
CREATE SYNONYM [dbo].[articles_bt_themes] FOR
[stg_cosme_cosme_blog].dbo.articles_bt_themes;
CREATE SYNONYM [dbo].[articles_bt_categories] FOR
[stg_cosme_cosme_blog].dbo.articles_bt_categories;
CREATE SYNONYM [dbo].[articles_20220307_iwasakik] FOR
[stg_cosme_cosme_blog].dbo.articles_20220307_iwasakik;
CREATE SYNONYM [dbo].[articles] FOR
[stg_cosme_cosme_blog].dbo.articles;
CREATE SYNONYM [dbo].[article_total_rankings] FOR
[stg_cosme_cosme_blog].dbo.article_total_rankings;
CREATE SYNONYM [dbo].[article_page_views] FOR
[stg_cosme_cosme_blog].dbo.article_page_views;
CREATE SYNONYM [dbo].[article_contents] FOR
[stg_cosme_cosme_blog].dbo.article_contents;
CREATE SYNONYM [dbo].[article_comments] FOR
[stg_cosme_cosme_blog].dbo.article_comments;
CREATE SYNONYM [dbo].[article_category_rankings] FOR
[stg_cosme_cosme_blog].dbo.article_category_rankings;
CREATE SYNONYM [dbo].[admin_entry_comments] FOR
[stg_cosme_cosme_blog].dbo.admin_entry_comments;
CREATE SYNONYM [dbo].[admin_blog_entries] FOR
[stg_cosme_cosme_blog].dbo.admin_blog_entries;
CREATE SYNONYM [dbo].[add_upload_id_writers] FOR
[stg_cosme_cosme_blog].dbo.add_upload_id_writers;
CREATE SYNONYM [dbo].[add_upload_id_writer_uploads] FOR
[stg_cosme_cosme_blog].dbo.add_upload_id_writer_uploads;
CREATE SYNONYM [dbo].[add_upload_id_articles] FOR
[stg_cosme_cosme_blog].dbo.add_upload_id_articles;
CREATE SYNONYM [dbo].[add_upload_id_article_uploads] FOR
[stg_cosme_cosme_blog].dbo.add_upload_id_article_uploads;