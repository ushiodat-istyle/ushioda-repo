USE [wisdom]
GO

CREATE SYNONYM [dbo].[users] FOR
[stg_wisdom_wisdom].dbo.users;
CREATE SYNONYM [dbo].[c_question_state_histories] FOR
[stg_wisdom_wisdom].dbo.c_question_state_histories;
CREATE SYNONYM [dbo].[notifications] FOR
[stg_wisdom_wisdom].dbo.notifications;
CREATE SYNONYM [dbo].[answer_reply_archives] FOR
[stg_wisdom_wisdom].dbo.answer_reply_archives;
CREATE SYNONYM [dbo].[c_beautycoin_questions] FOR
[stg_wisdom_wisdom].dbo.c_beautycoin_questions;
CREATE SYNONYM [dbo].[c_beautycoin_question_experiences] FOR
[stg_wisdom_wisdom].dbo.c_beautycoin_question_experiences;
CREATE SYNONYM [dbo].[c_beautycoin_answers] FOR
[stg_wisdom_wisdom].dbo.c_beautycoin_answers;
CREATE SYNONYM [dbo].[c_beautycoin_answer_experiences] FOR
[stg_wisdom_wisdom].dbo.c_beautycoin_answer_experiences;
CREATE SYNONYM [dbo].[bb_contracts_bids_bk20170120] FOR
[stg_wisdom_wisdom].dbo.bb_contracts_bids_bk20170120;
CREATE SYNONYM [dbo].[bb_contracts_bids] FOR
[stg_wisdom_wisdom].dbo.bb_contracts_bids;
CREATE SYNONYM [dbo].[bb_contracts] FOR
[stg_wisdom_wisdom].dbo.bb_contracts;
CREATE SYNONYM [dbo].[bb_contract_bfc] FOR
[stg_wisdom_wisdom].dbo.bb_contract_bfc;
CREATE SYNONYM [dbo].[bb_answer_socials] FOR
[stg_wisdom_wisdom].dbo.bb_answer_socials;
CREATE SYNONYM [dbo].[bb_answer_drafts] FOR
[stg_wisdom_wisdom].dbo.bb_answer_drafts;
CREATE SYNONYM [dbo].[bb_answer_authors] FOR
[stg_wisdom_wisdom].dbo.bb_answer_authors;
CREATE SYNONYM [dbo].[audit_questions] FOR
[stg_wisdom_wisdom].dbo.audit_questions;
CREATE SYNONYM [dbo].[audit_answers] FOR
[stg_wisdom_wisdom].dbo.audit_answers;
CREATE SYNONYM [dbo].[audit_answer_replies] FOR
[stg_wisdom_wisdom].dbo.audit_answer_replies;
CREATE SYNONYM [dbo].[migrations] FOR
[stg_wisdom_wisdom].dbo.migrations;
CREATE SYNONYM [dbo].[categories] FOR
[stg_wisdom_wisdom].dbo.categories;
CREATE SYNONYM [dbo].[c_videos] FOR
[stg_wisdom_wisdom].dbo.c_videos;
CREATE SYNONYM [dbo].[c_category_relations] FOR
[stg_wisdom_wisdom].dbo.c_category_relations;
CREATE SYNONYM [dbo].[c_brand_question_articles] FOR
[stg_wisdom_wisdom].dbo.c_brand_question_articles;
CREATE SYNONYM [dbo].[c_brand_articles] FOR
[stg_wisdom_wisdom].dbo.c_brand_articles;
CREATE SYNONYM [dbo].[c_brand_answer_articles] FOR
[stg_wisdom_wisdom].dbo.c_brand_answer_articles;
CREATE SYNONYM [dbo].[bb_last_login_contracts] FOR
[stg_wisdom_wisdom].dbo.bb_last_login_contracts;
CREATE SYNONYM [dbo].[c_creatives] FOR
[stg_wisdom_wisdom].dbo.c_creatives;
CREATE SYNONYM [dbo].[c_coingetter_blacklists] FOR
[stg_wisdom_wisdom].dbo.c_coingetter_blacklists;
CREATE SYNONYM [dbo].[bb_ispot_sub_categories] FOR
[stg_wisdom_wisdom].dbo.bb_ispot_sub_categories;
CREATE SYNONYM [dbo].[bb_ispot_categories] FOR
[stg_wisdom_wisdom].dbo.bb_ispot_categories;
CREATE SYNONYM [dbo].[c_beautycoins] FOR
[stg_wisdom_wisdom].dbo.c_beautycoins;
CREATE SYNONYM [dbo].[c_enquete_users] FOR
[stg_wisdom_wisdom].dbo.c_enquete_users;
CREATE SYNONYM [dbo].[c_question_category_tags] FOR
[stg_wisdom_wisdom].dbo.c_question_category_tags;
CREATE SYNONYM [dbo].[c_points] FOR
[stg_wisdom_wisdom].dbo.c_points;
CREATE SYNONYM [dbo].[c_user_privacies] FOR
[stg_wisdom_wisdom].dbo.c_user_privacies;
CREATE SYNONYM [dbo].[c_total_points] FOR
[stg_wisdom_wisdom].dbo.c_total_points;
CREATE SYNONYM [dbo].[sub_categories] FOR
[stg_wisdom_wisdom].dbo.sub_categories;
CREATE SYNONYM [dbo].[storages] FOR
[stg_wisdom_wisdom].dbo.storages;
CREATE SYNONYM [dbo].[notification_users] FOR
[stg_wisdom_wisdom].dbo.notification_users;
CREATE SYNONYM [dbo].[user_identifiers] FOR
[stg_wisdom_wisdom].dbo.user_identifiers;
CREATE SYNONYM [dbo].[questions] FOR
[stg_wisdom_wisdom].dbo.questions;
CREATE SYNONYM [dbo].[bb_specialist_categories] FOR
[stg_wisdom_wisdom].dbo.bb_specialist_categories;
CREATE SYNONYM [dbo].[vendor_storages] FOR
[stg_wisdom_wisdom].dbo.vendor_storages;
CREATE SYNONYM [dbo].[question_tags] FOR
[stg_wisdom_wisdom].dbo.question_tags;
CREATE SYNONYM [dbo].[question_storages] FOR
[stg_wisdom_wisdom].dbo.question_storages;
CREATE SYNONYM [dbo].[question_experiences] FOR
[stg_wisdom_wisdom].dbo.question_experiences;
CREATE SYNONYM [dbo].[question_clips] FOR
[stg_wisdom_wisdom].dbo.question_clips;
CREATE SYNONYM [dbo].[question_categories] FOR
[stg_wisdom_wisdom].dbo.question_categories;
CREATE SYNONYM [dbo].[question_archives] FOR
[stg_wisdom_wisdom].dbo.question_archives;
CREATE SYNONYM [dbo].[question_accesses] FOR
[stg_wisdom_wisdom].dbo.question_accesses;
CREATE SYNONYM [dbo].[user_storages] FOR
[stg_wisdom_wisdom].dbo.user_storages;
CREATE SYNONYM [dbo].[c_question_ranks] FOR
[stg_wisdom_wisdom].dbo.c_question_ranks;
CREATE SYNONYM [dbo].[c_question_rank_categories] FOR
[stg_wisdom_wisdom].dbo.c_question_rank_categories;
CREATE SYNONYM [dbo].[c_question_rank_archives] FOR
[stg_wisdom_wisdom].dbo.c_question_rank_archives;
CREATE SYNONYM [dbo].[c_question_products] FOR
[stg_wisdom_wisdom].dbo.c_question_products;
CREATE SYNONYM [dbo].[c_question_notes] FOR
[stg_wisdom_wisdom].dbo.c_question_notes;
CREATE SYNONYM [dbo].[then_questions] FOR
[stg_wisdom_wisdom].dbo.then_questions;
CREATE SYNONYM [dbo].[answers] FOR
[stg_wisdom_wisdom].dbo.answers;
CREATE SYNONYM [dbo].[c_subsidiary_questions] FOR
[stg_wisdom_wisdom].dbo.c_subsidiary_questions;
CREATE SYNONYM [dbo].[c_recommend_questions] FOR
[stg_wisdom_wisdom].dbo.c_recommend_questions;
CREATE SYNONYM [dbo].[c_question_videos] FOR
[stg_wisdom_wisdom].dbo.c_question_videos;
CREATE SYNONYM [dbo].[c_question_states] FOR
[stg_wisdom_wisdom].dbo.c_question_states;
CREATE SYNONYM [dbo].[c_pickup_questions] FOR
[stg_wisdom_wisdom].dbo.c_pickup_questions;
CREATE SYNONYM [dbo].[c_enquetes] FOR
[stg_wisdom_wisdom].dbo.c_enquetes;
CREATE SYNONYM [dbo].[c_question_categories] FOR
[stg_wisdom_wisdom].dbo.c_question_categories;
CREATE SYNONYM [dbo].[c_question_brands] FOR
[stg_wisdom_wisdom].dbo.c_question_brands;
CREATE SYNONYM [dbo].[c_enquete_choices] FOR
[stg_wisdom_wisdom].dbo.c_enquete_choices;
CREATE SYNONYM [dbo].[answer_tags] FOR
[stg_wisdom_wisdom].dbo.answer_tags;
CREATE SYNONYM [dbo].[answer_storages] FOR
[stg_wisdom_wisdom].dbo.answer_storages;
CREATE SYNONYM [dbo].[c_answer_videos] FOR
[stg_wisdom_wisdom].dbo.c_answer_videos;
CREATE SYNONYM [dbo].[c_answer_states] FOR
[stg_wisdom_wisdom].dbo.c_answer_states;
CREATE SYNONYM [dbo].[c_answer_products] FOR
[stg_wisdom_wisdom].dbo.c_answer_products;
CREATE SYNONYM [dbo].[c_answer_notes] FOR
[stg_wisdom_wisdom].dbo.c_answer_notes;
CREATE SYNONYM [dbo].[c_answer_labels] FOR
[stg_wisdom_wisdom].dbo.c_answer_labels;
CREATE SYNONYM [dbo].[c_answer_brands] FOR
[stg_wisdom_wisdom].dbo.c_answer_brands;
CREATE SYNONYM [dbo].[answer_replies] FOR
[stg_wisdom_wisdom].dbo.answer_replies;
CREATE SYNONYM [dbo].[answer_experiences] FOR
[stg_wisdom_wisdom].dbo.answer_experiences;
CREATE SYNONYM [dbo].[answer_archives] FOR
[stg_wisdom_wisdom].dbo.answer_archives;
CREATE SYNONYM [dbo].[anonymous_question_experiences] FOR
[stg_wisdom_wisdom].dbo.anonymous_question_experiences;
CREATE SYNONYM [dbo].[anonymous_answers] FOR
[stg_wisdom_wisdom].dbo.anonymous_answers;
CREATE SYNONYM [dbo].[then_answers] FOR
[stg_wisdom_wisdom].dbo.then_answers;
CREATE SYNONYM [dbo].[sage_question_experiences] FOR
[stg_wisdom_wisdom].dbo.sage_question_experiences;
CREATE SYNONYM [dbo].[sage_answers] FOR
[stg_wisdom_wisdom].dbo.sage_answers;
CREATE SYNONYM [dbo].[sage_answer_experiences] FOR
[stg_wisdom_wisdom].dbo.sage_answer_experiences;
CREATE SYNONYM [dbo].[anonymous_answer_experiences] FOR
[stg_wisdom_wisdom].dbo.anonymous_answer_experiences;