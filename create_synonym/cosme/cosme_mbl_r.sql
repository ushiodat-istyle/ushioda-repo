USE [cosme_mbl_r]
GO

CREATE SYNONYM [dbo].[yahoo_premium_members] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.yahoo_premium_members;
CREATE SYNONYM [dbo].[yahoo_premium_member_tokens] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.yahoo_premium_member_tokens;
CREATE SYNONYM [dbo].[vodafone_uid_user] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.vodafone_uid_user;
CREATE SYNONYM [dbo].[vodafone_mailaddress] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.vodafone_mailaddress;
CREATE SYNONYM [dbo].[vodafone_charge_uid] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.vodafone_charge_uid;
CREATE SYNONYM [dbo].[vodafone_charge_smr] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.vodafone_charge_smr;
CREATE SYNONYM [dbo].[usr025] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.usr025;
CREATE SYNONYM [dbo].[softbank_charge_uid_sync_changes] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.softbank_charge_uid_sync_changes;
CREATE SYNONYM [dbo].[smb_tracking_info] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.smb_tracking_info;
CREATE SYNONYM [dbo].[smb_payment_softbank_history] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.smb_payment_softbank_history;
CREATE SYNONYM [dbo].[smb_payment_softbank] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.smb_payment_softbank;
CREATE SYNONYM [dbo].[smb_payment_docomo_token_history] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.smb_payment_docomo_token_history;
CREATE SYNONYM [dbo].[smb_payment_docomo_token] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.smb_payment_docomo_token;
CREATE SYNONYM [dbo].[smb_payment_docomo_history] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.smb_payment_docomo_history;
CREATE SYNONYM [dbo].[smb_payment_docomo] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.smb_payment_docomo;
CREATE SYNONYM [dbo].[smb_payment_au_history] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.smb_payment_au_history;
CREATE SYNONYM [dbo].[smb_payment_au] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.smb_payment_au;
CREATE SYNONYM [dbo].[smb_afl_tracking_info] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.smb_afl_tracking_info;
CREATE SYNONYM [dbo].[review_ref] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.review_ref;
CREATE SYNONYM [dbo].[review_image] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.review_image;
CREATE SYNONYM [dbo].[review_count] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.review_count;
CREATE SYNONYM [dbo].[review] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.review;
CREATE SYNONYM [dbo].[qa_theme_question] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.qa_theme_question;
CREATE SYNONYM [dbo].[qa_theme] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.qa_theme;
CREATE SYNONYM [dbo].[qa_respondent] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.qa_respondent;
CREATE SYNONYM [dbo].[qa] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.qa;
CREATE SYNONYM [dbo].[mblopn_selected_total] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_selected_total;
CREATE SYNONYM [dbo].[mblopn_selected_effect] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_selected_effect;
CREATE SYNONYM [dbo].[mblopn_selected_channel] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_selected_channel;
CREATE SYNONYM [dbo].[mblopn_payment_docomo_registration] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_payment_docomo_registration;
CREATE SYNONYM [dbo].[mblopn_payment_docomo] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_payment_docomo;
CREATE SYNONYM [dbo].[mblopn_pay_docomo] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_pay_docomo;
CREATE SYNONYM [dbo].[mblopn_pay_contents] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_pay_contents;
CREATE SYNONYM [dbo].[mblopn_mst_magazine] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_mst_magazine;
CREATE SYNONYM [dbo].[mblopn_member_registration] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_member_registration;
CREATE SYNONYM [dbo].[mblopn_member_my_design] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_member_my_design;
CREATE SYNONYM [dbo].[mblopn_member_mbl_magazine] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_member_mbl_magazine;
CREATE SYNONYM [dbo].[mblopn_member_fee_plan] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_member_fee_plan;
CREATE SYNONYM [dbo].[mblopn_member_auto_login] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_member_auto_login;
CREATE SYNONYM [dbo].[mblopn_mbl_item_class_item] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_mbl_item_class_item;
CREATE SYNONYM [dbo].[mblopn_mbl_item_class] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_mbl_item_class;
CREATE SYNONYM [dbo].[mblopn_item_effect] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_item_effect;
CREATE SYNONYM [dbo].[mblopn_inq_uid] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_inq_uid;
CREATE SYNONYM [dbo].[mblopn_imode_charge_smr] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_imode_charge_smr;
CREATE SYNONYM [dbo].[mblopn_imode_charge_month_smr] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_imode_charge_month_smr;
CREATE SYNONYM [dbo].[mblopn_favorite] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_favorite;
CREATE SYNONYM [dbo].[mblopn_effect] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_effect;
CREATE SYNONYM [dbo].[mblopn_cosmecom_link] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_cosmecom_link;
CREATE SYNONYM [dbo].[mblopn_color] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_color;
CREATE SYNONYM [dbo].[mblopn_char_color] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_char_color;
CREATE SYNONYM [dbo].[mblopn_brand_tieup3] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_brand_tieup3;
CREATE SYNONYM [dbo].[mblopn_brand_tieup2] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_brand_tieup2;
CREATE SYNONYM [dbo].[mblopn_brand_tieup] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_brand_tieup;
CREATE SYNONYM [dbo].[mblopn_brand_pickup] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_brand_pickup;
CREATE SYNONYM [dbo].[mblopn_brand_info] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mblopn_brand_info;
CREATE SYNONYM [dbo].[mbl_pts_week_item] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_pts_week_item;
CREATE SYNONYM [dbo].[mbl_pts_week_class] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_pts_week_class;
CREATE SYNONYM [dbo].[mbl_pit005] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_pit005;
CREATE SYNONYM [dbo].[mbl_pit004_BK] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_pit004_BK;
CREATE SYNONYM [dbo].[mbl_pit004] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_pit004;
CREATE SYNONYM [dbo].[mbl_pit003_BK] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_pit003_BK;
CREATE SYNONYM [dbo].[mbl_pit003] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_pit003;
CREATE SYNONYM [dbo].[mbl_pit002_BK] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_pit002_BK;
CREATE SYNONYM [dbo].[mbl_pit002] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_pit002;
CREATE SYNONYM [dbo].[mbl_pit001_BK] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_pit001_BK;
CREATE SYNONYM [dbo].[mbl_pit001] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_pit001;
CREATE SYNONYM [dbo].[mbl_mst_beauty_on_tv_category] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_mst_beauty_on_tv_category;
CREATE SYNONYM [dbo].[mbl_charge_ref] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_charge_ref;
CREATE SYNONYM [dbo].[mbl_beauty_on_tv] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mbl_beauty_on_tv;
CREATE SYNONYM [dbo].[maker] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.maker;
CREATE SYNONYM [dbo].[kwp] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.kwp;
CREATE SYNONYM [dbo].[item] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.item;
CREATE SYNONYM [dbo].[imode_uid_user] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_uid_user;
CREATE SYNONYM [dbo].[imode_uid_sync_changes] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_uid_sync_changes;
CREATE SYNONYM [dbo].[imode_uid] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_uid;
CREATE SYNONYM [dbo].[imode_try_charge_uid] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_try_charge_uid;
CREATE SYNONYM [dbo].[imode_try_charge_smr] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_try_charge_smr;
CREATE SYNONYM [dbo].[imode_try_charge_month_smr] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_try_charge_month_smr;
CREATE SYNONYM [dbo].[imode_terminal_info] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_terminal_info;
CREATE SYNONYM [dbo].[imode_secret_code] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_secret_code;
CREATE SYNONYM [dbo].[imode_mailaddress] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_mailaddress;
CREATE SYNONYM [dbo].[imode_charge_uid_sync_changes] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_charge_uid_sync_changes;
CREATE SYNONYM [dbo].[imode_charge_uid] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_charge_uid;
CREATE SYNONYM [dbo].[imode_charge_smr] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_charge_smr;
CREATE SYNONYM [dbo].[imode_charge_month_smr] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.imode_charge_month_smr;
CREATE SYNONYM [dbo].[heavy_sellershop] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.heavy_sellershop;
CREATE SYNONYM [dbo].[beauty_news_layout] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.beauty_news_layout;
CREATE SYNONYM [dbo].[beauty_news_image_gallery] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.beauty_news_image_gallery;
CREATE SYNONYM [dbo].[beauty_news_base] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.beauty_news_base;
CREATE SYNONYM [dbo].[au_uid_user] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.au_uid_user;
CREATE SYNONYM [dbo].[au_mailaddress] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.au_mailaddress;
CREATE SYNONYM [dbo].[au_charge_uid_sync_changes] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.au_charge_uid_sync_changes;
CREATE SYNONYM [dbo].[au_charge_uid] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.au_charge_uid;
CREATE SYNONYM [dbo].[au_charge_smr] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.au_charge_smr;
CREATE SYNONYM [dbo].[au_charge_month_smr] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.au_charge_month_smr;
CREATE SYNONYM [dbo].[astro_fortunetelling] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.astro_fortunetelling;
CREATE SYNONYM [dbo].[astro_fortune_detail] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.astro_fortune_detail;
CREATE SYNONYM [dbo].[astro_fortune] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.astro_fortune;
CREATE SYNONYM [dbo].[beauty_news_product_info] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.beauty_news_product_info;
CREATE SYNONYM [dbo].[beauty_news_product_images] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.beauty_news_product_images;
CREATE SYNONYM [dbo].[bst004] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.bst004;
CREATE SYNONYM [dbo].[ecs_pv_info] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.ecs_pv_info;
CREATE SYNONYM [dbo].[ecs_point_info] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.ecs_point_info;
CREATE SYNONYM [dbo].[charge_white_model] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.charge_white_model;
CREATE SYNONYM [dbo].[charge_quit_enq] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.charge_quit_enq;
CREATE SYNONYM [dbo].[charge_black_model] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.charge_black_model;
CREATE SYNONYM [dbo].[bst008] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.bst008;
CREATE SYNONYM [dbo].[member_info] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.member_info;
CREATE SYNONYM [dbo].[afl_tracking_info] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.afl_tracking_info;
CREATE SYNONYM [dbo].[product_buyinfo] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.product_buyinfo;
CREATE SYNONYM [dbo].[product_item2] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.product_item2;
CREATE SYNONYM [dbo].[member_login] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.member_login;
CREATE SYNONYM [dbo].[present] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.present;
CREATE SYNONYM [dbo].[premium_cancel_enquetes] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.premium_cancel_enquetes;
CREATE SYNONYM [dbo].[personal_info_last_login] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.personal_info_last_login;
CREATE SYNONYM [dbo].[payment_tracking_infos] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.payment_tracking_infos;
CREATE SYNONYM [dbo].[mst_skin] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mst_skin;
CREATE SYNONYM [dbo].[mst_sellchannel] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mst_sellchannel;
CREATE SYNONYM [dbo].[mst_prefecture] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mst_prefecture;
CREATE SYNONYM [dbo].[mst_hairvolume] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mst_hairvolume;
CREATE SYNONYM [dbo].[mst_hairtype] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mst_hairtype;
CREATE SYNONYM [dbo].[mst_astro] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.mst_astro;
CREATE SYNONYM [dbo].[member_password] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.member_password;
CREATE SYNONYM [dbo].[member_mailaddress] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.member_mailaddress;
CREATE SYNONYM [dbo].[member_introduction] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.member_introduction;
CREATE SYNONYM [dbo].[member_address] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.member_address;
CREATE SYNONYM [dbo].[heavy_seller] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.heavy_seller;
CREATE SYNONYM [dbo].[member_favoriteuser] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.member_favoriteuser;
CREATE SYNONYM [dbo].[bst005] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.bst005;
CREATE SYNONYM [dbo].[astro_comment] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.astro_comment;
CREATE SYNONYM [dbo].[brand] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.brand;
CREATE SYNONYM [dbo].[beauty_news] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.beauty_news;
CREATE SYNONYM [dbo].[brand_pr] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.brand_pr;
CREATE SYNONYM [dbo].[member_favoritebrand] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.member_favoritebrand;
CREATE SYNONYM [dbo].[product] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.product;
CREATE SYNONYM [dbo].[product_reviewcount_avg] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.product_reviewcount_avg;
CREATE SYNONYM [dbo].[product_pricecapacity] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.product_pricecapacity;
CREATE SYNONYM [dbo].[heavy_sellerranking] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.heavy_sellerranking;
CREATE SYNONYM [dbo].[product_item] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.product_item;
CREATE SYNONYM [dbo].[product_exp] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.product_exp;
CREATE SYNONYM [dbo].[product_effect] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.product_effect;
CREATE SYNONYM [dbo].[product_detailexistence] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.product_detailexistence;
CREATE SYNONYM [dbo].[product_availableinfo] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.product_availableinfo;
CREATE SYNONYM [dbo].[product_additionalinfo] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.product_additionalinfo;
CREATE SYNONYM [dbo].[present_product] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.present_product;
CREATE SYNONYM [dbo].[member_checkproduct] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.member_checkproduct;
CREATE SYNONYM [dbo].[beauty_news_product] FOR
[stg_cosme_mbl_r_cosme_mbl_r].dbo.beauty_news_product;