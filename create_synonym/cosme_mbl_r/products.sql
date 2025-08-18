USE [products]
GO

CREATE SYNONYM [dbo].[renewal_item_categories] FOR
[stg_cosme_products].dbo.renewal_item_categories;
CREATE SYNONYM [dbo].[bk0412_renewal_item_category_keys] FOR
[stg_cosme_products].dbo.bk0412_renewal_item_category_keys;
CREATE SYNONYM [dbo].[bk0412_renewal_item_category_age_limit] FOR
[stg_cosme_products].dbo.bk0412_renewal_item_category_age_limit;
CREATE SYNONYM [dbo].[bk0412_renewal_item_categories] FOR
[stg_cosme_products].dbo.bk0412_renewal_item_categories;
CREATE SYNONYM [dbo].[bk0412_ranking_hide_item_categories] FOR
[stg_cosme_products].dbo.bk0412_ranking_hide_item_categories;
CREATE SYNONYM [dbo].[batch_informations] FOR
[stg_cosme_products].dbo.batch_informations;
CREATE SYNONYM [dbo].[awsdms_truncation_safeguard] FOR
[stg_cosme_products].dbo.awsdms_truncation_safeguard;
CREATE SYNONYM [dbo].[renewal_product_histories] FOR
[stg_cosme_products].dbo.renewal_product_histories;
CREATE SYNONYM [dbo].[renewal_item_category_keys] FOR
[stg_cosme_products].dbo.renewal_item_category_keys;
CREATE SYNONYM [dbo].[renewal_products_tags] FOR
[stg_cosme_products].dbo.renewal_products_tags;
CREATE SYNONYM [dbo].[renewal_products_item_categories] FOR
[stg_cosme_products].dbo.renewal_products_item_categories;
CREATE SYNONYM [dbo].[renewal_item_category_age_limit] FOR
[stg_cosme_products].dbo.renewal_item_category_age_limit;
CREATE SYNONYM [dbo].[ranking_top_major_categories] FOR
[stg_cosme_products].dbo.ranking_top_major_categories;
CREATE SYNONYM [dbo].[ranking_hide_item_categories] FOR
[stg_cosme_products].dbo.ranking_hide_item_categories;
CREATE SYNONYM [dbo].[mapping_item_pickup] FOR
[stg_cosme_products].dbo.mapping_item_pickup;