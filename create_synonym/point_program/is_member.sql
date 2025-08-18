USE [is_member]
GO

CREATE SYNONYM [dbo].[member_agreement_flags] FOR
[stg_cosme_is_member].dbo.member_agreement_flags;
CREATE SYNONYM [dbo].[mbl_mailmagazines] FOR
[stg_cosme_is_member].dbo.mbl_mailmagazines;
CREATE SYNONYM [dbo].[master_countries] FOR
[stg_cosme_is_member].dbo.master_countries;
CREATE SYNONYM [dbo].[map_cosme_user_ids] FOR
[stg_cosme_is_member].dbo.map_cosme_user_ids;
CREATE SYNONYM [dbo].[map_career_user_ids] FOR
[stg_cosme_is_member].dbo.map_career_user_ids;
CREATE SYNONYM [dbo].[map_career_prefecture_ids] FOR
[stg_cosme_is_member].dbo.map_career_prefecture_ids;
CREATE SYNONYM [dbo].[jobs] FOR
[stg_cosme_is_member].dbo.jobs;
CREATE SYNONYM [dbo].[is_member_tracking_infos] FOR
[stg_cosme_is_member].dbo.is_member_tracking_infos;
CREATE SYNONYM [dbo].[is_auth_tokens] FOR
[stg_cosme_is_member].dbo.is_auth_tokens;
CREATE SYNONYM [dbo].[is_auth_error_infos] FOR
[stg_cosme_is_member].dbo.is_auth_error_infos;
CREATE SYNONYM [dbo].[is_auth_codes_bk20170126] FOR
[stg_cosme_is_member].dbo.is_auth_codes_bk20170126;
CREATE SYNONYM [dbo].[is_auth_codes] FOR
[stg_cosme_is_member].dbo.is_auth_codes;
CREATE SYNONYM [dbo].[ios_trials_sannomiyah_20180823] FOR
[stg_cosme_is_member].dbo.ios_trials_sannomiyah_20180823;
CREATE SYNONYM [dbo].[ios_trials] FOR
[stg_cosme_is_member].dbo.ios_trials;
CREATE SYNONYM [dbo].[invalid_mail_domains] FOR
[stg_cosme_is_member].dbo.invalid_mail_domains;
CREATE SYNONYM [dbo].[insert_user_data_by_store] FOR
[stg_cosme_is_member].dbo.insert_user_data_by_store;
CREATE SYNONYM [dbo].[insert_service_id_ispot] FOR
[stg_cosme_is_member].dbo.insert_service_id_ispot;
CREATE SYNONYM [dbo].[his_receive_mail_types] FOR
[stg_cosme_is_member].dbo.his_receive_mail_types;
CREATE SYNONYM [dbo].[his_profiles] FOR
[stg_cosme_is_member].dbo.his_profiles;
CREATE SYNONYM [dbo].[his_premium_members] FOR
[stg_cosme_is_member].dbo.his_premium_members;
CREATE SYNONYM [dbo].[his_permissions] FOR
[stg_cosme_is_member].dbo.his_permissions;
CREATE SYNONYM [dbo].[his_members] FOR
[stg_cosme_is_member].dbo.his_members;
CREATE SYNONYM [dbo].[his_member_email_ybs] FOR
[stg_cosme_is_member].dbo.his_member_email_ybs;
CREATE SYNONYM [dbo].[his_member_devices] FOR
[stg_cosme_is_member].dbo.his_member_devices;
CREATE SYNONYM [dbo].[his_logins] FOR
[stg_cosme_is_member].dbo.his_logins;
CREATE SYNONYM [dbo].[his_googleapp_billings] FOR
[stg_cosme_is_member].dbo.his_googleapp_billings;
CREATE SYNONYM [dbo].[his_facebook_oauths] FOR
[stg_cosme_is_member].dbo.his_facebook_oauths;
CREATE SYNONYM [dbo].[his_credit_states] FOR
[stg_cosme_is_member].dbo.his_credit_states;
CREATE SYNONYM [dbo].[his_column_ranking] FOR
[stg_cosme_is_member].dbo.his_column_ranking;
CREATE SYNONYM [dbo].[his_column_magazines] FOR
[stg_cosme_is_member].dbo.his_column_magazines;
CREATE SYNONYM [dbo].[his_column_kiyaku] FOR
[stg_cosme_is_member].dbo.his_column_kiyaku;
CREATE SYNONYM [dbo].[his_column_base] FOR
[stg_cosme_is_member].dbo.his_column_base;
CREATE SYNONYM [dbo].[his_auth_phone_numbers] FOR
[stg_cosme_is_member].dbo.his_auth_phone_numbers;
CREATE SYNONYM [dbo].[his_asatoku_magazines] FOR
[stg_cosme_is_member].dbo.his_asatoku_magazines;
CREATE SYNONYM [dbo].[his_appstore_receipts] FOR
[stg_cosme_is_member].dbo.his_appstore_receipts;
CREATE SYNONYM [dbo].[googleapp_billings] FOR
[stg_cosme_is_member].dbo.googleapp_billings;
CREATE SYNONYM [dbo].[error_messages] FOR
[stg_cosme_is_member].dbo.error_messages;
CREATE SYNONYM [dbo].[email_changes_bk20180322] FOR
[stg_cosme_is_member].dbo.email_changes_bk20180322;
CREATE SYNONYM [dbo].[email_changes] FOR
[stg_cosme_is_member].dbo.email_changes;
CREATE SYNONYM [dbo].[duplicate_registration_error_infos] FOR
[stg_cosme_is_member].dbo.duplicate_registration_error_infos;
CREATE SYNONYM [dbo].[domains] FOR
[stg_cosme_is_member].dbo.domains;
CREATE SYNONYM [dbo].[credit_states] FOR
[stg_cosme_is_member].dbo.credit_states;
CREATE SYNONYM [dbo].[credit_state_summaries] FOR
[stg_cosme_is_member].dbo.credit_state_summaries;
CREATE SYNONYM [dbo].[credit_api_trackings] FOR
[stg_cosme_is_member].dbo.credit_api_trackings;
CREATE SYNONYM [dbo].[cosmecom_mobileuser] FOR
[stg_cosme_is_member].dbo.cosmecom_mobileuser;
CREATE SYNONYM [dbo].[columns] FOR
[stg_cosme_is_member].dbo.columns;
CREATE SYNONYM [dbo].[channel_to_entries] FOR
[stg_cosme_is_member].dbo.channel_to_entries;
CREATE SYNONYM [dbo].[careers] FOR
[stg_cosme_is_member].dbo.careers;
CREATE SYNONYM [dbo].[blacklist_refs] FOR
[stg_cosme_is_member].dbo.blacklist_refs;
CREATE SYNONYM [dbo].[blacklist_member_admin_infos] FOR
[stg_cosme_is_member].dbo.blacklist_member_admin_infos;
CREATE SYNONYM [dbo].[black_members] FOR
[stg_cosme_is_member].dbo.black_members;
CREATE SYNONYM [dbo].[black_alliance_members] FOR
[stg_cosme_is_member].dbo.black_alliance_members;
CREATE SYNONYM [dbo].[asahi_connect_infos] FOR
[stg_cosme_is_member].dbo.asahi_connect_infos;
CREATE SYNONYM [dbo].[appstore_receipts] FOR
[stg_cosme_is_member].dbo.appstore_receipts;
CREATE SYNONYM [dbo].[app_uuid_keys] FOR
[stg_cosme_is_member].dbo.app_uuid_keys;
CREATE SYNONYM [dbo].[app_premium_trials] FOR
[stg_cosme_is_member].dbo.app_premium_trials;
CREATE SYNONYM [dbo].[app_bidmsg_permissions] FOR
[stg_cosme_is_member].dbo.app_bidmsg_permissions;
CREATE SYNONYM [dbo].[api_scopes] FOR
[stg_cosme_is_member].dbo.api_scopes;
CREATE SYNONYM [dbo].[api_admin_users] FOR
[stg_cosme_is_member].dbo.api_admin_users;
CREATE SYNONYM [dbo].[activation_data] FOR
[stg_cosme_is_member].dbo.activation_data;
CREATE SYNONYM [dbo].[_bk_asatoku_magazines] FOR
[stg_cosme_is_member].dbo._bk_asatoku_magazines;
CREATE SYNONYM [dbo].[pc_mailmagazines] FOR
[stg_cosme_is_member].dbo.pc_mailmagazines;
CREATE SYNONYM [dbo].[payment_types] FOR
[stg_cosme_is_member].dbo.payment_types;
CREATE SYNONYM [dbo].[passwords] FOR
[stg_cosme_is_member].dbo.passwords;
CREATE SYNONYM [dbo].[password_remind_info] FOR
[stg_cosme_is_member].dbo.password_remind_info;
CREATE SYNONYM [dbo].[one_time_tokens] FOR
[stg_cosme_is_member].dbo.one_time_tokens;
CREATE SYNONYM [dbo].[ng_passwords] FOR
[stg_cosme_is_member].dbo.ng_passwords;
CREATE SYNONYM [dbo].[morning_is_member_2016112815] FOR
[stg_cosme_is_member].dbo.morning_is_member_2016112815;
CREATE SYNONYM [dbo].[morning_is_member_2016112414] FOR
[stg_cosme_is_member].dbo.morning_is_member_2016112414;
CREATE SYNONYM [dbo].[morning_is_member_2016112214] FOR
[stg_cosme_is_member].dbo.morning_is_member_2016112214;
CREATE SYNONYM [dbo].[premium_member_payment_changes] FOR
[stg_cosme_is_member].dbo.premium_member_payment_changes;
CREATE SYNONYM [dbo].[prefectures] FOR
[stg_cosme_is_member].dbo.prefectures;
CREATE SYNONYM [dbo].[postal_mails] FOR
[stg_cosme_is_member].dbo.postal_mails;
CREATE SYNONYM [dbo].[postal_codes] FOR
[stg_cosme_is_member].dbo.postal_codes;
CREATE SYNONYM [dbo].[pointapi_user_devices] FOR
[stg_cosme_is_member].dbo.pointapi_user_devices;
CREATE SYNONYM [dbo].[pointapi_services] FOR
[stg_cosme_is_member].dbo.pointapi_services;
CREATE SYNONYM [dbo].[pointapi_audit_info] FOR
[stg_cosme_is_member].dbo.pointapi_audit_info;
CREATE SYNONYM [dbo].[pfapi_audit_info] FOR
[stg_cosme_is_member].dbo.pfapi_audit_info;
CREATE SYNONYM [dbo].[pfapi_access_devices] FOR
[stg_cosme_is_member].dbo.pfapi_access_devices;
CREATE SYNONYM [dbo].[pfapi_access_apps] FOR
[stg_cosme_is_member].dbo.pfapi_access_apps;
CREATE SYNONYM [dbo].[personal_authes] FOR
[stg_cosme_is_member].dbo.personal_authes;
CREATE SYNONYM [dbo].[member_risks] FOR
[stg_cosme_is_member].dbo.member_risks;
CREATE SYNONYM [dbo].[member_mail_deliveries_20221028] FOR
[stg_cosme_is_member].dbo.member_mail_deliveries_20221028;
CREATE SYNONYM [dbo].[member_mail_deliveries] FOR
[stg_cosme_is_member].dbo.member_mail_deliveries;
CREATE SYNONYM [dbo].[audit_types] FOR
[stg_cosme_is_member].dbo.audit_types;
CREATE SYNONYM [dbo].[premium_members_20180228] FOR
[stg_cosme_is_member].dbo.premium_members_20180228;
CREATE SYNONYM [dbo].[user_rp_relations] FOR
[stg_cosme_is_member].dbo.user_rp_relations;
CREATE SYNONYM [dbo].[user_id] FOR
[stg_cosme_is_member].dbo.user_id;
CREATE SYNONYM [dbo].[trial_histories] FOR
[stg_cosme_is_member].dbo.trial_histories;
CREATE SYNONYM [dbo].[trial_campaigns] FOR
[stg_cosme_is_member].dbo.trial_campaigns;
CREATE SYNONYM [dbo].[token_scope_relations] FOR
[stg_cosme_is_member].dbo.token_scope_relations;
CREATE SYNONYM [dbo].[tmp_201205_mail_members] FOR
[stg_cosme_is_member].dbo.tmp_201205_mail_members;
CREATE SYNONYM [dbo].[social_users_bk20170705] FOR
[stg_cosme_is_member].dbo.social_users_bk20170705;
CREATE SYNONYM [dbo].[social_users] FOR
[stg_cosme_is_member].dbo.social_users;
CREATE SYNONYM [dbo].[sites] FOR
[stg_cosme_is_member].dbo.sites;
CREATE SYNONYM [dbo].[services] FOR
[stg_cosme_is_member].dbo.services;
CREATE SYNONYM [dbo].[service_entries] FOR
[stg_cosme_is_member].dbo.service_entries;
CREATE SYNONYM [dbo].[schema_migrations] FOR
[stg_cosme_is_member].dbo.schema_migrations;
CREATE SYNONYM [dbo].[rp_scope_relations] FOR
[stg_cosme_is_member].dbo.rp_scope_relations;
CREATE SYNONYM [dbo].[retry_cancel_members] FOR
[stg_cosme_is_member].dbo.retry_cancel_members;
CREATE SYNONYM [dbo].[resume_session_info] FOR
[stg_cosme_is_member].dbo.resume_session_info;
CREATE SYNONYM [dbo].[relying_party_sites] FOR
[stg_cosme_is_member].dbo.relying_party_sites;
CREATE SYNONYM [dbo].[relying_party_details] FOR
[stg_cosme_is_member].dbo.relying_party_details;
CREATE SYNONYM [dbo].[relying_party_contents] FOR
[stg_cosme_is_member].dbo.relying_party_contents;
CREATE SYNONYM [dbo].[relying_parties] FOR
[stg_cosme_is_member].dbo.relying_parties;
CREATE SYNONYM [dbo].[reasons] FOR
[stg_cosme_is_member].dbo.reasons;
CREATE SYNONYM [dbo].[rakuten_payment_infos] FOR
[stg_cosme_is_member].dbo.rakuten_payment_infos;
CREATE SYNONYM [dbo].[profiles] FOR
[stg_cosme_is_member].dbo.profiles;
CREATE SYNONYM [dbo].[receive_mail_types] FOR
[stg_cosme_is_member].dbo.receive_mail_types;
CREATE SYNONYM [dbo].[premium_members] FOR
[stg_cosme_is_member].dbo.premium_members;
CREATE SYNONYM [dbo].[asatoku_magazines] FOR
[stg_cosme_is_member].dbo.asatoku_magazines;
CREATE SYNONYM [dbo].[member_email_ybs] FOR
[stg_cosme_is_member].dbo.member_email_ybs;
CREATE SYNONYM [dbo].[member_devices] FOR
[stg_cosme_is_member].dbo.member_devices;
CREATE SYNONYM [dbo].[permissions] FOR
[stg_cosme_is_member].dbo.permissions;
CREATE SYNONYM [dbo].[members] FOR
[stg_cosme_is_member].dbo.members;
CREATE SYNONYM [dbo].[auth_phone_numbers] FOR
[stg_cosme_is_member].dbo.auth_phone_numbers;
CREATE SYNONYM [dbo].[facebook_oauths] FOR
[stg_cosme_is_member].dbo.facebook_oauths;