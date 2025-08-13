CREATE NONCLUSTERED INDEX [_dta_index_qes_layout_8_1941581955__K1_K10_K2_3] ON [dbo].[qes_layout] 
(
	[qes_id] ASC,
	[delete_flag] ASC,
	[qes_no] ASC
)
INCLUDE ( [ret_flag]) WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [_dta_index_qes_info_8_1189579276__K2_K24_K1_5_6_9_10_11_12_13_14_15_16_17] ON [dbo].[qes_info] 
(
	[enq_id] ASC,
	[delete_flag] ASC,
	[qes_id] ASC
)
INCLUDE ( [qes_type],
[check_flag],
[qes_no_x],
[qes_no_y],
[size_x],
[size_y],
[rand_type],
[index_type],
[ans_num_min],
[ans_num_max],
[col_flag]) WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [_dta_index_ans_user_info_8_402100473__K6_K2_K14_K1_12] ON [dbo].[ans_user_info] 
(
	[ans_status] ASC,
	[enq_id] ASC,
	[delete_flag] ASC,
	[ans_ticket] ASC
)
INCLUDE ( [update_date]) WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_ans_user_info_001] ON [dbo].[ans_user_info] 
(
	[enq_id] ASC,
	[user_id] ASC,
	[delete_flag] ASC,
	[ans_status] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [_dta_index_ans_data_8_50099219__K11_K3_K2] ON [dbo].[ans_data] 
(
	[delete_flag] ASC,
	[ans_ticket] ASC,
	[ans_name] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO