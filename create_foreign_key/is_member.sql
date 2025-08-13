/****** Object:  ForeignKey [FK_auth_phone_numbers_country_id]    Script Date: 04/24/2025 21:06:47 ******/
ALTER TABLE [dbo].[auth_phone_numbers]  WITH NOCHECK ADD  CONSTRAINT [FK_auth_phone_numbers_country_id] FOREIGN KEY([country_id])
REFERENCES [dbo].[master_countries] ([id])
ON UPDATE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[auth_phone_numbers] CHECK CONSTRAINT [FK_auth_phone_numbers_country_id]
GO
