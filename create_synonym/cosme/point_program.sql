USE [point_program]
GO

CREATE SYNONYM [dbo].[login_bonus_backup] FOR
[stg_point_program_point_program].dbo.login_bonus_backup;
CREATE SYNONYM [dbo].[login_bonus] FOR
[stg_point_program_point_program].dbo.login_bonus;
CREATE SYNONYM [dbo].[his_slots] FOR
[stg_point_program_point_program].dbo.his_slots;
CREATE SYNONYM [dbo].[his_slot_details] FOR
[stg_point_program_point_program].dbo.his_slot_details;
CREATE SYNONYM [dbo].[his_point_masters] FOR
[stg_point_program_point_program].dbo.his_point_masters;
CREATE SYNONYM [dbo].[his_point_master_details] FOR
[stg_point_program_point_program].dbo.his_point_master_details;
CREATE SYNONYM [dbo].[his_point_master_detail_points] FOR
[stg_point_program_point_program].dbo.his_point_master_detail_points;
CREATE SYNONYM [dbo].[his_point_exchange_rates] FOR
[stg_point_program_point_program].dbo.his_point_exchange_rates;
CREATE SYNONYM [dbo].[his_point_campaign_masters] FOR
[stg_point_program_point_program].dbo.his_point_campaign_masters;
CREATE SYNONYM [dbo].[his_point_campaign_master_details] FOR
[stg_point_program_point_program].dbo.his_point_campaign_master_details;
CREATE SYNONYM [dbo].[his_omikuji_details] FOR
[stg_point_program_point_program].dbo.his_omikuji_details;
CREATE SYNONYM [dbo].[his_omikuji] FOR
[stg_point_program_point_program].dbo.his_omikuji;
CREATE SYNONYM [dbo].[his_morning_is_members] FOR
[stg_point_program_point_program].dbo.his_morning_is_members;
CREATE SYNONYM [dbo].[his_login_stamp_rally_details] FOR
[stg_point_program_point_program].dbo.his_login_stamp_rally_details;
CREATE SYNONYM [dbo].[his_login_stamp_rallies] FOR
[stg_point_program_point_program].dbo.his_login_stamp_rallies;
CREATE SYNONYM [dbo].[gmo_prefectures] FOR
[stg_point_program_point_program].dbo.gmo_prefectures;
CREATE SYNONYM [dbo].[gmo_phones_company] FOR
[stg_point_program_point_program].dbo.gmo_phones_company;
CREATE SYNONYM [dbo].[gmo_jobs] FOR
[stg_point_program_point_program].dbo.gmo_jobs;
CREATE SYNONYM [dbo].[gmo_is_members] FOR
[stg_point_program_point_program].dbo.gmo_is_members;
CREATE SYNONYM [dbo].[gmo_industry] FOR
[stg_point_program_point_program].dbo.gmo_industry;
CREATE SYNONYM [dbo].[gmo_houses] FOR
[stg_point_program_point_program].dbo.gmo_houses;
CREATE SYNONYM [dbo].[gmo_enquetes_history] FOR
[stg_point_program_point_program].dbo.gmo_enquetes_history;
CREATE SYNONYM [dbo].[gamepark_rules] FOR
[stg_point_program_point_program].dbo.gamepark_rules;
CREATE SYNONYM [dbo].[gamepark_redirect_page_rules] FOR
[stg_point_program_point_program].dbo.gamepark_redirect_page_rules;
CREATE SYNONYM [dbo].[gamepark_prizes] FOR
[stg_point_program_point_program].dbo.gamepark_prizes;
CREATE SYNONYM [dbo].[gamepark_prize_types] FOR
[stg_point_program_point_program].dbo.gamepark_prize_types;
CREATE SYNONYM [dbo].[gamepark_places] FOR
[stg_point_program_point_program].dbo.gamepark_places;
CREATE SYNONYM [dbo].[gamepark_games] FOR
[stg_point_program_point_program].dbo.gamepark_games;
CREATE SYNONYM [dbo].[gamepark_customer_distribute_rules] FOR
[stg_point_program_point_program].dbo.gamepark_customer_distribute_rules;
CREATE SYNONYM [dbo].[gamepark_complete_banners] FOR
[stg_point_program_point_program].dbo.gamepark_complete_banners;
CREATE SYNONYM [dbo].[gamepark_checkins] FOR
[stg_point_program_point_program].dbo.gamepark_checkins;
CREATE SYNONYM [dbo].[gamepark_at_members] FOR
[stg_point_program_point_program].dbo.gamepark_at_members;
CREATE SYNONYM [dbo].[gamecomp_at_members] FOR
[stg_point_program_point_program].dbo.gamecomp_at_members;
CREATE SYNONYM [dbo].[game_group_masters] FOR
[stg_point_program_point_program].dbo.game_group_masters;
CREATE SYNONYM [dbo].[fortune_is_members] FOR
[stg_point_program_point_program].dbo.fortune_is_members;
CREATE SYNONYM [dbo].[fb_click_is_members] FOR
[stg_point_program_point_program].dbo.fb_click_is_members;
CREATE SYNONYM [dbo].[expire_mail_free_edits] FOR
[stg_point_program_point_program].dbo.expire_mail_free_edits;
CREATE SYNONYM [dbo].[expire_mail_conditions] FOR
[stg_point_program_point_program].dbo.expire_mail_conditions;
CREATE SYNONYM [dbo].[enquetes] FOR
[stg_point_program_point_program].dbo.enquetes;
CREATE SYNONYM [dbo].[enquete_questions] FOR
[stg_point_program_point_program].dbo.enquete_questions;
CREATE SYNONYM [dbo].[enquete_is_members] FOR
[stg_point_program_point_program].dbo.enquete_is_members;
CREATE SYNONYM [dbo].[diagnose_is_members] FOR
[stg_point_program_point_program].dbo.diagnose_is_members;
CREATE SYNONYM [dbo].[cpn_click_is_members] FOR
[stg_point_program_point_program].dbo.cpn_click_is_members;
CREATE SYNONYM [dbo].[coupon_store] FOR
[stg_point_program_point_program].dbo.coupon_store;
CREATE SYNONYM [dbo].[coupon_member_rel] FOR
[stg_point_program_point_program].dbo.coupon_member_rel;
CREATE SYNONYM [dbo].[coupon_campaign_page] FOR
[stg_point_program_point_program].dbo.coupon_campaign_page;
CREATE SYNONYM [dbo].[coupon_campaign_master] FOR
[stg_point_program_point_program].dbo.coupon_campaign_master;
CREATE SYNONYM [dbo].[coupon_area_code_small] FOR
[stg_point_program_point_program].dbo.coupon_area_code_small;
CREATE SYNONYM [dbo].[coupon_area_code_middle] FOR
[stg_point_program_point_program].dbo.coupon_area_code_middle;
CREATE SYNONYM [dbo].[coupon_area_code_big] FOR
[stg_point_program_point_program].dbo.coupon_area_code_big;
CREATE SYNONYM [dbo].[coupon] FOR
[stg_point_program_point_program].dbo.coupon;
CREATE SYNONYM [dbo].[contents_frames] FOR
[stg_point_program_point_program].dbo.contents_frames;
CREATE SYNONYM [dbo].[common_headers] FOR
[stg_point_program_point_program].dbo.common_headers;
CREATE SYNONYM [dbo].[campaign_redirect_masters] FOR
[stg_point_program_point_program].dbo.campaign_redirect_masters;
CREATE SYNONYM [dbo].[campaign_redirect_histories] FOR
[stg_point_program_point_program].dbo.campaign_redirect_histories;
CREATE SYNONYM [dbo].[batch_regist_reserves] FOR
[stg_point_program_point_program].dbo.batch_regist_reserves;
CREATE SYNONYM [dbo].[batch_regist_reserve_members] FOR
[stg_point_program_point_program].dbo.batch_regist_reserve_members;
CREATE SYNONYM [dbo].[articles] FOR
[stg_point_program_point_program].dbo.articles;
CREATE SYNONYM [dbo].[article_sections] FOR
[stg_point_program_point_program].dbo.article_sections;
CREATE SYNONYM [dbo].[article_is_members] FOR
[stg_point_program_point_program].dbo.article_is_members;
CREATE SYNONYM [dbo].[aggregate_result_shopping_point] FOR
[stg_point_program_point_program].dbo.aggregate_result_shopping_point;
CREATE SYNONYM [dbo].[aggregate_result_revocation_balance_old] FOR
[stg_point_program_point_program].dbo.aggregate_result_revocation_balance_old;
CREATE SYNONYM [dbo].[aggregate_result_revocation_balance] FOR
[stg_point_program_point_program].dbo.aggregate_result_revocation_balance;
CREATE SYNONYM [dbo].[aggregate_result_range_balance] FOR
[stg_point_program_point_program].dbo.aggregate_result_range_balance;
CREATE SYNONYM [dbo].[aggregate_result_program_shopping_point] FOR
[stg_point_program_point_program].dbo.aggregate_result_program_shopping_point;
CREATE SYNONYM [dbo].[aggregate_result_beauty_coin] FOR
[stg_point_program_point_program].dbo.aggregate_result_beauty_coin;
CREATE SYNONYM [dbo].[aggregate_result_ana_shopping_point] FOR
[stg_point_program_point_program].dbo.aggregate_result_ana_shopping_point;
CREATE SYNONYM [dbo].[aggregate_result_ana_beauty_coin] FOR
[stg_point_program_point_program].dbo.aggregate_result_ana_beauty_coin;
CREATE SYNONYM [dbo].[af_data_is_members] FOR
[stg_point_program_point_program].dbo.af_data_is_members;
CREATE SYNONYM [dbo].[af_click_is_members] FOR
[stg_point_program_point_program].dbo.af_click_is_members;
CREATE SYNONYM [dbo].[ad_gifts] FOR
[stg_point_program_point_program].dbo.ad_gifts;
CREATE SYNONYM [dbo].[ad_companies] FOR
[stg_point_program_point_program].dbo.ad_companies;
CREATE SYNONYM [dbo].[ad_commodities] FOR
[stg_point_program_point_program].dbo.ad_commodities;
CREATE SYNONYM [dbo].[ad_campaign_banners] FOR
[stg_point_program_point_program].dbo.ad_campaign_banners;
CREATE SYNONYM [dbo].[point_campaign_frames] FOR
[stg_point_program_point_program].dbo.point_campaign_frames;
CREATE SYNONYM [dbo].[point_areas] FOR
[stg_point_program_point_program].dbo.point_areas;
CREATE SYNONYM [dbo].[pickup_areas] FOR
[stg_point_program_point_program].dbo.pickup_areas;
CREATE SYNONYM [dbo].[pickup] FOR
[stg_point_program_point_program].dbo.pickup;
CREATE SYNONYM [dbo].[otokuapp_push_result] FOR
[stg_point_program_point_program].dbo.otokuapp_push_result;
CREATE SYNONYM [dbo].[otokuapp_push_reg] FOR
[stg_point_program_point_program].dbo.otokuapp_push_reg;
CREATE SYNONYM [dbo].[otokuapp_pre_registrations] FOR
[stg_point_program_point_program].dbo.otokuapp_pre_registrations;
CREATE SYNONYM [dbo].[otokuapp_manual_push] FOR
[stg_point_program_point_program].dbo.otokuapp_manual_push;
CREATE SYNONYM [dbo].[otokuapp_mainte_schedule] FOR
[stg_point_program_point_program].dbo.otokuapp_mainte_schedule;
CREATE SYNONYM [dbo].[otokuapp_client_ids] FOR
[stg_point_program_point_program].dbo.otokuapp_client_ids;
CREATE SYNONYM [dbo].[omikuji_session_histories] FOR
[stg_point_program_point_program].dbo.omikuji_session_histories;
CREATE SYNONYM [dbo].[omikuji_segments] FOR
[stg_point_program_point_program].dbo.omikuji_segments;
CREATE SYNONYM [dbo].[omikuji_segment_summary] FOR
[stg_point_program_point_program].dbo.omikuji_segment_summary;
CREATE SYNONYM [dbo].[omikuji_segment_materials] FOR
[stg_point_program_point_program].dbo.omikuji_segment_materials;
CREATE SYNONYM [dbo].[omikuji_projects] FOR
[stg_point_program_point_program].dbo.omikuji_projects;
CREATE SYNONYM [dbo].[morning_pre_registrations] FOR
[stg_point_program_point_program].dbo.morning_pre_registrations;
CREATE SYNONYM [dbo].[morning_mail_free_edits] FOR
[stg_point_program_point_program].dbo.morning_mail_free_edits;
CREATE SYNONYM [dbo].[morning_mail_conditions] FOR
[stg_point_program_point_program].dbo.morning_mail_conditions;
CREATE SYNONYM [dbo].[morning_is_members] FOR
[stg_point_program_point_program].dbo.morning_is_members;
CREATE SYNONYM [dbo].[migration_excursion_pv] FOR
[stg_point_program_point_program].dbo.migration_excursion_pv;
CREATE SYNONYM [dbo].[mgm_is_invitees] FOR
[stg_point_program_point_program].dbo.mgm_is_invitees;
CREATE SYNONYM [dbo].[mgm_is_introducers] FOR
[stg_point_program_point_program].dbo.mgm_is_introducers;
CREATE SYNONYM [dbo].[mgm_introducers] FOR
[stg_point_program_point_program].dbo.mgm_introducers;
CREATE SYNONYM [dbo].[mgm_campaign_code] FOR
[stg_point_program_point_program].dbo.mgm_campaign_code;
CREATE SYNONYM [dbo].[main_banners] FOR
[stg_point_program_point_program].dbo.main_banners;
CREATE SYNONYM [dbo].[omikuji_creatives] FOR
[stg_point_program_point_program].dbo.omikuji_creatives;
CREATE SYNONYM [dbo].[omikuji_creative_summary] FOR
[stg_point_program_point_program].dbo.omikuji_creative_summary;
CREATE SYNONYM [dbo].[omikuji_creative_display_histories] FOR
[stg_point_program_point_program].dbo.omikuji_creative_display_histories;
CREATE SYNONYM [dbo].[omikuji_creative_click_histories] FOR
[stg_point_program_point_program].dbo.omikuji_creative_click_histories;
CREATE SYNONYM [dbo].[omikuji_at_members] FOR
[stg_point_program_point_program].dbo.omikuji_at_members;
CREATE SYNONYM [dbo].[point_earn_frames] FOR
[stg_point_program_point_program].dbo.point_earn_frames;
CREATE SYNONYM [dbo].[point_contents] FOR
[stg_point_program_point_program].dbo.point_contents;
CREATE SYNONYM [dbo].[point_categories] FOR
[stg_point_program_point_program].dbo.point_categories;
CREATE SYNONYM [dbo].[slot_creatives] FOR
[stg_point_program_point_program].dbo.slot_creatives;
CREATE SYNONYM [dbo].[slot_creative_summary] FOR
[stg_point_program_point_program].dbo.slot_creative_summary;
CREATE SYNONYM [dbo].[slot_creative_display_histories] FOR
[stg_point_program_point_program].dbo.slot_creative_display_histories;
CREATE SYNONYM [dbo].[slot_creative_click_histories] FOR
[stg_point_program_point_program].dbo.slot_creative_click_histories;
CREATE SYNONYM [dbo].[shop_research_master] FOR
[stg_point_program_point_program].dbo.shop_research_master;
CREATE SYNONYM [dbo].[shop_research_checkin_histories] FOR
[stg_point_program_point_program].dbo.shop_research_checkin_histories;
CREATE SYNONYM [dbo].[sansan_member_file] FOR
[stg_point_program_point_program].dbo.sansan_member_file;
CREATE SYNONYM [dbo].[realworld_enquetes_is_members] FOR
[stg_point_program_point_program].dbo.realworld_enquetes_is_members;
CREATE SYNONYM [dbo].[reado_game_is_members] FOR
[stg_point_program_point_program].dbo.reado_game_is_members;
CREATE SYNONYM [dbo].[reado_game_batch_is_members] FOR
[stg_point_program_point_program].dbo.reado_game_batch_is_members;
CREATE SYNONYM [dbo].[read_personal_informations] FOR
[stg_point_program_point_program].dbo.read_personal_informations;
CREATE SYNONYM [dbo].[questions] FOR
[stg_point_program_point_program].dbo.questions;
CREATE SYNONYM [dbo].[question_sets] FOR
[stg_point_program_point_program].dbo.question_sets;
CREATE SYNONYM [dbo].[qualify_weekly_present] FOR
[stg_point_program_point_program].dbo.qualify_weekly_present;
CREATE SYNONYM [dbo].[qualify_user_status] FOR
[stg_point_program_point_program].dbo.qualify_user_status;
CREATE SYNONYM [dbo].[qualify_user_items] FOR
[stg_point_program_point_program].dbo.qualify_user_items;
CREATE SYNONYM [dbo].[qualify_user_expenditure] FOR
[stg_point_program_point_program].dbo.qualify_user_expenditure;
CREATE SYNONYM [dbo].[qualify_score] FOR
[stg_point_program_point_program].dbo.qualify_score;
CREATE SYNONYM [dbo].[qualify_ranking] FOR
[stg_point_program_point_program].dbo.qualify_ranking;
CREATE SYNONYM [dbo].[qualify_questions_change] FOR
[stg_point_program_point_program].dbo.qualify_questions_change;
CREATE SYNONYM [dbo].[qualify_play_past_log] FOR
[stg_point_program_point_program].dbo.qualify_play_past_log;
CREATE SYNONYM [dbo].[qualify_play_log] FOR
[stg_point_program_point_program].dbo.qualify_play_log;
CREATE SYNONYM [dbo].[qualify_past_score] FOR
[stg_point_program_point_program].dbo.qualify_past_score;
CREATE SYNONYM [dbo].[qualify_past_ranking] FOR
[stg_point_program_point_program].dbo.qualify_past_ranking;
CREATE SYNONYM [dbo].[qualify_message] FOR
[stg_point_program_point_program].dbo.qualify_message;
CREATE SYNONYM [dbo].[qualify_level] FOR
[stg_point_program_point_program].dbo.qualify_level;
CREATE SYNONYM [dbo].[qualify_items] FOR
[stg_point_program_point_program].dbo.qualify_items;
CREATE SYNONYM [dbo].[qualify_event_user_flag] FOR
[stg_point_program_point_program].dbo.qualify_event_user_flag;
CREATE SYNONYM [dbo].[qualify_event] FOR
[stg_point_program_point_program].dbo.qualify_event;
CREATE SYNONYM [dbo].[qualify_batch_process] FOR
[stg_point_program_point_program].dbo.qualify_batch_process;
CREATE SYNONYM [dbo].[qualify_answer_histories] FOR
[stg_point_program_point_program].dbo.qualify_answer_histories;
CREATE SYNONYM [dbo].[presents] FOR
[stg_point_program_point_program].dbo.presents;
CREATE SYNONYM [dbo].[present_subscribes] FOR
[stg_point_program_point_program].dbo.present_subscribes;
CREATE SYNONYM [dbo].[pre_registration] FOR
[stg_point_program_point_program].dbo.pre_registration;
CREATE SYNONYM [dbo].[point_whats_new_informations] FOR
[stg_point_program_point_program].dbo.point_whats_new_informations;
CREATE SYNONYM [dbo].[point_use_frames] FOR
[stg_point_program_point_program].dbo.point_use_frames;
CREATE SYNONYM [dbo].[point_top_banners] FOR
[stg_point_program_point_program].dbo.point_top_banners;
CREATE SYNONYM [dbo].[point_site_informations] FOR
[stg_point_program_point_program].dbo.point_site_informations;
CREATE SYNONYM [dbo].[point_prefectures] FOR
[stg_point_program_point_program].dbo.point_prefectures;
CREATE SYNONYM [dbo].[point_pickup_frames] FOR
[stg_point_program_point_program].dbo.point_pickup_frames;
CREATE SYNONYM [dbo].[point_otoku_mail_conditions] FOR
[stg_point_program_point_program].dbo.point_otoku_mail_conditions;
CREATE SYNONYM [dbo].[point_masters_bk20170628] FOR
[stg_point_program_point_program].dbo.point_masters_bk20170628;
CREATE SYNONYM [dbo].[weather_spot] FOR
[stg_point_program_point_program].dbo.weather_spot;
CREATE SYNONYM [dbo].[weather_report] FOR
[stg_point_program_point_program].dbo.weather_report;
CREATE SYNONYM [dbo].[typing_top_banners] FOR
[stg_point_program_point_program].dbo.typing_top_banners;
CREATE SYNONYM [dbo].[tieup_redirect_stop_lists] FOR
[stg_point_program_point_program].dbo.tieup_redirect_stop_lists;
CREATE SYNONYM [dbo].[tieup_redirect_masters] FOR
[stg_point_program_point_program].dbo.tieup_redirect_masters;
CREATE SYNONYM [dbo].[test_morning_is_members] FOR
[stg_point_program_point_program].dbo.test_morning_is_members;
CREATE SYNONYM [dbo].[suzukito_target_date] FOR
[stg_point_program_point_program].dbo.suzukito_target_date;
CREATE SYNONYM [dbo].[suzukito_del_count] FOR
[stg_point_program_point_program].dbo.suzukito_del_count;
CREATE SYNONYM [dbo].[sugoroku_game_is_members] FOR
[stg_point_program_point_program].dbo.sugoroku_game_is_members;
CREATE SYNONYM [dbo].[sugoroku_af_is_members] FOR
[stg_point_program_point_program].dbo.sugoroku_af_is_members;
CREATE SYNONYM [dbo].[stamp_presents] FOR
[stg_point_program_point_program].dbo.stamp_presents;
CREATE SYNONYM [dbo].[stamp_present_subscribes] FOR
[stg_point_program_point_program].dbo.stamp_present_subscribes;
CREATE SYNONYM [dbo].[stamp_cards_at_members] FOR
[stg_point_program_point_program].dbo.stamp_cards_at_members;
CREATE SYNONYM [dbo].[slots_at_members] FOR
[stg_point_program_point_program].dbo.slots_at_members;
CREATE SYNONYM [dbo].[slot_session_histories] FOR
[stg_point_program_point_program].dbo.slot_session_histories;
CREATE SYNONYM [dbo].[slot_segments] FOR
[stg_point_program_point_program].dbo.slot_segments;
CREATE SYNONYM [dbo].[slot_segment_summary] FOR
[stg_point_program_point_program].dbo.slot_segment_summary;
CREATE SYNONYM [dbo].[slot_segment_materials] FOR
[stg_point_program_point_program].dbo.slot_segment_materials;
CREATE SYNONYM [dbo].[slot_projects] FOR
[stg_point_program_point_program].dbo.slot_projects;
CREATE SYNONYM [dbo].[point_gadget_masters] FOR
[stg_point_program_point_program].dbo.point_gadget_masters;
CREATE SYNONYM [dbo].[point_exchange_rates] FOR
[stg_point_program_point_program].dbo.point_exchange_rates;
CREATE SYNONYM [dbo].[slot_details] FOR
[stg_point_program_point_program].dbo.slot_details;
CREATE SYNONYM [dbo].[slots] FOR
[stg_point_program_point_program].dbo.slots;
CREATE SYNONYM [dbo].[point_masters] FOR
[stg_point_program_point_program].dbo.point_masters;
CREATE SYNONYM [dbo].[point_master_details] FOR
[stg_point_program_point_program].dbo.point_master_details;
CREATE SYNONYM [dbo].[point_master_detail_points] FOR
[stg_point_program_point_program].dbo.point_master_detail_points;
CREATE SYNONYM [dbo].[point_campaign_masters] FOR
[stg_point_program_point_program].dbo.point_campaign_masters;
CREATE SYNONYM [dbo].[point_campaign_master_details] FOR
[stg_point_program_point_program].dbo.point_campaign_master_details;
CREATE SYNONYM [dbo].[omikuji] FOR
[stg_point_program_point_program].dbo.omikuji;
CREATE SYNONYM [dbo].[login_stamp_rally_details] FOR
[stg_point_program_point_program].dbo.login_stamp_rally_details;
CREATE SYNONYM [dbo].[login_stamp_rallies] FOR
[stg_point_program_point_program].dbo.login_stamp_rallies;
CREATE SYNONYM [dbo].[omikuji_details] FOR
[stg_point_program_point_program].dbo.omikuji_details;