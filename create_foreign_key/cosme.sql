/****** Object:  ForeignKey [bestcosme_committee_comments_period_id_foreign]    Script Date: 04/24/2025 20:45:16 ******/
ALTER TABLE [dbo].[bestcosme_committee_comments]  WITH NOCHECK ADD  CONSTRAINT [bestcosme_committee_comments_period_id_foreign] FOREIGN KEY([period_id])
REFERENCES [dbo].[bestcosmes] ([id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[bestcosme_committee_comments] CHECK CONSTRAINT [bestcosme_committee_comments_period_id_foreign]
GO

/****** Object:  ForeignKey [bestcosme_movies_period_id_foreign]    Script Date: 04/24/2025 20:45:16 ******/
ALTER TABLE [dbo].[bestcosme_movies]  WITH NOCHECK ADD  CONSTRAINT [bestcosme_movies_period_id_foreign] FOREIGN KEY([period_id])
REFERENCES [dbo].[bestcosmes] ([id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[bestcosme_movies] CHECK CONSTRAINT [bestcosme_movies_period_id_foreign]
GO

/****** Object:  ForeignKey [FK_store_order]    Script Date: 04/24/2025 20:45:17 ******/
ALTER TABLE [dbo].[store_order]  WITH NOCHECK ADD  CONSTRAINT [FK_store_order] FOREIGN KEY([at_cosme_stores_id])
REFERENCES [dbo].[at_cosme_stores] ([id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[store_order] CHECK CONSTRAINT [FK_store_order]
GO