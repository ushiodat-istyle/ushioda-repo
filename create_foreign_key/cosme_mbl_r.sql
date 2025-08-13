/****** Object:  ForeignKey [astro_comment_FK_1]    Script Date: 04/24/2025 21:11:17 ******/
ALTER TABLE [dbo].[astro_comment]  WITH NOCHECK ADD  CONSTRAINT [astro_comment_FK_1] FOREIGN KEY([sez_id])
REFERENCES [dbo].[mst_astro] ([sez_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[astro_comment] CHECK CONSTRAINT [astro_comment_FK_1]
GO

/****** Object:  ForeignKey [astro_comment_FK_2]    Script Date: 04/24/2025 21:11:17 ******/
ALTER TABLE [dbo].[astro_comment]  WITH NOCHECK ADD  CONSTRAINT [astro_comment_FK_2] FOREIGN KEY([seiza_id])
REFERENCES [dbo].[astro_fortunetelling] ([seiza_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[astro_comment] CHECK CONSTRAINT [astro_comment_FK_2]
GO

/****** Object:  ForeignKey [beauty_news_FK_1]    Script Date: 04/24/2025 21:11:17 ******/
ALTER TABLE [dbo].[beauty_news]  WITH NOCHECK ADD  CONSTRAINT [beauty_news_FK_1] FOREIGN KEY([brand_id])
REFERENCES [dbo].[brand] ([brand_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[beauty_news] CHECK CONSTRAINT [beauty_news_FK_1]
GO

/****** Object:  ForeignKey [beauty_news_product_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[beauty_news_product]  WITH NOCHECK ADD  CONSTRAINT [beauty_news_product_FK_1] FOREIGN KEY([product_id])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[beauty_news_product] CHECK CONSTRAINT [beauty_news_product_FK_1]
GO

/****** Object:  ForeignKey [beauty_news_product_FK_2]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[beauty_news_product]  WITH NOCHECK ADD  CONSTRAINT [beauty_news_product_FK_2] FOREIGN KEY([product_additional_id])
REFERENCES [dbo].[product_additionalinfo] ([product_additionalinfo_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[beauty_news_product] CHECK CONSTRAINT [beauty_news_product_FK_2]
GO

/****** Object:  ForeignKey [beauty_news_product_FK_3]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[beauty_news_product]  WITH NOCHECK ADD  CONSTRAINT [beauty_news_product_FK_3] FOREIGN KEY([news_id])
REFERENCES [dbo].[beauty_news] ([news_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[beauty_news_product] CHECK CONSTRAINT [beauty_news_product_FK_3]
GO

/****** Object:  ForeignKey [brand_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[brand]  WITH NOCHECK ADD  CONSTRAINT [brand_FK_1] FOREIGN KEY([maker_id])
REFERENCES [dbo].[maker] ([maker_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[brand] CHECK CONSTRAINT [brand_FK_1]
GO

/****** Object:  ForeignKey [brand_pr_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[brand_pr]  WITH NOCHECK ADD  CONSTRAINT [brand_pr_FK_1] FOREIGN KEY([brand_id])
REFERENCES [dbo].[brand] ([brand_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[brand_pr] CHECK CONSTRAINT [brand_pr_FK_1]
GO

/****** Object:  ForeignKey [bst005_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[bst005]  WITH NOCHECK ADD  CONSTRAINT [bst005_FK_1] FOREIGN KEY([bst004_id])
REFERENCES [dbo].[bst004] ([bst004_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[bst005] CHECK CONSTRAINT [bst005_FK_1]
GO

/****** Object:  ForeignKey [heavy_seller_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[heavy_seller]  WITH NOCHECK ADD  CONSTRAINT [heavy_seller_FK_1] FOREIGN KEY([shop_id])
REFERENCES [dbo].[heavy_sellershop] ([shop_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[heavy_seller] CHECK CONSTRAINT [heavy_seller_FK_1]
GO

/****** Object:  ForeignKey [heavy_sellerranking_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[heavy_sellerranking]  WITH NOCHECK ADD  CONSTRAINT [heavy_sellerranking_FK_1] FOREIGN KEY([sel_id])
REFERENCES [dbo].[heavy_seller] ([sel_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[heavy_sellerranking] CHECK CONSTRAINT [heavy_sellerranking_FK_1]
GO

/****** Object:  ForeignKey [heavy_sellerranking_FK_2]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[heavy_sellerranking]  WITH NOCHECK ADD  CONSTRAINT [heavy_sellerranking_FK_2] FOREIGN KEY([product_id])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[heavy_sellerranking] CHECK CONSTRAINT [heavy_sellerranking_FK_2]
GO

/****** Object:  ForeignKey [member_address_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[member_address]  WITH NOCHECK ADD  CONSTRAINT [member_address_FK_1] FOREIGN KEY([user_id])
REFERENCES [dbo].[member_login] ([user_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[member_address] CHECK CONSTRAINT [member_address_FK_1]
GO

/****** Object:  ForeignKey [member_checkproduct_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[member_checkproduct]  WITH NOCHECK ADD  CONSTRAINT [member_checkproduct_FK_1] FOREIGN KEY([user_id])
REFERENCES [dbo].[member_login] ([user_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[member_checkproduct] CHECK CONSTRAINT [member_checkproduct_FK_1]
GO

/****** Object:  ForeignKey [member_checkproduct_FK_2]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[member_checkproduct]  WITH NOCHECK ADD  CONSTRAINT [member_checkproduct_FK_2] FOREIGN KEY([check_product])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[member_checkproduct] CHECK CONSTRAINT [member_checkproduct_FK_2]
GO

/****** Object:  ForeignKey [member_favoritebrand_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[member_favoritebrand]  WITH NOCHECK ADD  CONSTRAINT [member_favoritebrand_FK_1] FOREIGN KEY([user_id])
REFERENCES [dbo].[member_login] ([user_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[member_favoritebrand] CHECK CONSTRAINT [member_favoritebrand_FK_1]
GO

/****** Object:  ForeignKey [member_favoritebrand_FK_2]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[member_favoritebrand]  WITH NOCHECK ADD  CONSTRAINT [member_favoritebrand_FK_2] FOREIGN KEY([favorite_brand])
REFERENCES [dbo].[brand] ([brand_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[member_favoritebrand] CHECK CONSTRAINT [member_favoritebrand_FK_2]
GO

/****** Object:  ForeignKey [member_favoriteuser_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[member_favoriteuser]  WITH NOCHECK ADD  CONSTRAINT [member_favoriteuser_FK_1] FOREIGN KEY([user_id])
REFERENCES [dbo].[member_login] ([user_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[member_favoriteuser] CHECK CONSTRAINT [member_favoriteuser_FK_1]
GO

/****** Object:  ForeignKey [member_favoriteuser_FK_2]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[member_favoriteuser]  WITH NOCHECK ADD  CONSTRAINT [member_favoriteuser_FK_2] FOREIGN KEY([favorite_user])
REFERENCES [dbo].[member_login] ([user_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[member_favoriteuser] CHECK CONSTRAINT [member_favoriteuser_FK_2]
GO

/****** Object:  ForeignKey [member_introduction_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[member_introduction]  WITH NOCHECK ADD  CONSTRAINT [member_introduction_FK_1] FOREIGN KEY([user_id])
REFERENCES [dbo].[member_login] ([user_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[member_introduction] CHECK CONSTRAINT [member_introduction_FK_1]
GO

/****** Object:  ForeignKey [member_mailaddress_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[member_mailaddress]  WITH NOCHECK ADD  CONSTRAINT [member_mailaddress_FK_1] FOREIGN KEY([user_id])
REFERENCES [dbo].[member_login] ([user_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[member_mailaddress] CHECK CONSTRAINT [member_mailaddress_FK_1]
GO

/****** Object:  ForeignKey [member_password_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[member_password]  WITH NOCHECK ADD  CONSTRAINT [member_password_FK_1] FOREIGN KEY([user_id])
REFERENCES [dbo].[member_login] ([user_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[member_password] CHECK CONSTRAINT [member_password_FK_1]
GO

/****** Object:  ForeignKey [present_product_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[present_product]  WITH NOCHECK ADD  CONSTRAINT [present_product_FK_1] FOREIGN KEY([product_id])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[present_product] CHECK CONSTRAINT [present_product_FK_1]
GO

/****** Object:  ForeignKey [present_product_FK_2]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[present_product]  WITH NOCHECK ADD  CONSTRAINT [present_product_FK_2] FOREIGN KEY([present_id])
REFERENCES [dbo].[present] ([present_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[present_product] CHECK CONSTRAINT [present_product_FK_2]
GO

/****** Object:  ForeignKey [product_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[product]  WITH NOCHECK ADD  CONSTRAINT [product_FK_1] FOREIGN KEY([brand_id])
REFERENCES [dbo].[brand] ([brand_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[product] CHECK CONSTRAINT [product_FK_1]
GO

/****** Object:  ForeignKey [product_additionalinfo_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[product_additionalinfo]  WITH NOCHECK ADD  CONSTRAINT [product_additionalinfo_FK_1] FOREIGN KEY([product_id])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[product_additionalinfo] CHECK CONSTRAINT [product_additionalinfo_FK_1]
GO

/****** Object:  ForeignKey [product_availableinfo_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[product_availableinfo]  WITH NOCHECK ADD  CONSTRAINT [product_availableinfo_FK_1] FOREIGN KEY([product_id])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[product_availableinfo] CHECK CONSTRAINT [product_availableinfo_FK_1]
GO

/****** Object:  ForeignKey [product_detailexistence_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[product_detailexistence]  WITH NOCHECK ADD  CONSTRAINT [product_detailexistence_FK_1] FOREIGN KEY([product_id])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[product_detailexistence] CHECK CONSTRAINT [product_detailexistence_FK_1]
GO

/****** Object:  ForeignKey [product_effect_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[product_effect]  WITH NOCHECK ADD  CONSTRAINT [product_effect_FK_1] FOREIGN KEY([product_id])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[product_effect] CHECK CONSTRAINT [product_effect_FK_1]
GO

/****** Object:  ForeignKey [product_exp_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[product_exp]  WITH NOCHECK ADD  CONSTRAINT [product_exp_FK_1] FOREIGN KEY([product_id])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[product_exp] CHECK CONSTRAINT [product_exp_FK_1]
GO

/****** Object:  ForeignKey [product_item_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[product_item]  WITH NOCHECK ADD  CONSTRAINT [product_item_FK_1] FOREIGN KEY([product_id])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[product_item] CHECK CONSTRAINT [product_item_FK_1]
GO

/****** Object:  ForeignKey [product_item_FK_2]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[product_item]  WITH NOCHECK ADD  CONSTRAINT [product_item_FK_2] FOREIGN KEY([item_id])
REFERENCES [dbo].[item] ([item_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[product_item] CHECK CONSTRAINT [product_item_FK_2]
GO

/****** Object:  ForeignKey [product_pricecapacity_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[product_pricecapacity]  WITH NOCHECK ADD  CONSTRAINT [product_pricecapacity_FK_1] FOREIGN KEY([product_id])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[product_pricecapacity] CHECK CONSTRAINT [product_pricecapacity_FK_1]
GO

/****** Object:  ForeignKey [product_reviewcount_avg_FK_1]    Script Date: 04/24/2025 21:11:18 ******/
ALTER TABLE [dbo].[product_reviewcount_avg]  WITH NOCHECK ADD  CONSTRAINT [product_reviewcount_avg_FK_1] FOREIGN KEY([product_id])
REFERENCES [dbo].[product] ([product_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[product_reviewcount_avg] CHECK CONSTRAINT [product_reviewcount_avg_FK_1]
GO
