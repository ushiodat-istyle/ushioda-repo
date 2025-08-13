/****** Object:  ForeignKey [FK__mapping_i__item___5CD6CB2B]    Script Date: 04/24/2025 20:38:56 ******/
ALTER TABLE [dbo].[mapping_item_pickup]  WITH NOCHECK ADD FOREIGN KEY([item_category_id])
REFERENCES [dbo].[renewal_item_categories] ([item_category_id])
NOT FOR REPLICATION
GO

/****** Object:  ForeignKey [FK__ranking_h__item___5DCAEF64]    Script Date: 04/24/2025 20:38:56 ******/
ALTER TABLE [dbo].[ranking_hide_item_categories]  WITH NOCHECK ADD FOREIGN KEY([item_category_id])
REFERENCES [dbo].[renewal_item_categories] ([item_category_id])
NOT FOR REPLICATION
GO

/****** Object:  ForeignKey [FK__ranking_t__item___5EBF139D]    Script Date: 04/24/2025 20:38:56 ******/
ALTER TABLE [dbo].[ranking_top_major_categories]  WITH NOCHECK ADD FOREIGN KEY([item_category_id])
REFERENCES [dbo].[renewal_item_categories] ([item_category_id])
NOT FOR REPLICATION
GO

/****** Object:  ForeignKey [FK__renewal_i__item___7B5B524B]    Script Date: 04/24/2025 20:38:56 ******/
ALTER TABLE [dbo].[renewal_item_category_age_limit]  WITH NOCHECK ADD FOREIGN KEY([item_category_id])
REFERENCES [dbo].[renewal_item_categories] ([item_category_id])
NOT FOR REPLICATION
GO

/****** Object:  ForeignKey [FK__renewal_p__item___117F9D94]    Script Date: 04/24/2025 20:38:56 ******/
ALTER TABLE [dbo].[renewal_products_item_categories]  WITH NOCHECK ADD FOREIGN KEY([item_category_id])
REFERENCES [dbo].[renewal_item_categories] ([item_category_id])
NOT FOR REPLICATION
GO
