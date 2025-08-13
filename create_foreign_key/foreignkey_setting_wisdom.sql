/****** Object:  ForeignKey [anonymous_answer_experiences_answer_experiences_answer_experience_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[anonymous_answer_experiences]  WITH NOCHECK ADD  CONSTRAINT [anonymous_answer_experiences_answer_experiences_answer_experience_id_fk] FOREIGN KEY([answer_experience_id])
REFERENCES [dbo].[answer_experiences] ([answer_experience_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[anonymous_answer_experiences] CHECK CONSTRAINT [anonymous_answer_experiences_answer_experiences_answer_experience_id_fk]
GO

/****** Object:  ForeignKey [anonymous_answers_answers_answer_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[anonymous_answers]  WITH NOCHECK ADD  CONSTRAINT [anonymous_answers_answers_answer_id_fk] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[anonymous_answers] CHECK CONSTRAINT [anonymous_answers_answers_answer_id_fk]
GO

/****** Object:  ForeignKey [anonymous_question_experiences_question_experiences_question_experience_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[anonymous_question_experiences]  WITH NOCHECK ADD  CONSTRAINT [anonymous_question_experiences_question_experiences_question_experience_id_fk] FOREIGN KEY([question_experience_id])
REFERENCES [dbo].[question_experiences] ([question_experience_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[anonymous_question_experiences] CHECK CONSTRAINT [anonymous_question_experiences_question_experiences_question_experience_id_fk]
GO

/****** Object:  ForeignKey [answer_archives_answers_answer_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[answer_archives]  WITH NOCHECK ADD  CONSTRAINT [answer_archives_answers_answer_id_fk] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[answer_archives] CHECK CONSTRAINT [answer_archives_answers_answer_id_fk]
GO

/****** Object:  ForeignKey [answer_experiences_answers_answer_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[answer_experiences]  WITH NOCHECK ADD  CONSTRAINT [answer_experiences_answers_answer_id_fk] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[answer_experiences] CHECK CONSTRAINT [answer_experiences_answers_answer_id_fk]
GO

/****** Object:  ForeignKey [answer_replies_answers_answer_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[answer_replies]  WITH NOCHECK ADD  CONSTRAINT [answer_replies_answers_answer_id_fk] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[answer_replies] CHECK CONSTRAINT [answer_replies_answers_answer_id_fk]
GO

/****** Object:  ForeignKey [answer_replies_users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[answer_replies]  WITH NOCHECK ADD  CONSTRAINT [answer_replies_users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[answer_replies] CHECK CONSTRAINT [answer_replies_users_user_id_fk]
GO

/****** Object:  ForeignKey [answer_storages_answers_answer_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[answer_storages]  WITH NOCHECK ADD  CONSTRAINT [answer_storages_answers_answer_id_fk] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[answer_storages] CHECK CONSTRAINT [answer_storages_answers_answer_id_fk]
GO

/****** Object:  ForeignKey [FK__answer_ta__answe__019E3B86]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[answer_tags]  WITH NOCHECK ADD FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
NOT FOR REPLICATION
GO

/****** Object:  ForeignKey [answers_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[answers]  WITH NOCHECK ADD  CONSTRAINT [answers_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[answers] CHECK CONSTRAINT [answers_questions_question_id_fk]
GO

/****** Object:  ForeignKey [bb_ispot_categories_categories_category_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[bb_ispot_categories]  WITH NOCHECK ADD  CONSTRAINT [bb_ispot_categories_categories_category_id_fk] FOREIGN KEY([category_id])
REFERENCES [dbo].[categories] ([category_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[bb_ispot_categories] CHECK CONSTRAINT [bb_ispot_categories_categories_category_id_fk]
GO

/****** Object:  ForeignKey [bb_ispot_sub_categories_categories_category_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[bb_ispot_sub_categories]  WITH NOCHECK ADD  CONSTRAINT [bb_ispot_sub_categories_categories_category_id_fk] FOREIGN KEY([category_id])
REFERENCES [dbo].[categories] ([category_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[bb_ispot_sub_categories] CHECK CONSTRAINT [bb_ispot_sub_categories_categories_category_id_fk]
GO

/****** Object:  ForeignKey [bb_specialist_categories_categories_category_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[bb_specialist_categories]  WITH NOCHECK ADD  CONSTRAINT [bb_specialist_categories_categories_category_id_fk] FOREIGN KEY([category_id])
REFERENCES [dbo].[categories] ([category_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[bb_specialist_categories] CHECK CONSTRAINT [bb_specialist_categories_categories_category_id_fk]
GO

/****** Object:  ForeignKey [c_answer_brands_answers_answer_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_answer_brands]  WITH NOCHECK ADD  CONSTRAINT [c_answer_brands_answers_answer_id_fk] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_answer_brands] CHECK CONSTRAINT [c_answer_brands_answers_answer_id_fk]
GO

/****** Object:  ForeignKey [c_answer_labels_answers_answer_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_answer_labels]  WITH NOCHECK ADD  CONSTRAINT [c_answer_labels_answers_answer_id_fk] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_answer_labels] CHECK CONSTRAINT [c_answer_labels_answers_answer_id_fk]
GO

/****** Object:  ForeignKey [FK_c_answer_notes_answers]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_answer_notes]  WITH NOCHECK ADD  CONSTRAINT [FK_c_answer_notes_answers] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_answer_notes] CHECK CONSTRAINT [FK_c_answer_notes_answers]
GO

/****** Object:  ForeignKey [c_answer_products_answers_answer_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_answer_products]  WITH NOCHECK ADD  CONSTRAINT [c_answer_products_answers_answer_id_fk] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_answer_products] CHECK CONSTRAINT [c_answer_products_answers_answer_id_fk]
GO

/****** Object:  ForeignKey [c_answer_state_answers_answer_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_answer_states]  WITH NOCHECK ADD  CONSTRAINT [c_answer_state_answers_answer_id_fk] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_answer_states] CHECK CONSTRAINT [c_answer_state_answers_answer_id_fk]
GO

/****** Object:  ForeignKey [c_answer_videos_answers_answer_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_answer_videos]  WITH NOCHECK ADD  CONSTRAINT [c_answer_videos_answers_answer_id_fk] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_answer_videos] CHECK CONSTRAINT [c_answer_videos_answers_answer_id_fk]
GO

/****** Object:  ForeignKey [c_answer_videos_c_videos_c_video_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_answer_videos]  WITH NOCHECK ADD  CONSTRAINT [c_answer_videos_c_videos_c_video_id_fk] FOREIGN KEY([c_video_id])
REFERENCES [dbo].[c_videos] ([c_video_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_answer_videos] CHECK CONSTRAINT [c_answer_videos_c_videos_c_video_id_fk]
GO

/****** Object:  ForeignKey [FK__c_beautyc__user___0C1BC9F9]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_beautycoins]  WITH NOCHECK ADD FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
NOT FOR REPLICATION
GO

/****** Object:  ForeignKey [FK_c_category_relations_c_category_relations1]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_category_relations]  WITH NOCHECK ADD  CONSTRAINT [FK_c_category_relations_c_category_relations1] FOREIGN KEY([category_id], [relation_type], [identifier])
REFERENCES [dbo].[c_category_relations] ([category_id], [relation_type], [identifier])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_category_relations] CHECK CONSTRAINT [FK_c_category_relations_c_category_relations1]
GO

/****** Object:  ForeignKey [FK__c_coinget__user___52442E1F]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_coingetter_blacklists]  WITH NOCHECK ADD FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO

/****** Object:  ForeignKey [c_enquete_choices_c_enquetes_c_enquete_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_enquete_choices]  WITH NOCHECK ADD  CONSTRAINT [c_enquete_choices_c_enquetes_c_enquete_id_fk] FOREIGN KEY([c_enquete_id])
REFERENCES [dbo].[c_enquetes] ([c_enquete_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_enquete_choices] CHECK CONSTRAINT [c_enquete_choices_c_enquetes_c_enquete_id_fk]
GO

/****** Object:  ForeignKey [c_enquete_users_users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_enquete_users]  WITH NOCHECK ADD  CONSTRAINT [c_enquete_users_users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_enquete_users] CHECK CONSTRAINT [c_enquete_users_users_user_id_fk]
GO

/****** Object:  ForeignKey [FK_c_enquetes_questions]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_enquetes]  WITH NOCHECK ADD  CONSTRAINT [FK_c_enquetes_questions] FOREIGN KEY([c_enquete_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_enquetes] CHECK CONSTRAINT [FK_c_enquetes_questions]
GO


/****** Object:  ForeignKey [c_enquetes_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_enquetes]  WITH NOCHECK ADD  CONSTRAINT [c_enquetes_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_enquetes] CHECK CONSTRAINT [c_enquetes_questions_question_id_fk]
GO

/****** Object:  ForeignKey [FK_c_pickup_questions_questions]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_pickup_questions]  WITH NOCHECK ADD  CONSTRAINT [FK_c_pickup_questions_questions] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_pickup_questions] CHECK CONSTRAINT [FK_c_pickup_questions_questions]
GO

/****** Object:  ForeignKey [c_points_users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_points]  WITH NOCHECK ADD  CONSTRAINT [c_points_users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_points] CHECK CONSTRAINT [c_points_users_user_id_fk]
GO

/****** Object:  ForeignKey [c_question_brands_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_brands]  WITH NOCHECK ADD  CONSTRAINT [c_question_brands_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_brands] CHECK CONSTRAINT [c_question_brands_questions_question_id_fk]
GO

/****** Object:  ForeignKey [c_question_categories_categories_category_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_categories]  WITH NOCHECK ADD  CONSTRAINT [c_question_categories_categories_category_id_fk] FOREIGN KEY([category_id])
REFERENCES [dbo].[categories] ([category_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_categories] CHECK CONSTRAINT [c_question_categories_categories_category_id_fk]
GO

/****** Object:  ForeignKey [c_question_categories_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_categories]  WITH NOCHECK ADD  CONSTRAINT [c_question_categories_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_categories] CHECK CONSTRAINT [c_question_categories_questions_question_id_fk]
GO

/****** Object:  ForeignKey [FK_c_question_categories_tags_categories]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_category_tags]  WITH NOCHECK ADD  CONSTRAINT [FK_c_question_categories_tags_categories] FOREIGN KEY([category_id])
REFERENCES [dbo].[categories] ([category_id])
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_category_tags] CHECK CONSTRAINT [FK_c_question_categories_tags_categories]
GO

/****** Object:  ForeignKey [FK_c_question_notes_questions]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_notes]  WITH NOCHECK ADD  CONSTRAINT [FK_c_question_notes_questions] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_notes] CHECK CONSTRAINT [FK_c_question_notes_questions]
GO

/****** Object:  ForeignKey [c_question_products_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_products]  WITH NOCHECK ADD  CONSTRAINT [c_question_products_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_products] CHECK CONSTRAINT [c_question_products_questions_question_id_fk]
GO

/****** Object:  ForeignKey [c_question_rank_archives_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_rank_archives]  WITH NOCHECK ADD  CONSTRAINT [c_question_rank_archives_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_rank_archives] CHECK CONSTRAINT [c_question_rank_archives_questions_question_id_fk]
GO

/****** Object:  ForeignKey [c_question_rank_categories_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_rank_categories]  WITH NOCHECK ADD  CONSTRAINT [c_question_rank_categories_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_rank_categories] CHECK CONSTRAINT [c_question_rank_categories_questions_question_id_fk]
GO

/****** Object:  ForeignKey [c_question_ranks_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_ranks]  WITH NOCHECK ADD  CONSTRAINT [c_question_ranks_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_ranks] CHECK CONSTRAINT [c_question_ranks_questions_question_id_fk]
GO

/****** Object:  ForeignKey [c_question_states_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_states]  WITH NOCHECK ADD  CONSTRAINT [c_question_states_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_states] CHECK CONSTRAINT [c_question_states_questions_question_id_fk]
GO

/****** Object:  ForeignKey [c_question_videos_c_videos_c_video_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_videos]  WITH NOCHECK ADD  CONSTRAINT [c_question_videos_c_videos_c_video_id_fk] FOREIGN KEY([c_video_id])
REFERENCES [dbo].[c_videos] ([c_video_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_videos] CHECK CONSTRAINT [c_question_videos_c_videos_c_video_id_fk]
GO

/****** Object:  ForeignKey [c_question_videos_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_question_videos]  WITH NOCHECK ADD  CONSTRAINT [c_question_videos_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_question_videos] CHECK CONSTRAINT [c_question_videos_questions_question_id_fk]
GO

/****** Object:  ForeignKey [c_recommend_questions_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_recommend_questions]  WITH NOCHECK ADD  CONSTRAINT [c_recommend_questions_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_recommend_questions] CHECK CONSTRAINT [c_recommend_questions_questions_question_id_fk]
GO

/****** Object:  ForeignKey [c_recommend_questions_users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_recommend_questions]  WITH NOCHECK ADD  CONSTRAINT [c_recommend_questions_users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_recommend_questions] CHECK CONSTRAINT [c_recommend_questions_users_user_id_fk]
GO

/****** Object:  ForeignKey [c_subsidiary_questions_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_subsidiary_questions]  WITH NOCHECK ADD  CONSTRAINT [c_subsidiary_questions_questions_question_id_fk] FOREIGN KEY([original_question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_subsidiary_questions] CHECK CONSTRAINT [c_subsidiary_questions_questions_question_id_fk]
GO

/****** Object:  ForeignKey [c_subsidiary_questions_questions_question_id_fk2]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_subsidiary_questions]  WITH NOCHECK ADD  CONSTRAINT [c_subsidiary_questions_questions_question_id_fk2] FOREIGN KEY([subsidiary_question_id])
REFERENCES [dbo].[questions] ([question_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_subsidiary_questions] CHECK CONSTRAINT [c_subsidiary_questions_questions_question_id_fk2]
GO

/****** Object:  ForeignKey [c_total_points_users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_total_points]  WITH NOCHECK ADD  CONSTRAINT [c_total_points_users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_total_points] CHECK CONSTRAINT [c_total_points_users_user_id_fk]
GO

/****** Object:  ForeignKey [c_user_privacies_users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[c_user_privacies]  WITH NOCHECK ADD  CONSTRAINT [c_user_privacies_users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[c_user_privacies] CHECK CONSTRAINT [c_user_privacies_users_user_id_fk]
GO

/****** Object:  ForeignKey [notification_users_notifications_notification_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[notification_users]  WITH NOCHECK ADD  CONSTRAINT [notification_users_notifications_notification_id_fk] FOREIGN KEY([notification_id])
REFERENCES [dbo].[notifications] ([notification_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[notification_users] CHECK CONSTRAINT [notification_users_notifications_notification_id_fk]
GO

/****** Object:  ForeignKey [notification_users_users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[notification_users]  WITH NOCHECK ADD  CONSTRAINT [notification_users_users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[notification_users] CHECK CONSTRAINT [notification_users_users_user_id_fk]
GO

/****** Object:  ForeignKey [question_accesses_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[question_accesses]  WITH NOCHECK ADD  CONSTRAINT [question_accesses_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[question_accesses] CHECK CONSTRAINT [question_accesses_questions_question_id_fk]
GO

/****** Object:  ForeignKey [question_archives_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[question_archives]  WITH NOCHECK ADD  CONSTRAINT [question_archives_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[question_archives] CHECK CONSTRAINT [question_archives_questions_question_id_fk]
GO

/****** Object:  ForeignKey [question_categories_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[question_categories]  WITH NOCHECK ADD  CONSTRAINT [question_categories_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[question_categories] CHECK CONSTRAINT [question_categories_questions_question_id_fk]
GO

/****** Object:  ForeignKey [question_categories_sub_categories_sub_category_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[question_categories]  WITH NOCHECK ADD  CONSTRAINT [question_categories_sub_categories_sub_category_id_fk] FOREIGN KEY([sub_category_id])
REFERENCES [dbo].[sub_categories] ([sub_category_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[question_categories] CHECK CONSTRAINT [question_categories_sub_categories_sub_category_id_fk]
GO

/****** Object:  ForeignKey [question_clips_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[question_clips]  WITH NOCHECK ADD  CONSTRAINT [question_clips_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[question_clips] CHECK CONSTRAINT [question_clips_questions_question_id_fk]
GO

/****** Object:  ForeignKey [question_clips_users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[question_clips]  WITH NOCHECK ADD  CONSTRAINT [question_clips_users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[question_clips] CHECK CONSTRAINT [question_clips_users_user_id_fk]
GO

/****** Object:  ForeignKey [question_experiences_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[question_experiences]  WITH NOCHECK ADD  CONSTRAINT [question_experiences_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[question_experiences] CHECK CONSTRAINT [question_experiences_questions_question_id_fk]
GO

/****** Object:  ForeignKey [question_storages_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[question_storages]  WITH NOCHECK ADD  CONSTRAINT [question_storages_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[question_storages] CHECK CONSTRAINT [question_storages_questions_question_id_fk]
GO

/****** Object:  ForeignKey [question_storages_storages_storage_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[question_storages]  WITH NOCHECK ADD  CONSTRAINT [question_storages_storages_storage_id_fk] FOREIGN KEY([storage_id])
REFERENCES [dbo].[storages] ([storage_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[question_storages] CHECK CONSTRAINT [question_storages_storages_storage_id_fk]
GO

/****** Object:  ForeignKey [FK__question___quest__6D9742D9]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[question_tags]  WITH NOCHECK ADD  CONSTRAINT [FK__question___quest__6D9742D9] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[question_tags] CHECK CONSTRAINT [FK__question___quest__6D9742D9]
GO

/****** Object:  ForeignKey [questions_wisdom.dbo.users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[questions]  WITH NOCHECK ADD  CONSTRAINT [questions_wisdom.dbo.users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[questions] CHECK CONSTRAINT [questions_wisdom.dbo.users_user_id_fk]
GO

/****** Object:  ForeignKey [sage_answer_experiences_answer_experiences_answer_experience_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[sage_answer_experiences]  WITH NOCHECK ADD  CONSTRAINT [sage_answer_experiences_answer_experiences_answer_experience_id_fk] FOREIGN KEY([answer_experience_id])
REFERENCES [dbo].[answer_experiences] ([answer_experience_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[sage_answer_experiences] CHECK CONSTRAINT [sage_answer_experiences_answer_experiences_answer_experience_id_fk]
GO

/****** Object:  ForeignKey [sage_answers_answers_answer_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[sage_answers]  WITH NOCHECK ADD  CONSTRAINT [sage_answers_answers_answer_id_fk] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[sage_answers] CHECK CONSTRAINT [sage_answers_answers_answer_id_fk]
GO

/****** Object:  ForeignKey [sage_answers_users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[sage_answers]  WITH NOCHECK ADD  CONSTRAINT [sage_answers_users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[sage_answers] CHECK CONSTRAINT [sage_answers_users_user_id_fk]
GO

/****** Object:  ForeignKey [fk_question_experiences]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[sage_question_experiences]  WITH NOCHECK ADD  CONSTRAINT [fk_question_experiences] FOREIGN KEY([question_experience_id])
REFERENCES [dbo].[question_experiences] ([question_experience_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[sage_question_experiences] CHECK CONSTRAINT [fk_question_experiences]
GO

/****** Object:  ForeignKey [storages_users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[storages]  WITH NOCHECK ADD  CONSTRAINT [storages_users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[storages] CHECK CONSTRAINT [storages_users_user_id_fk]
GO

/****** Object:  ForeignKey [sub_categories_categories_category_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[sub_categories]  WITH NOCHECK ADD  CONSTRAINT [sub_categories_categories_category_id_fk] FOREIGN KEY([category_id])
REFERENCES [dbo].[categories] ([category_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[sub_categories] CHECK CONSTRAINT [sub_categories_categories_category_id_fk]
GO

/****** Object:  ForeignKey [FK__then_answ__answe__3AD6B8E2]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[then_answers]  WITH NOCHECK ADD  CONSTRAINT [FK__then_answ__answe__3AD6B8E2] FOREIGN KEY([answer_id])
REFERENCES [dbo].[answers] ([answer_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[then_answers] CHECK CONSTRAINT [FK__then_answ__answe__3AD6B8E2]
GO

/****** Object:  ForeignKey [then_questions_questions_question_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[then_questions]  WITH NOCHECK ADD  CONSTRAINT [then_questions_questions_question_id_fk] FOREIGN KEY([question_id])
REFERENCES [dbo].[questions] ([question_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[then_questions] CHECK CONSTRAINT [then_questions_questions_question_id_fk]
GO

/****** Object:  ForeignKey [user_identifiers_users_user_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[user_identifiers]  WITH NOCHECK ADD  CONSTRAINT [user_identifiers_users_user_id_fk] FOREIGN KEY([user_id])
REFERENCES [dbo].[users] ([user_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[user_identifiers] CHECK CONSTRAINT [user_identifiers_users_user_id_fk]
GO

/****** Object:  ForeignKey [user_storages_storages_storage_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[user_storages]  WITH NOCHECK ADD  CONSTRAINT [user_storages_storages_storage_id_fk] FOREIGN KEY([storage_id])
REFERENCES [dbo].[storages] ([storage_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[user_storages] CHECK CONSTRAINT [user_storages_storages_storage_id_fk]
GO

/****** Object:  ForeignKey [vendor_storages_storages_storage_id_fk]    Script Date: 04/24/2025 20:40:39 ******/
ALTER TABLE [dbo].[vendor_storages]  WITH NOCHECK ADD  CONSTRAINT [vendor_storages_storages_storage_id_fk] FOREIGN KEY([storage_id])
REFERENCES [dbo].[storages] ([storage_id])
ON UPDATE CASCADE
ON DELETE CASCADE
NOT FOR REPLICATION
GO
ALTER TABLE [dbo].[vendor_storages] CHECK CONSTRAINT [vendor_storages_storages_storage_id_fk]
GO