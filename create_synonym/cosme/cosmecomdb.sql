USE [cosmecomdb]
GO

CREATE SYNONYM [dbo].[order_conf_info] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_conf_info;
CREATE SYNONYM [dbo].[item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item;
CREATE SYNONYM [dbo].[cash_on_delivery_ng] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cash_on_delivery_ng;
CREATE SYNONYM [dbo].[member_blacklist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_blacklist;
CREATE SYNONYM [dbo].[MEMBER_HEAVY_PURCHASE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MEMBER_HEAVY_PURCHASE;
CREATE SYNONYM [dbo].[order_add_info_rakuten] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_add_info_rakuten;
CREATE SYNONYM [dbo].[order_info_postpay] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_info_postpay;
CREATE SYNONYM [dbo].[UNJUST_ORDER_ITEM] FOR
[stg_cosmecomdb_cosmecomdb].dbo.UNJUST_ORDER_ITEM;
CREATE SYNONYM [dbo].[CREDIT_CARD_SETTLE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.CREDIT_CARD_SETTLE;
CREATE SYNONYM [dbo].[ORDER_DETAIL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ORDER_DETAIL;
CREATE SYNONYM [dbo].[AFFILIATE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.AFFILIATE;
CREATE SYNONYM [dbo].[豬∝��蜈ゾ FOR
[stg_cosmecomdb_cosmecomdb].dbo.豬∝��蜈ゾ;
CREATE SYNONYM [dbo].[謖��ｮ壽悄髢謎ｸｭ縺ｫ繝ｭ繧ｰ繧､繝ｳ縺ｮ縺ゅｋUID繧｢繝励Μ)_2020_08_14 2)] FOR
[stg_cosmecomdb_cosmecomdb].dbo.謖��ｮ壽悄髢謎ｸｭ縺ｫ繝ｭ繧ｰ繧､繝ｳ縺ｮ縺ゅｋUID繧｢繝励Μ)_2020_08_14 2);
CREATE SYNONYM [dbo].[ZIP] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ZIP;
CREATE SYNONYM [dbo].[yconnect_account] FOR
[stg_cosmecomdb_cosmecomdb].dbo.yconnect_account;
CREATE SYNONYM [dbo].[yconnect_access_token] FOR
[stg_cosmecomdb_cosmecomdb].dbo.yconnect_access_token;
CREATE SYNONYM [dbo].[yahoo_brand] FOR
[stg_cosmecomdb_cosmecomdb].dbo.yahoo_brand;
CREATE SYNONYM [dbo].[work_ec_orders] FOR
[stg_cosmecomdb_cosmecomdb].dbo.work_ec_orders;
CREATE SYNONYM [dbo].[WHOLESALE_ITEM_REL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.WHOLESALE_ITEM_REL;
CREATE SYNONYM [dbo].[WHOLESALE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.WHOLESALE;
CREATE SYNONYM [dbo].[warehouse_stock_history_header] FOR
[stg_cosmecomdb_cosmecomdb].dbo.warehouse_stock_history_header;
CREATE SYNONYM [dbo].[warehouse_stock_history] FOR
[stg_cosmecomdb_cosmecomdb].dbo.warehouse_stock_history;
CREATE SYNONYM [dbo].[warehouse_io_detail] FOR
[stg_cosmecomdb_cosmecomdb].dbo.warehouse_io_detail;
CREATE SYNONYM [dbo].[warehouse_io] FOR
[stg_cosmecomdb_cosmecomdb].dbo.warehouse_io;
CREATE SYNONYM [dbo].[warehouse_delivery] FOR
[stg_cosmecomdb_cosmecomdb].dbo.warehouse_delivery;
CREATE SYNONYM [dbo].[warehouse] FOR
[stg_cosmecomdb_cosmecomdb].dbo.warehouse;
CREATE SYNONYM [dbo].[vote_option] FOR
[stg_cosmecomdb_cosmecomdb].dbo.vote_option;
CREATE SYNONYM [dbo].[vote_comment] FOR
[stg_cosmecomdb_cosmecomdb].dbo.vote_comment;
CREATE SYNONYM [dbo].[vote_answer] FOR
[stg_cosmecomdb_cosmecomdb].dbo.vote_answer;
CREATE SYNONYM [dbo].[vote] FOR
[stg_cosmecomdb_cosmecomdb].dbo.vote;
CREATE SYNONYM [dbo].[usp_adm_ord_dtl_04_log] FOR
[stg_cosmecomdb_cosmecomdb].dbo.usp_adm_ord_dtl_04_log;
CREATE SYNONYM [dbo].[transfer_stock_request_item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.transfer_stock_request_item;
CREATE SYNONYM [dbo].[transfer_stock_request] FOR
[stg_cosmecomdb_cosmecomdb].dbo.transfer_stock_request;
CREATE SYNONYM [dbo].[transactionId_2] FOR
[stg_cosmecomdb_cosmecomdb].dbo.transactionId_2;
CREATE SYNONYM [dbo].[transactionId_1] FOR
[stg_cosmecomdb_cosmecomdb].dbo.transactionId_1;
CREATE SYNONYM [dbo].[TOP_PAGE_RECOMMEND] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TOP_PAGE_RECOMMEND;
CREATE SYNONYM [dbo].[TOP_PAGE_RANKING_CATEGORY] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TOP_PAGE_RANKING_CATEGORY;
CREATE SYNONYM [dbo].[top_page_ranking] FOR
[stg_cosmecomdb_cosmecomdb].dbo.top_page_ranking;
CREATE SYNONYM [dbo].[TOP_PAGE_NEWS] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TOP_PAGE_NEWS;
CREATE SYNONYM [dbo].[top_page_mobile_ranking_category] FOR
[stg_cosmecomdb_cosmecomdb].dbo.top_page_mobile_ranking_category;
CREATE SYNONYM [dbo].[member_category_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_category_rel;
CREATE SYNONYM [dbo].[REASONABLE_STOCK_UPDATE_ITEM] FOR
[stg_cosmecomdb_cosmecomdb].dbo.REASONABLE_STOCK_UPDATE_ITEM;
CREATE SYNONYM [dbo].[REASONABLE_STOCK_UPDATE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.REASONABLE_STOCK_UPDATE;
CREATE SYNONYM [dbo].[ranking_mall] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ranking_mall;
CREATE SYNONYM [dbo].[ranking_2012] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ranking_2012;
CREATE SYNONYM [dbo].[RANKING] FOR
[stg_cosmecomdb_cosmecomdb].dbo.RANKING;
CREATE SYNONYM [dbo].[rakuten_tag] FOR
[stg_cosmecomdb_cosmecomdb].dbo.rakuten_tag;
CREATE SYNONYM [dbo].[RAKUTEN_STOCK_SYNC_OMIT] FOR
[stg_cosmecomdb_cosmecomdb].dbo.RAKUTEN_STOCK_SYNC_OMIT;
CREATE SYNONYM [dbo].[RAKUTEN_DIRECTORY] FOR
[stg_cosmecomdb_cosmecomdb].dbo.RAKUTEN_DIRECTORY;
CREATE SYNONYM [dbo].[rakuten_brand] FOR
[stg_cosmecomdb_cosmecomdb].dbo.rakuten_brand;
CREATE SYNONYM [dbo].[pv] FOR
[stg_cosmecomdb_cosmecomdb].dbo.pv;
CREATE SYNONYM [dbo].[pure_stock] FOR
[stg_cosmecomdb_cosmecomdb].dbo.pure_stock;
CREATE SYNONYM [dbo].[purchase_order_batch] FOR
[stg_cosmecomdb_cosmecomdb].dbo.purchase_order_batch;
CREATE SYNONYM [dbo].[purchase_order] FOR
[stg_cosmecomdb_cosmecomdb].dbo.purchase_order;
CREATE SYNONYM [dbo].[purchase_detail] FOR
[stg_cosmecomdb_cosmecomdb].dbo.purchase_detail;
CREATE SYNONYM [dbo].[purchase_cutoff] FOR
[stg_cosmecomdb_cosmecomdb].dbo.purchase_cutoff;
CREATE SYNONYM [dbo].[purchase_carriage] FOR
[stg_cosmecomdb_cosmecomdb].dbo.purchase_carriage;
CREATE SYNONYM [dbo].[purchase] FOR
[stg_cosmecomdb_cosmecomdb].dbo.purchase;
CREATE SYNONYM [dbo].[PROVISIONAL_ORDER] FOR
[stg_cosmecomdb_cosmecomdb].dbo.PROVISIONAL_ORDER;
CREATE SYNONYM [dbo].[process_item_group] FOR
[stg_cosmecomdb_cosmecomdb].dbo.process_item_group;
CREATE SYNONYM [dbo].[process_item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.process_item;
CREATE SYNONYM [dbo].[PRINCIPAL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.PRINCIPAL;
CREATE SYNONYM [dbo].[present_member_rank_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.present_member_rank_rel;
CREATE SYNONYM [dbo].[present_item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.present_item;
CREATE SYNONYM [dbo].[present_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.present_hist;
CREATE SYNONYM [dbo].[present] FOR
[stg_cosmecomdb_cosmecomdb].dbo.present;
CREATE SYNONYM [dbo].[pre_ranking] FOR
[stg_cosmecomdb_cosmecomdb].dbo.pre_ranking;
CREATE SYNONYM [dbo].[ORDER_WINNING] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ORDER_WINNING;
CREATE SYNONYM [dbo].[order_stock_reservation_history] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_stock_reservation_history;
CREATE SYNONYM [dbo].[order_stock_reservation] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_stock_reservation;
CREATE SYNONYM [dbo].[order_shipping_batch_management] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_shipping_batch_management;
CREATE SYNONYM [dbo].[order_parent_shipping] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_parent_shipping;
CREATE SYNONYM [dbo].[ORDER_NO_CONTROL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ORDER_NO_CONTROL;
CREATE SYNONYM [dbo].[order_info_postpay_history] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_info_postpay_history;
CREATE SYNONYM [dbo].[order_ga_info] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_ga_info;
CREATE SYNONYM [dbo].[pre_FEATURE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.pre_FEATURE;
CREATE SYNONYM [dbo].[POINT_RATE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.POINT_RATE;
CREATE SYNONYM [dbo].[point_hist_bk] FOR
[stg_cosmecomdb_cosmecomdb].dbo.point_hist_bk;
CREATE SYNONYM [dbo].[POINT_GIVE_PLAN] FOR
[stg_cosmecomdb_cosmecomdb].dbo.POINT_GIVE_PLAN;
CREATE SYNONYM [dbo].[POINT_ACCOUNT_bk] FOR
[stg_cosmecomdb_cosmecomdb].dbo.POINT_ACCOUNT_bk;
CREATE SYNONYM [dbo].[pending_terms_stores] FOR
[stg_cosmecomdb_cosmecomdb].dbo.pending_terms_stores;
CREATE SYNONYM [dbo].[pending_terms] FOR
[stg_cosmecomdb_cosmecomdb].dbo.pending_terms;
CREATE SYNONYM [dbo].[pending_items_sets] FOR
[stg_cosmecomdb_cosmecomdb].dbo.pending_items_sets;
CREATE SYNONYM [dbo].[pending_items_richpages] FOR
[stg_cosmecomdb_cosmecomdb].dbo.pending_items_richpages;
CREATE SYNONYM [dbo].[pending_items_images] FOR
[stg_cosmecomdb_cosmecomdb].dbo.pending_items_images;
CREATE SYNONYM [dbo].[pending_items] FOR
[stg_cosmecomdb_cosmecomdb].dbo.pending_items;
CREATE SYNONYM [dbo].[payment_info_adjustment] FOR
[stg_cosmecomdb_cosmecomdb].dbo.payment_info_adjustment;
CREATE SYNONYM [dbo].[ots_sai] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ots_sai;
CREATE SYNONYM [dbo].[original_image_jpg] FOR
[stg_cosmecomdb_cosmecomdb].dbo.original_image_jpg;
CREATE SYNONYM [dbo].[rms_account] FOR
[stg_cosmecomdb_cosmecomdb].dbo.rms_account;
CREATE SYNONYM [dbo].[review_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.review_rel;
CREATE SYNONYM [dbo].[return_warehouse] FOR
[stg_cosmecomdb_cosmecomdb].dbo.return_warehouse;
CREATE SYNONYM [dbo].[return_slip_item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.return_slip_item;
CREATE SYNONYM [dbo].[return_slip] FOR
[stg_cosmecomdb_cosmecomdb].dbo.return_slip;
CREATE SYNONYM [dbo].[request_item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.request_item;
CREATE SYNONYM [dbo].[request] FOR
[stg_cosmecomdb_cosmecomdb].dbo.request;
CREATE SYNONYM [dbo].[replacement_shipping_detail] FOR
[stg_cosmecomdb_cosmecomdb].dbo.replacement_shipping_detail;
CREATE SYNONYM [dbo].[replacement_shipping] FOR
[stg_cosmecomdb_cosmecomdb].dbo.replacement_shipping;
CREATE SYNONYM [dbo].[reject_word] FOR
[stg_cosmecomdb_cosmecomdb].dbo.reject_word;
CREATE SYNONYM [dbo].[shopping_cart] FOR
[stg_cosmecomdb_cosmecomdb].dbo.shopping_cart;
CREATE SYNONYM [dbo].[shop_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.shop_rel;
CREATE SYNONYM [dbo].[shop_hot_seller_ranking] FOR
[stg_cosmecomdb_cosmecomdb].dbo.shop_hot_seller_ranking;
CREATE SYNONYM [dbo].[SHOP] FOR
[stg_cosmecomdb_cosmecomdb].dbo.SHOP;
CREATE SYNONYM [dbo].[SHIPPING] FOR
[stg_cosmecomdb_cosmecomdb].dbo.SHIPPING;
CREATE SYNONYM [dbo].[SHIPPING_TIME] FOR
[stg_cosmecomdb_cosmecomdb].dbo.SHIPPING_TIME;
CREATE SYNONYM [dbo].[shipping_slip] FOR
[stg_cosmecomdb_cosmecomdb].dbo.shipping_slip;
CREATE SYNONYM [dbo].[shipping_read_history] FOR
[stg_cosmecomdb_cosmecomdb].dbo.shipping_read_history;
CREATE SYNONYM [dbo].[shipping_read_error_detail] FOR
[stg_cosmecomdb_cosmecomdb].dbo.shipping_read_error_detail;
CREATE SYNONYM [dbo].[shipping_20190408_yanakan] FOR
[stg_cosmecomdb_cosmecomdb].dbo.shipping_20190408_yanakan;
CREATE SYNONYM [cosme].[shipping_20170614200500] FOR
[stg_cosmecomdb_cosmecomdb].cosme.shipping_20170614200500;
CREATE SYNONYM [dbo].[select_product_01] FOR
[stg_cosmecomdb_cosmecomdb].dbo.select_product_01;
CREATE SYNONYM [dbo].[search_freeword_ranking] FOR
[stg_cosmecomdb_cosmecomdb].dbo.search_freeword_ranking;
CREATE SYNONYM [dbo].[search_freeword_count] FOR
[stg_cosmecomdb_cosmecomdb].dbo.search_freeword_count;
CREATE SYNONYM [dbo].[sales_detail] FOR
[stg_cosmecomdb_cosmecomdb].dbo.sales_detail;
CREATE SYNONYM [dbo].[sales] FOR
[stg_cosmecomdb_cosmecomdb].dbo.sales;
CREATE SYNONYM [dbo].[STOCK_HIST_REASON] FOR
[stg_cosmecomdb_cosmecomdb].dbo.STOCK_HIST_REASON;
CREATE SYNONYM [dbo].[stock_check_tool] FOR
[stg_cosmecomdb_cosmecomdb].dbo.stock_check_tool;
CREATE SYNONYM [dbo].[stock_check_time] FOR
[stg_cosmecomdb_cosmecomdb].dbo.stock_check_time;
CREATE SYNONYM [dbo].[stamp_sheet_member_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.stamp_sheet_member_rel;
CREATE SYNONYM [dbo].[stamp_sheet] FOR
[stg_cosmecomdb_cosmecomdb].dbo.stamp_sheet;
CREATE SYNONYM [dbo].[spot_ranking] FOR
[stg_cosmecomdb_cosmecomdb].dbo.spot_ranking;
CREATE SYNONYM [dbo].[spool_locations] FOR
[stg_cosmecomdb_cosmecomdb].dbo.spool_locations;
CREATE SYNONYM [dbo].[spc_site] FOR
[stg_cosmecomdb_cosmecomdb].dbo.spc_site;
CREATE SYNONYM [dbo].[souko_stock] FOR
[stg_cosmecomdb_cosmecomdb].dbo.souko_stock;
CREATE SYNONYM [dbo].[SIHARAI_HEADER_20170510150600] FOR
[stg_cosmecomdb_cosmecomdb].dbo.SIHARAI_HEADER_20170510150600;
CREATE SYNONYM [dbo].[SIHARAI_HEADER_20170510105000] FOR
[stg_cosmecomdb_cosmecomdb].dbo.SIHARAI_HEADER_20170510105000;
CREATE SYNONYM [dbo].[shortage_csvs] FOR
[stg_cosmecomdb_cosmecomdb].dbo.shortage_csvs;
CREATE SYNONYM [dbo].[shortage_csv_details] FOR
[stg_cosmecomdb_cosmecomdb].dbo.shortage_csv_details;
CREATE SYNONYM [dbo].[supplier] FOR
[stg_cosmecomdb_cosmecomdb].dbo.supplier;
CREATE SYNONYM [dbo].[store_item_option] FOR
[stg_cosmecomdb_cosmecomdb].dbo.store_item_option;
CREATE SYNONYM [dbo].[store_item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.store_item;
CREATE SYNONYM [dbo].[store_code] FOR
[stg_cosmecomdb_cosmecomdb].dbo.store_code;
CREATE SYNONYM [dbo].[store] FOR
[stg_cosmecomdb_cosmecomdb].dbo.store;
CREATE SYNONYM [dbo].[stock_snapshot] FOR
[stg_cosmecomdb_cosmecomdb].dbo.stock_snapshot;
CREATE SYNONYM [dbo].[tmp201904] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201904;
CREATE SYNONYM [dbo].[tmp201903] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201903;
CREATE SYNONYM [dbo].[tmp20190103] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp20190103;
CREATE SYNONYM [dbo].[tmp201812] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201812;
CREATE SYNONYM [dbo].[tmp201811] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201811;
CREATE SYNONYM [dbo].[tmp201810] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201810;
CREATE SYNONYM [dbo].[tmp201809] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201809;
CREATE SYNONYM [dbo].[tmp201808] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201808;
CREATE SYNONYM [dbo].[tmp201807] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201807;
CREATE SYNONYM [dbo].[tmp201806] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201806;
CREATE SYNONYM [dbo].[tmp201805] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201805;
CREATE SYNONYM [dbo].[tmp201804] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201804;
CREATE SYNONYM [dbo].[tmp201803] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp201803;
CREATE SYNONYM [dbo].[tmp_rakuten_order] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp_rakuten_order;
CREATE SYNONYM [dbo].[tmp_rakuten] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp_rakuten;
CREATE SYNONYM [dbo].[tmp_kanebou] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp_kanebou;
CREATE SYNONYM [dbo].[TMP_ITEMS_CSV] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TMP_ITEMS_CSV;
CREATE SYNONYM [dbo].[TMP_ITEM_RELATED_ITEM] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TMP_ITEM_RELATED_ITEM;
CREATE SYNONYM [dbo].[tmp_item_global_at_cosme] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp_item_global_at_cosme;
CREATE SYNONYM [dbo].[tmp_item_global] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp_item_global;
CREATE SYNONYM [dbo].[tmp_istyle_id_active_00000] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp_istyle_id_active_00000;
CREATE SYNONYM [dbo].[TMP_CUSTOM_FIELDS_CSV] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TMP_CUSTOM_FIELDS_CSV;
CREATE SYNONYM [dbo].[tmp_cancel_orders_20180703] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp_cancel_orders_20180703;
CREATE SYNONYM [dbo].[tmp_asn_20171124] FOR
[stg_cosmecomdb_cosmecomdb].dbo.tmp_asn_20171124;
CREATE SYNONYM [dbo].[test_member_rank] FOR
[stg_cosmecomdb_cosmecomdb].dbo.test_member_rank;
CREATE SYNONYM [dbo].[temp20190306] FOR
[stg_cosmecomdb_cosmecomdb].dbo.temp20190306;
CREATE SYNONYM [dbo].[TEMP_LOREAL_ORDER_DETAIL_SALES] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TEMP_LOREAL_ORDER_DETAIL_SALES;
CREATE SYNONYM [dbo].[temp_jira593] FOR
[stg_cosmecomdb_cosmecomdb].dbo.temp_jira593;
CREATE SYNONYM [dbo].[temp_jira522] FOR
[stg_cosmecomdb_cosmecomdb].dbo.temp_jira522;
CREATE SYNONYM [dbo].[temp_jira520] FOR
[stg_cosmecomdb_cosmecomdb].dbo.temp_jira520;
CREATE SYNONYM [dbo].[temp_jira519] FOR
[stg_cosmecomdb_cosmecomdb].dbo.temp_jira519;
CREATE SYNONYM [dbo].[temp_jira2541] FOR
[stg_cosmecomdb_cosmecomdb].dbo.temp_jira2541;
CREATE SYNONYM [dbo].[TEMP_FUJINUMAH20180601] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TEMP_FUJINUMAH20180601;
CREATE SYNONYM [dbo].[TEMP_FUJINUMA_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TEMP_FUJINUMA_ISTYLEID;
CREATE SYNONYM [dbo].[TEMP_FUJINUMA_ID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TEMP_FUJINUMA_ID;
CREATE SYNONYM [dbo].[temp_fujinuma] FOR
[stg_cosmecomdb_cosmecomdb].dbo.temp_fujinuma;
CREATE SYNONYM [dbo].[TEMP_DIOR_ORDER_DETAIL_SHIPPING] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TEMP_DIOR_ORDER_DETAIL_SHIPPING;
CREATE SYNONYM [dbo].[TEMP_DIOR_ORDER_DETAIL_SALES] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TEMP_DIOR_ORDER_DETAIL_SALES;
CREATE SYNONYM [dbo].[temp_BSCOMMERCE_1731] FOR
[stg_cosmecomdb_cosmecomdb].dbo.temp_BSCOMMERCE_1731;
CREATE SYNONYM [dbo].[temp_74503_item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.temp_74503_item;
CREATE SYNONYM [dbo].[temp_73927] FOR
[stg_cosmecomdb_cosmecomdb].dbo.temp_73927;
CREATE SYNONYM [dbo].[TAX_RATE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TAX_RATE;
CREATE SYNONYM [dbo].[target_shipping] FOR
[stg_cosmecomdb_cosmecomdb].dbo.target_shipping;
CREATE SYNONYM [dbo].[SUPPLY_CARRIAGE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.SUPPLY_CARRIAGE;
CREATE SYNONYM [dbo].[supplier_payment] FOR
[stg_cosmecomdb_cosmecomdb].dbo.supplier_payment;
CREATE SYNONYM [dbo].[order_backlog_modify_log] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_backlog_modify_log;
CREATE SYNONYM [dbo].[order_backlog_history] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_backlog_history;
CREATE SYNONYM [dbo].[order_add_info_rakuten_20240104] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_add_info_rakuten_20240104;
CREATE SYNONYM [dbo].[order_add_info] FOR
[stg_cosmecomdb_cosmecomdb].dbo.order_add_info;
CREATE SYNONYM [dbo].[operator_role] FOR
[stg_cosmecomdb_cosmecomdb].dbo.operator_role;
CREATE SYNONYM [dbo].[operator_info] FOR
[stg_cosmecomdb_cosmecomdb].dbo.operator_info;
CREATE SYNONYM [dbo].[operator_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.operator_hist;
CREATE SYNONYM [dbo].[OPERATION_HIST] FOR
[stg_cosmecomdb_cosmecomdb].dbo.OPERATION_HIST;
CREATE SYNONYM [dbo].[OLD_STOCK_IO_HISTORY] FOR
[stg_cosmecomdb_cosmecomdb].dbo.OLD_STOCK_IO_HISTORY;
CREATE SYNONYM [dbo].[nvl_bundole_info] FOR
[stg_cosmecomdb_cosmecomdb].dbo.nvl_bundole_info;
CREATE SYNONYM [dbo].[NOVELTY_PERSON] FOR
[stg_cosmecomdb_cosmecomdb].dbo.NOVELTY_PERSON;
CREATE SYNONYM [dbo].[next_sales] FOR
[stg_cosmecomdb_cosmecomdb].dbo.next_sales;
CREATE SYNONYM [dbo].[next_price] FOR
[stg_cosmecomdb_cosmecomdb].dbo.next_price;
CREATE SYNONYM [dbo].[next_mst] FOR
[stg_cosmecomdb_cosmecomdb].dbo.next_mst;
CREATE SYNONYM [dbo].[new_ranking] FOR
[stg_cosmecomdb_cosmecomdb].dbo.new_ranking;
CREATE SYNONYM [dbo].[mst_zipcode_extra] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_zipcode_extra;
CREATE SYNONYM [dbo].[mst_zipcode_20201111] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_zipcode_20201111;
CREATE SYNONYM [dbo].[mst_zipcode] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_zipcode;
CREATE SYNONYM [dbo].[mst_store] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_store;
CREATE SYNONYM [dbo].[mst_seller] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_seller;
CREATE SYNONYM [dbo].[mst_role_function] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_role_function;
CREATE SYNONYM [dbo].[mst_role_auth] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_role_auth;
CREATE SYNONYM [dbo].[mst_role] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_role;
CREATE SYNONYM [dbo].[mst_quick_shipping_deadline] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_quick_shipping_deadline;
CREATE SYNONYM [dbo].[mst_prefecture] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_prefecture;
CREATE SYNONYM [dbo].[mst_post] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_post;
CREATE SYNONYM [dbo].[mst_point_change_type] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_point_change_type;
CREATE SYNONYM [dbo].[mst_obic_journal] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_obic_journal;
CREATE SYNONYM [dbo].[mst_member_rank] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_member_rank;
CREATE SYNONYM [dbo].[mst_mail_type] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_mail_type;
CREATE SYNONYM [dbo].[mst_lumine_holiday] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_lumine_holiday;
CREATE SYNONYM [dbo].[mst_holiday] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_holiday;
CREATE SYNONYM [dbo].[mst_gf_holiday] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_gf_holiday;
CREATE SYNONYM [dbo].[mst_gf_city] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_gf_city;
CREATE SYNONYM [dbo].[mst_division] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_division;
CREATE SYNONYM [dbo].[mst_code] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mst_code;
CREATE SYNONYM [dbo].[monthly_purchase] FOR
[stg_cosmecomdb_cosmecomdb].dbo.monthly_purchase;
CREATE SYNONYM [dbo].[member_secret_withdrawal] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_secret_withdrawal;
CREATE SYNONYM [dbo].[member_secret] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_secret;
CREATE SYNONYM [dbo].[member_ranking_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_ranking_rel;
CREATE SYNONYM [dbo].[member_rank_rate] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_rank_rate;
CREATE SYNONYM [dbo].[member_rank_istyle] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_rank_istyle;
CREATE SYNONYM [dbo].[member_rank_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_rank_hist;
CREATE SYNONYM [dbo].[member_rank_0618] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_rank_0618;
CREATE SYNONYM [dbo].[member_rank] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_rank;
CREATE SYNONYM [dbo].[member_premium_rank_rate] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_premium_rank_rate;
CREATE SYNONYM [dbo].[member_point] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_point;
CREATE SYNONYM [dbo].[MOBILE_SHOPPING_CART_ITEM] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MOBILE_SHOPPING_CART_ITEM;
CREATE SYNONYM [dbo].[MOBILE_SHOPPING_CART] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MOBILE_SHOPPING_CART;
CREATE SYNONYM [dbo].[mobile_ranking] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mobile_ranking;
CREATE SYNONYM [dbo].[mobile_item_ranking_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mobile_item_ranking_rel;
CREATE SYNONYM [dbo].[mobile_hot_seller_ranking] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mobile_hot_seller_ranking;
CREATE SYNONYM [dbo].[mobile_affiliate] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mobile_affiliate;
CREATE SYNONYM [dbo].[member_smp] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_smp;
CREATE SYNONYM [dbo].[item_recommend] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_recommend;
CREATE SYNONYM [dbo].[item_reasonable_stock_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_reasonable_stock_hist;
CREATE SYNONYM [dbo].[item_reasonable_stock_calc_exclude] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_reasonable_stock_calc_exclude;
CREATE SYNONYM [dbo].[item_ranking_rel_2012] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_ranking_rel_2012;
CREATE SYNONYM [dbo].[item_status_history] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_status_history;
CREATE SYNONYM [dbo].[MAIL_CONTROL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MAIL_CONTROL;
CREATE SYNONYM [dbo].[mail_black_list] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mail_black_list;
CREATE SYNONYM [dbo].[LOREAL_CUSTOMER] FOR
[stg_cosmecomdb_cosmecomdb].dbo.LOREAL_CUSTOMER;
CREATE SYNONYM [dbo].[link_shiseido_sales] FOR
[stg_cosmecomdb_cosmecomdb].dbo.link_shiseido_sales;
CREATE SYNONYM [dbo].[member_feature_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.member_feature_rel;
CREATE SYNONYM [dbo].[keyword_at_cosme_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.keyword_at_cosme_rel;
CREATE SYNONYM [dbo].[KEYWORD] FOR
[stg_cosmecomdb_cosmecomdb].dbo.KEYWORD;
CREATE SYNONYM [dbo].[JIRA883_Store_Order_IstyleID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.JIRA883_Store_Order_IstyleID;
CREATE SYNONYM [dbo].[JIRA883_Store_Card_IstyleID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.JIRA883_Store_Card_IstyleID;
CREATE SYNONYM [dbo].[JIRA1053_Store_Order_IstyleID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.JIRA1053_Store_Order_IstyleID;
CREATE SYNONYM [dbo].[item_variation_20150929] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_variation_20150929;
CREATE SYNONYM [dbo].[item_type_history] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_type_history;
CREATE SYNONYM [dbo].[item_translation] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_translation;
CREATE SYNONYM [dbo].[item_suggestion] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_suggestion;
CREATE SYNONYM [dbo].[MEMBER] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MEMBER;
CREATE SYNONYM [dbo].[media_category] FOR
[stg_cosmecomdb_cosmecomdb].dbo.media_category;
CREATE SYNONYM [dbo].[media] FOR
[stg_cosmecomdb_cosmecomdb].dbo.media;
CREATE SYNONYM [dbo].[master_registration_standby] FOR
[stg_cosmecomdb_cosmecomdb].dbo.master_registration_standby;
CREATE SYNONYM [dbo].[mall_orders] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mall_orders;
CREATE SYNONYM [dbo].[mall_order_detail] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mall_order_detail;
CREATE SYNONYM [dbo].[MALL_EXHIBIT_TAG] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MALL_EXHIBIT_TAG;
CREATE SYNONYM [dbo].[MAKER_SET_ITEM_COMPOSE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MAKER_SET_ITEM_COMPOSE;
CREATE SYNONYM [dbo].[MAKER_SET_ITEM] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MAKER_SET_ITEM;
CREATE SYNONYM [dbo].[mailmagazines] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mailmagazines;
CREATE SYNONYM [dbo].[mailmagazine_ranking_item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mailmagazine_ranking_item;
CREATE SYNONYM [dbo].[mailmagazine_members] FOR
[stg_cosmecomdb_cosmecomdb].dbo.mailmagazine_members;
CREATE SYNONYM [dbo].[channel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.channel;
CREATE SYNONYM [dbo].[category_mapping] FOR
[stg_cosmecomdb_cosmecomdb].dbo.category_mapping;
CREATE SYNONYM [dbo].[CATEGORY] FOR
[stg_cosmecomdb_cosmecomdb].dbo.CATEGORY;
CREATE SYNONYM [dbo].[CARRIAGE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.CARRIAGE;
CREATE SYNONYM [dbo].[campaign_name] FOR
[stg_cosmecomdb_cosmecomdb].dbo.campaign_name;
CREATE SYNONYM [dbo].[campaign_member_rank_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.campaign_member_rank_rel;
CREATE SYNONYM [dbo].[campaign_item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.campaign_item;
CREATE SYNONYM [dbo].[campaign_index] FOR
[stg_cosmecomdb_cosmecomdb].dbo.campaign_index;
CREATE SYNONYM [dbo].[adm_top_sales] FOR
[stg_cosmecomdb_cosmecomdb].dbo.adm_top_sales;
CREATE SYNONYM [dbo].[adm_top_ranking] FOR
[stg_cosmecomdb_cosmecomdb].dbo.adm_top_ranking;
CREATE SYNONYM [dbo].[a] FOR
[stg_cosmecomdb_cosmecomdb].dbo.a;
CREATE SYNONYM [dbo].[item_coupon_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_coupon_rel;
CREATE SYNONYM [dbo].[ITEM_CATEGORY_REL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ITEM_CATEGORY_REL;
CREATE SYNONYM [dbo].[item_price_history] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_price_history;
CREATE SYNONYM [dbo].[item_oversold_limit_history] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_oversold_limit_history;
CREATE SYNONYM [dbo].[item_order_stocked] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_order_stocked;
CREATE SYNONYM [dbo].[item_order_slip] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_order_slip;
CREATE SYNONYM [dbo].[item_order_result] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_order_result;
CREATE SYNONYM [dbo].[ITEM_ORDER_COUNT_LIMIT] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ITEM_ORDER_COUNT_LIMIT;
CREATE SYNONYM [dbo].[item_order_count] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_order_count;
CREATE SYNONYM [dbo].[item_order_batch] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_order_batch;
CREATE SYNONYM [dbo].[item_jan_cd_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_jan_cd_rel;
CREATE SYNONYM [dbo].[item_global_at_cosme] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_global_at_cosme;
CREATE SYNONYM [dbo].[item_global] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_global;
CREATE SYNONYM [dbo].[ITEM_LINK_REL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ITEM_LINK_REL;
CREATE SYNONYM [dbo].[campaign_banner] FOR
[stg_cosmecomdb_cosmecomdb].dbo.campaign_banner;
CREATE SYNONYM [dbo].[campaign] FOR
[stg_cosmecomdb_cosmecomdb].dbo.campaign;
CREATE SYNONYM [dbo].[BSCOMMERCE-4206_ITEM_ID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE-4206_ITEM_ID;
CREATE SYNONYM [dbo].[BSCOMMERCE-2877_istyleID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE-2877_istyleID;
CREATE SYNONYM [dbo].[BSCOMMERCE1460_ISTYLEID_POINT] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE1460_ISTYLEID_POINT;
CREATE SYNONYM [dbo].[BSCOMMERCE1460_ISTYLEID_COUPON] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE1460_ISTYLEID_COUPON;
CREATE SYNONYM [dbo].[BSCOMMERCE1460_1016_ISTYLEID_POINT] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE1460_1016_ISTYLEID_POINT;
CREATE SYNONYM [dbo].[BSCOMMERCE1460_1016_ISTYLEID_COUPON] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE1460_1016_ISTYLEID_COUPON;
CREATE SYNONYM [dbo].[BSCOMMERCE1367_ISTYLEID_POINT] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE1367_ISTYLEID_POINT;
CREATE SYNONYM [dbo].[BSCOMMERCE1367_ISTYLEID_COUPON] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE1367_ISTYLEID_COUPON;
CREATE SYNONYM [dbo].[BSCOMMERCE1282_ISTYLEID_POINT] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE1282_ISTYLEID_POINT;
CREATE SYNONYM [dbo].[BSCOMMERCE1282_ISTYLEID_COUPON] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE1282_ISTYLEID_COUPON;
CREATE SYNONYM [dbo].[BSCOMMERCE1042_lineconne_331] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE1042_lineconne_331;
CREATE SYNONYM [dbo].[BSCOMMERCE_3877_ISTYLEID_REP3] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3877_ISTYLEID_REP3;
CREATE SYNONYM [dbo].[BSCOMMERCE_3877_ISTYLEID_REP2] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3877_ISTYLEID_REP2;
CREATE SYNONYM [dbo].[BSCOMMERCE_3877_ISTYLEID_REP] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3877_ISTYLEID_REP;
CREATE SYNONYM [dbo].[BSCOMMERCE_3707_ISTYLEID_2] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3707_ISTYLEID_2;
CREATE SYNONYM [dbo].[BSCOMMERCE_3707_ISTYLEID_1] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3707_ISTYLEID_1;
CREATE SYNONYM [dbo].[BSCOMMERCE_3641_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3641_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_3582_ISTYLEID_B] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3582_ISTYLEID_B;
CREATE SYNONYM [dbo].[BSCOMMERCE_3582_ISTYLEID_A] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3582_ISTYLEID_A;
CREATE SYNONYM [dbo].[BSCOMMERCE_3509_ISTYLEID_REP2] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3509_ISTYLEID_REP2;
CREATE SYNONYM [dbo].[BSCOMMERCE_3509_ISTYLEID_REP] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3509_ISTYLEID_REP;
CREATE SYNONYM [dbo].[BSCOMMERCE_3509_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3509_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_3452_ISTYLEID_TMP3] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3452_ISTYLEID_TMP3;
CREATE SYNONYM [dbo].[BSCOMMERCE_3452_ISTYLEID_TMP2] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3452_ISTYLEID_TMP2;
CREATE SYNONYM [dbo].[BSCOMMERCE_3452_ISTYLEID_TMP1] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3452_ISTYLEID_TMP1;
CREATE SYNONYM [dbo].[BSCOMMERCE_3452_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3452_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_3373_ISTYLEID_B] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3373_ISTYLEID_B;
CREATE SYNONYM [dbo].[BSCOMMERCE_3373_ISTYLEID_A] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3373_ISTYLEID_A;
CREATE SYNONYM [dbo].[BSCOMMERCE_3369_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3369_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_3335_ISTYLEID2] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3335_ISTYLEID2;
CREATE SYNONYM [dbo].[BSCOMMERCE_3335_ISTYLEID1] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3335_ISTYLEID1;
CREATE SYNONYM [dbo].[BSCOMMERCE_3242_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3242_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_3183_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3183_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_3129_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3129_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_3070_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3070_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_3005_ISTYLEID_D] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3005_ISTYLEID_D;
CREATE SYNONYM [dbo].[BSCOMMERCE_3005_ISTYLEID_C] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3005_ISTYLEID_C;
CREATE SYNONYM [dbo].[BSCOMMERCE_3005_ISTYLEID_B] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3005_ISTYLEID_B;
CREATE SYNONYM [dbo].[BSCOMMERCE_3005_ISTYLEID_A] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3005_ISTYLEID_A;
CREATE SYNONYM [dbo].[BSCOMMERCE_3002_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3002_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_3001_ISTYLEID_2] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3001_ISTYLEID_2;
CREATE SYNONYM [dbo].[BSCOMMERCE_3001_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_3001_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2854_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2854_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2817_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2817_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_27555_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_27555_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2755_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2755_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2753_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2753_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2631_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2631_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2519_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2519_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2438_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2438_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2331_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2331_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2309_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2309_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2253_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2253_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2189_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2189_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2128_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2128_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2049_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2049_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2030_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2030_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_2029_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_2029_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1937_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1937_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1936_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1936_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1935_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1935_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1934_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1934_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1880_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1880_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1740_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1740_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1473_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1473_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1410_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1410_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1409_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1409_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1357_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1357_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1242_ISTYLE_ID_POINT] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1242_ISTYLE_ID_POINT;
CREATE SYNONYM [dbo].[BSCOMMERCE_1242_ISTYLE_ID_COUPON] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1242_ISTYLE_ID_COUPON;
CREATE SYNONYM [dbo].[BSCOMMERCE_1242_ISTYLE_ID_COIN_ISTYLE_ID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1242_ISTYLE_ID_COIN_ISTYLE_ID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1242_ISTYLE_ID_COIN_ACCOUNT_ID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1242_ISTYLE_ID_COIN_ACCOUNT_ID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1242_ISTYLE_ID_COIN] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1242_ISTYLE_ID_COIN;
CREATE SYNONYM [cosme].[BSCOMMERCE_1204_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].cosme.BSCOMMERCE_1204_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1158_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1158_ISTYLEID;
CREATE SYNONYM [dbo].[BSCOMMERCE_1140_ISTYLEID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BSCOMMERCE_1140_ISTYLEID;
CREATE SYNONYM [dbo].[BRAND] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BRAND;
CREATE SYNONYM [dbo].[bloombox_member_info] FOR
[stg_cosmecomdb_cosmecomdb].dbo.bloombox_member_info;
CREATE SYNONYM [cosme].[bk_nvl_bundole_info_202211DD] FOR
[stg_cosmecomdb_cosmecomdb].cosme.bk_nvl_bundole_info_202211DD;
CREATE SYNONYM [dbo].[bc_counter] FOR
[stg_cosmecomdb_cosmecomdb].dbo.bc_counter;
CREATE SYNONYM [dbo].[bc_conversion] FOR
[stg_cosmecomdb_cosmecomdb].dbo.bc_conversion;
CREATE SYNONYM [dbo].[BATCH_HIST] FOR
[stg_cosmecomdb_cosmecomdb].dbo.BATCH_HIST;
CREATE SYNONYM [dbo].[bat_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.bat_hist;
CREATE SYNONYM [dbo].[banner] FOR
[stg_cosmecomdb_cosmecomdb].dbo.banner;
CREATE SYNONYM [dbo].[backorders] FOR
[stg_cosmecomdb_cosmecomdb].dbo.backorders;
CREATE SYNONYM [dbo].[backorder_history] FOR
[stg_cosmecomdb_cosmecomdb].dbo.backorder_history;
CREATE SYNONYM [dbo].[automatic_seo_likns] FOR
[stg_cosmecomdb_cosmecomdb].dbo.automatic_seo_likns;
CREATE SYNONYM [dbo].[at_ranking] FOR
[stg_cosmecomdb_cosmecomdb].dbo.at_ranking;
CREATE SYNONYM [dbo].[orders] FOR
[stg_cosmecomdb_cosmecomdb].dbo.orders;
CREATE SYNONYM [dbo].[at_cosme_category] FOR
[stg_cosmecomdb_cosmecomdb].dbo.at_cosme_category;
CREATE SYNONYM [dbo].[at_cosme_campaign_order_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.at_cosme_campaign_order_rel;
CREATE SYNONYM [dbo].[at_cosme_campaign_member_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.at_cosme_campaign_member_rel;
CREATE SYNONYM [dbo].[at_cosme_campaign_member_rank_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.at_cosme_campaign_member_rank_rel;
CREATE SYNONYM [dbo].[at_cosme_campaign_extra_item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.at_cosme_campaign_extra_item;
CREATE SYNONYM [dbo].[at_cosme_campaign] FOR
[stg_cosmecomdb_cosmecomdb].dbo.at_cosme_campaign;
CREATE SYNONYM [dbo].[api_yahoo_order_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.api_yahoo_order_hist;
CREATE SYNONYM [dbo].[api_yahoo_astk] FOR
[stg_cosmecomdb_cosmecomdb].dbo.api_yahoo_astk;
CREATE SYNONYM [dbo].[api_rakuten_stock] FOR
[stg_cosmecomdb_cosmecomdb].dbo.api_rakuten_stock;
CREATE SYNONYM [dbo].[api_rakuten_pay_order_register] FOR
[stg_cosmecomdb_cosmecomdb].dbo.api_rakuten_pay_order_register;
CREATE SYNONYM [dbo].[api_rakuten_order_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.api_rakuten_order_hist;
CREATE SYNONYM [dbo].[api_rakuten_last_order_no] FOR
[stg_cosmecomdb_cosmecomdb].dbo.api_rakuten_last_order_no;
CREATE SYNONYM [dbo].[api_rakuten_item_update] FOR
[stg_cosmecomdb_cosmecomdb].dbo.api_rakuten_item_update;
CREATE SYNONYM [dbo].[api_rakuten_acount] FOR
[stg_cosmecomdb_cosmecomdb].dbo.api_rakuten_acount;
CREATE SYNONYM [dbo].[api_global_order_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.api_global_order_hist;
CREATE SYNONYM [dbo].[api_amazon_stock] FOR
[stg_cosmecomdb_cosmecomdb].dbo.api_amazon_stock;
CREATE SYNONYM [dbo].[analyze_cpn_exc] FOR
[stg_cosmecomdb_cosmecomdb].dbo.analyze_cpn_exc;
CREATE SYNONYM [dbo].[all_oversold] FOR
[stg_cosmecomdb_cosmecomdb].dbo.all_oversold;
CREATE SYNONYM [dbo].[all_member_rank] FOR
[stg_cosmecomdb_cosmecomdb].dbo.all_member_rank;
CREATE SYNONYM [dbo].[affiliate_new] FOR
[stg_cosmecomdb_cosmecomdb].dbo.affiliate_new;
CREATE SYNONYM [dbo].[coupon_store_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon_store_rel;
CREATE SYNONYM [dbo].[coupon_order_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon_order_rel;
CREATE SYNONYM [dbo].[coupon_member_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon_member_rel;
CREATE SYNONYM [dbo].[coupon_member_rank_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon_member_rank_rel;
CREATE SYNONYM [dbo].[coupon_item_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon_item_rel;
CREATE SYNONYM [dbo].[coupon_hist_log] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon_hist_log;
CREATE SYNONYM [dbo].[coupon_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon_hist;
CREATE SYNONYM [dbo].[coupon_extra_item] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon_extra_item;
CREATE SYNONYM [dbo].[coupon_exchange_campaign_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon_exchange_campaign_rel;
CREATE SYNONYM [dbo].[coupon_exchange_campaign] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon_exchange_campaign;
CREATE SYNONYM [dbo].[coupon_application_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon_application_hist;
CREATE SYNONYM [dbo].[coupon] FOR
[stg_cosmecomdb_cosmecomdb].dbo.coupon;
CREATE SYNONYM [dbo].[counter_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.counter_rel;
CREATE SYNONYM [dbo].[counter] FOR
[stg_cosmecomdb_cosmecomdb].dbo.counter;
CREATE SYNONYM [cosme].[cosme_shop_stock_register_bk2] FOR
[stg_cosmecomdb_cosmecomdb].cosme.cosme_shop_stock_register_bk2;
CREATE SYNONYM [cosme].[cosme_shop_stock_register_bk] FOR
[stg_cosmecomdb_cosmecomdb].cosme.cosme_shop_stock_register_bk;
CREATE SYNONYM [dbo].[cosme_shop_stock_register] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_stock_register;
CREATE SYNONYM [dbo].[cosme_shop_stock_exclude] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_stock_exclude;
CREATE SYNONYM [dbo].[cosme_shop_stock_diff] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_stock_diff;
CREATE SYNONYM [dbo].[cosme_shop_reservation_backlog_register] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_reservation_backlog_register;
CREATE SYNONYM [dbo].[cosme_shop_products_beautyday] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_products_beautyday;
CREATE SYNONYM [dbo].[cosme_shop_products] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_products;
CREATE SYNONYM [dbo].[cosme_shop_permission_loreal] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_permission_loreal;
CREATE SYNONYM [dbo].[cosme_shop_permission_dior] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_permission_dior;
CREATE SYNONYM [dbo].[cosme_shop_item_status_diff] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_item_status_diff;
CREATE SYNONYM [dbo].[cosme_shop_item_register] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_item_register;
CREATE SYNONYM [dbo].[cosme_shop_drawing_target_product] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_drawing_target_product;
CREATE SYNONYM [dbo].[cosme_shop_customer_id] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme_shop_customer_id;
CREATE SYNONYM [dbo].[cosme] FOR
[stg_cosmecomdb_cosmecomdb].dbo.cosme;
CREATE SYNONYM [dbo].[conversion] FOR
[stg_cosmecomdb_cosmecomdb].dbo.conversion;
CREATE SYNONYM [dbo].[company_warehouse] FOR
[stg_cosmecomdb_cosmecomdb].dbo.company_warehouse;
CREATE SYNONYM [dbo].[company] FOR
[stg_cosmecomdb_cosmecomdb].dbo.company;
CREATE SYNONYM [dbo].[inventory_data] FOR
[stg_cosmecomdb_cosmecomdb].dbo.inventory_data;
CREATE SYNONYM [dbo].[inventory] FOR
[stg_cosmecomdb_cosmecomdb].dbo.inventory;
CREATE SYNONYM [dbo].[ingredients_global] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ingredients_global;
CREATE SYNONYM [dbo].[header_cache] FOR
[stg_cosmecomdb_cosmecomdb].dbo.header_cache;
CREATE SYNONYM [dbo].[geo_shop] FOR
[stg_cosmecomdb_cosmecomdb].dbo.geo_shop;
CREATE SYNONYM [dbo].[geo_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.geo_hist;
CREATE SYNONYM [dbo].[geo] FOR
[stg_cosmecomdb_cosmecomdb].dbo.geo;
CREATE SYNONYM [dbo].[freeword] FOR
[stg_cosmecomdb_cosmecomdb].dbo.freeword;
CREATE SYNONYM [dbo].[FEATURE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.FEATURE;
CREATE SYNONYM [dbo].[fba_packing_groups] FOR
[stg_cosmecomdb_cosmecomdb].dbo.fba_packing_groups;
CREATE SYNONYM [dbo].[EXTRACT_ID] FOR
[stg_cosmecomdb_cosmecomdb].dbo.EXTRACT_ID;
CREATE SYNONYM [dbo].[EXTRACT_GA_REF] FOR
[stg_cosmecomdb_cosmecomdb].dbo.EXTRACT_GA_REF;
CREATE SYNONYM [dbo].[EXTRACT_DTB_MANAGE] FOR
[stg_cosmecomdb_cosmecomdb].dbo.EXTRACT_DTB_MANAGE;
CREATE SYNONYM [dbo].[EXTRACT_DTB_CUSTOMER_RANK] FOR
[stg_cosmecomdb_cosmecomdb].dbo.EXTRACT_DTB_CUSTOMER_RANK;
CREATE SYNONYM [dbo].[EXTRACT_DTB_CUSTOMER_FAVORITE_PRODUCT] FOR
[stg_cosmecomdb_cosmecomdb].dbo.EXTRACT_DTB_CUSTOMER_FAVORITE_PRODUCT;
CREATE SYNONYM [dbo].[EXTRACT_DTB_CUSTOMER_FAVORITE_BRAND] FOR
[stg_cosmecomdb_cosmecomdb].dbo.EXTRACT_DTB_CUSTOMER_FAVORITE_BRAND;
CREATE SYNONYM [dbo].[EXTRACT_COSME_MAILMAG_MEMBER] FOR
[stg_cosmecomdb_cosmecomdb].dbo.EXTRACT_COSME_MAILMAG_MEMBER;
CREATE SYNONYM [dbo].[extra_rate] FOR
[stg_cosmecomdb_cosmecomdb].dbo.extra_rate;
CREATE SYNONYM [dbo].[err_hist] FOR
[stg_cosmecomdb_cosmecomdb].dbo.err_hist;
CREATE SYNONYM [dbo].[english_stock_update_error] FOR
[stg_cosmecomdb_cosmecomdb].dbo.english_stock_update_error;
CREATE SYNONYM [dbo].[elected_number] FOR
[stg_cosmecomdb_cosmecomdb].dbo.elected_number;
CREATE SYNONYM [dbo].[eb_user] FOR
[stg_cosmecomdb_cosmecomdb].dbo.eb_user;
CREATE SYNONYM [dbo].[DOCOMO_ORDER] FOR
[stg_cosmecomdb_cosmecomdb].dbo.DOCOMO_ORDER;
CREATE SYNONYM [dbo].[delivery_week] FOR
[stg_cosmecomdb_cosmecomdb].dbo.delivery_week;
CREATE SYNONYM [dbo].[DEAL_STATUS] FOR
[stg_cosmecomdb_cosmecomdb].dbo.DEAL_STATUS;
CREATE SYNONYM [dbo].[crm_data] FOR
[stg_cosmecomdb_cosmecomdb].dbo.crm_data;
CREATE SYNONYM [dbo].[item_bk_20150930] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_bk_20150930;
CREATE SYNONYM [dbo].[item_bk_20150929] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_bk_20150929;
CREATE SYNONYM [dbo].[item_at_cosme_campaign_rel] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_at_cosme_campaign_rel;
CREATE SYNONYM [dbo].[item_add_info] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_add_info;
CREATE SYNONYM [dbo].[item_order] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_order;
CREATE SYNONYM [dbo].[item_disp_stock] FOR
[stg_cosmecomdb_cosmecomdb].dbo.item_disp_stock;
CREATE SYNONYM [dbo].[ADMIN] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ADMIN;
CREATE SYNONYM [dbo].[MAIL_DELIVERY_CONF] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MAIL_DELIVERY_CONF;
CREATE SYNONYM [dbo].[MEMBER_CREDIT_CARD] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MEMBER_CREDIT_CARD;
CREATE SYNONYM [dbo].[MEMBER_SHIPPING] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MEMBER_SHIPPING;
CREATE SYNONYM [dbo].[MEMBER_KEYWORD_REL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MEMBER_KEYWORD_REL;
CREATE SYNONYM [dbo].[SUPPLIER_CARRIAGE_CONDITION] FOR
[stg_cosmecomdb_cosmecomdb].dbo.SUPPLIER_CARRIAGE_CONDITION;
CREATE SYNONYM [dbo].[TOP_PAGE_BRAND] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TOP_PAGE_BRAND;
CREATE SYNONYM [dbo].[MEMBER_BRAND_REL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MEMBER_BRAND_REL;
CREATE SYNONYM [dbo].[TOP_PAGE_KEYWORD] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TOP_PAGE_KEYWORD;
CREATE SYNONYM [dbo].[TOP_PAGE_ITEM] FOR
[stg_cosmecomdb_cosmecomdb].dbo.TOP_PAGE_ITEM;
CREATE SYNONYM [dbo].[USER_PRINCIPAL_RELATION] FOR
[stg_cosmecomdb_cosmecomdb].dbo.USER_PRINCIPAL_RELATION;
CREATE SYNONYM [dbo].[STOCK_IO_HISTORY] FOR
[stg_cosmecomdb_cosmecomdb].dbo.STOCK_IO_HISTORY;
CREATE SYNONYM [dbo].[SHOPPING_CART_ITEM] FOR
[stg_cosmecomdb_cosmecomdb].dbo.SHOPPING_CART_ITEM;
CREATE SYNONYM [dbo].[SET_ITEM] FOR
[stg_cosmecomdb_cosmecomdb].dbo.SET_ITEM;
CREATE SYNONYM [dbo].[RUMOR] FOR
[stg_cosmecomdb_cosmecomdb].dbo.RUMOR;
CREATE SYNONYM [dbo].[RECOMMEND_PRESS] FOR
[stg_cosmecomdb_cosmecomdb].dbo.RECOMMEND_PRESS;
CREATE SYNONYM [dbo].[pre_ITEM_RANKING_REL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.pre_ITEM_RANKING_REL;
CREATE SYNONYM [dbo].[MONTHLY_ITEM_STOCK] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MONTHLY_ITEM_STOCK;
CREATE SYNONYM [dbo].[MEMBER_ITEM_BROWSE_HIST] FOR
[stg_cosmecomdb_cosmecomdb].dbo.MEMBER_ITEM_BROWSE_HIST;
CREATE SYNONYM [dbo].[ITEM_RELATED_ITEM] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ITEM_RELATED_ITEM;
CREATE SYNONYM [dbo].[ITEM_RECOMMEND_REL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ITEM_RECOMMEND_REL;
CREATE SYNONYM [dbo].[ITEM_RANKING_REL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ITEM_RANKING_REL;
CREATE SYNONYM [dbo].[ITEM_STOCK] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ITEM_STOCK;
CREATE SYNONYM [dbo].[ITEM_KEYWORD_REL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ITEM_KEYWORD_REL;
CREATE SYNONYM [dbo].[ITEM_FEATURE_REL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ITEM_FEATURE_REL;
CREATE SYNONYM [dbo].[ITEM_CAMPAIGN_REL] FOR
[stg_cosmecomdb_cosmecomdb].dbo.ITEM_CAMPAIGN_REL;
CREATE SYNONYM [dbo].[CAMPAIGN_EXTRA_ITEM] FOR
[stg_cosmecomdb_cosmecomdb].dbo.CAMPAIGN_EXTRA_ITEM;
CREATE SYNONYM [dbo].[CLIPPING] FOR
[stg_cosmecomdb_cosmecomdb].dbo.CLIPPING;