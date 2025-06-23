point_program_20250610.sql
USE [point_program]
GO
/****** Object:  Table [dbo].[login_bonus_backup]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[login_bonus_backup](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[last_login_datetime] [varchar](27) NOT NULL,
	[login_count] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [varchar](16) NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [varchar](16) NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [varchar](16) NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[istyle_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[login_bonus]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[login_bonus](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[last_login_datetime] [varchar](27) NOT NULL,
	[login_count] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [varchar](16) NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [varchar](16) NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [varchar](16) NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY],
UNIQUE NONCLUSTERED 
(
	[istyle_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_login_bonus_001] ON [dbo].[login_bonus] 
(
	[istyle_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[his_slots]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_slots](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[slot_id] [int] NOT NULL,
	[point_master_id] [int] NOT NULL,
	[start_year] [int] NOT NULL,
	[start_month] [int] NOT NULL,
	[normal_probability] [int] NOT NULL,
	[low_probability] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_slots] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_slot_details]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_slot_details](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[slot_detail_id] [int] NOT NULL,
	[slot_id] [int] NOT NULL,
	[point_master_detail_id] [int] NOT NULL,
	[winner_count] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_slot_details] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_point_masters]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_point_masters](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_master_id] [int] NOT NULL,
	[point_master_code] [varchar](16) NOT NULL,
	[point_category_id] [int] NOT NULL,
	[point_site_type] [int] NOT NULL,
	[title] [varchar](256) NOT NULL,
	[body] [varchar](2048) NOT NULL,
	[point_type] [int] NOT NULL,
	[expiration_month] [int] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[list_display_flag] [tinyint] NOT NULL,
	[upload_id] [int] NULL,
	[url_pc] [varchar](2083) NULL,
	[url_sp] [varchar](2083) NULL,
	[url_mobile] [varchar](2083) NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_point_masters] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_point_master_details]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_point_master_details](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_master_detail_id] [int] NOT NULL,
	[point_master_id] [int] NOT NULL,
	[point_master_detail_code] [varchar](16) NOT NULL,
	[title] [varchar](128) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_point_master_details] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_point_master_detail_points]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_point_master_detail_points](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_master_detail_point_id] [int] NOT NULL,
	[point_master_detail_id] [int] NOT NULL,
	[member_status] [int] NOT NULL,
	[started_at] [datetime] NOT NULL,
	[point] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_point_master_detail_points] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_point_exchange_rates]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_point_exchange_rates](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_exchange_rate_id] [int] NOT NULL,
	[rate] [int] NOT NULL,
	[limit_exchange] [int] NOT NULL,
	[started_at] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_point_exchange_rates] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_point_campaign_masters]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_point_campaign_masters](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_campaign_master_id] [int] NOT NULL,
	[point_master_id] [int] NOT NULL,
	[point_site_type] [int] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[title] [varchar](256) NOT NULL,
	[expiration_month] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_point_campaign_masters] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_point_campaign_master_details]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_point_campaign_master_details](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_campaign_master_detail_id] [int] NOT NULL,
	[campaign_master_id] [int] NOT NULL,
	[member_status] [int] NOT NULL,
	[point_specified_type] [int] NOT NULL,
	[value] [numeric](12, 2) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_point_campaign_master_details] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_omikuji_details]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_omikuji_details](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[omikuji_detail_id] [int] NOT NULL,
	[omikuji_id] [int] NOT NULL,
	[point_master_detail_id] [int] NOT NULL,
	[winner_count] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_omikuji_details] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_omikuji]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_omikuji](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[omikuji_id] [int] NOT NULL,
	[point_master_id] [int] NOT NULL,
	[start_year] [int] NOT NULL,
	[start_month] [int] NOT NULL,
	[normal_probability] [int] NOT NULL,
	[low_probability] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_omikuji] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_morning_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_morning_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[user_id] [int] NOT NULL,
	[email] [varchar](139) NULL,
	[delivery_time] [time](7) NULL,
	[mail_type_flag] [smallint] NOT NULL,
	[delivered_flag] [smallint] NOT NULL,
	[action_type] [smallint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_morning_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_login_stamp_rally_details]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_login_stamp_rally_details](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[login_stamp_rally_detail_id] [int] NOT NULL,
	[login_stamp_rally_id] [int] NOT NULL,
	[point_master_detail_id] [int] NOT NULL,
	[stamp_count] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_login_stamp_rally_details] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[his_login_stamp_rallies]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[his_login_stamp_rallies](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[login_stamp_rally_id] [int] NOT NULL,
	[point_master_id] [int] NOT NULL,
	[start_year] [int] NOT NULL,
	[start_month] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_his_login_stamp_rallies] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gmo_prefectures]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gmo_prefectures](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[prefectures_code] [smallint] NOT NULL,
	[prefectures_name_code] [varchar](2) NOT NULL,
	[prefectures_name] [varchar](64) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_gmo_prefectures] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gmo_phones_company]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gmo_phones_company](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[phones_company_name_code] [varchar](2) NOT NULL,
	[phones_company_name] [varchar](64) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_gmo_phones_company] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gmo_jobs]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gmo_jobs](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[jobs_name_code] [varchar](2) NOT NULL,
	[jobs_name] [varchar](64) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_gmo_jobs] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gmo_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gmo_is_members](
	[monitor_id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[user_id] [int] NOT NULL,
	[active_date] [datetime] NULL,
	[zip_cd1] [varchar](3) NULL,
	[zip_cd2] [varchar](4) NULL,
	[marriage] [smallint] NOT NULL,
	[industry_type_cd] [varchar](2) NULL,
	[job_cd] [varchar](2) NULL,
	[c_phone_comp] [varchar](2) NULL,
	[driver_license] [varchar](2) NULL,
	[house_owner] [varchar](2) NULL,
	[status] [varchar](2) NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_gmo_is_members] PRIMARY KEY CLUSTERED 
(
	[monitor_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_gmo_is_members_001] ON [dbo].[gmo_is_members] 
(
	[user_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[gmo_industry]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gmo_industry](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[industry_name_code] [varchar](2) NOT NULL,
	[industry_name] [varchar](64) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_gmo_industry] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gmo_houses]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gmo_houses](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[houses_name_code] [varchar](2) NOT NULL,
	[houses_name] [varchar](64) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_gmo_houses] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gmo_enquetes_history]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gmo_enquetes_history](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[member_id] [int] NOT NULL,
	[point] [int] NOT NULL,
	[survey_id] [varchar](8) NOT NULL,
	[survey_name] [varchar](256) NOT NULL,
	[grant_times] [int] NOT NULL,
	[status] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [varchar](16) NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [varchar](16) NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [varchar](16) NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_gmo_enquetes_history_001] ON [dbo].[gmo_enquetes_history] 
(
	[member_id] ASC,
	[survey_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[gamepark_rules]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gamepark_rules](
	[rule_id] [int] NOT NULL,
	[game_id] [int] NOT NULL,
	[rule_order] [int] NOT NULL,
	[rule_name] [varchar](120) NOT NULL,
	[gender] [tinyint] NULL,
	[age_from] [tinyint] NULL,
	[age_to] [tinyint] NULL,
	[prefecture] [varchar](255) NULL,
	[occupation] [varchar](255) NULL,
	[skin_type] [tinyint] NULL,
	[hair_type] [tinyint] NULL,
	[hair_volume] [tinyint] NULL,
	[blood_type] [tinyint] NULL,
	[point_coin_balance_from] [int] NULL,
	[point_coin_balance_to] [int] NULL,
	[relation_cosme_card] [tinyint] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[member_status] [tinyint] NULL,
 CONSTRAINT [PK_game_rules] PRIMARY KEY CLUSTERED 
(
	[rule_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gamepark_redirect_page_rules]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gamepark_redirect_page_rules](
	[rule_id] [int] NOT NULL,
	[game_id] [int] NOT NULL,
	[rule_order] [int] NOT NULL,
	[rule_name] [varchar](120) NOT NULL,
	[gender] [tinyint] NULL,
	[age_from] [tinyint] NULL,
	[age_to] [tinyint] NULL,
	[prefecture] [varchar](255) NULL,
	[occupation] [varchar](255) NULL,
	[skin_type] [tinyint] NULL,
	[hair_type] [tinyint] NULL,
	[hair_volume] [tinyint] NULL,
	[blood_type] [tinyint] NULL,
	[point_coin_balance_from] [int] NULL,
	[point_coin_balance_to] [int] NULL,
	[relation_cosme_card] [tinyint] NULL,
	[device] [tinyint] NULL,
	[member_status] [tinyint] NULL,
	[redirect1_url] [varchar](255) NOT NULL,
	[redirect1_image] [varchar](255) NOT NULL,
	[redirect1_start_at] [datetime] NULL,
	[redirect1_end_at] [datetime] NULL,
	[redirect2_url] [varchar](255) NULL,
	[redirect2_image] [varchar](255) NULL,
	[redirect2_start_at] [datetime] NULL,
	[redirect2_end_at] [datetime] NULL,
	[redirect3_url] [varchar](255) NULL,
	[redirect3_image] [varchar](255) NULL,
	[redirect3_start_at] [datetime] NULL,
	[redirect3_end_at] [datetime] NULL,
	[redirect4_url] [varchar](255) NULL,
	[redirect4_image] [varchar](255) NULL,
	[redirect4_start_at] [datetime] NULL,
	[redirect4_end_at] [datetime] NULL,
	[redirect5_url] [varchar](255) NULL,
	[redirect5_image] [varchar](255) NULL,
	[redirect5_start_at] [datetime] NULL,
	[redirect5_end_at] [datetime] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[hitcoin_from] [int] NULL,
	[hitcoin_to] [int] NULL,
	[redirect6_url] [varchar](255) NULL,
	[redirect6_image] [varchar](255) NULL,
	[redirect6_start_at] [datetime] NULL,
	[redirect6_end_at] [datetime] NULL,
	[redirect7_url] [varchar](255) NULL,
	[redirect7_image] [varchar](255) NULL,
	[redirect7_start_at] [datetime] NULL,
	[redirect7_end_at] [datetime] NULL,
	[redirect8_url] [varchar](255) NULL,
	[redirect8_image] [varchar](255) NULL,
	[redirect8_start_at] [datetime] NULL,
	[redirect8_end_at] [datetime] NULL,
	[redirect9_url] [varchar](255) NULL,
	[redirect9_image] [varchar](255) NULL,
	[redirect9_start_at] [datetime] NULL,
	[redirect9_end_at] [datetime] NULL,
	[redirect10_url] [varchar](255) NULL,
	[redirect10_image] [varchar](255) NULL,
	[redirect10_start_at] [datetime] NULL,
	[redirect10_end_at] [datetime] NULL,
 CONSTRAINT [PK_gamepark_redirect_page_rules] PRIMARY KEY CLUSTERED 
(
	[rule_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gamepark_prizes]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gamepark_prizes](
	[prize_id] [int] NOT NULL,
	[game_id] [int] NOT NULL,
	[prize_order] [int] NOT NULL,
	[prize_name] [varchar](120) NOT NULL,
	[prize_type_id] [int] NOT NULL,
	[rule_id] [int] NULL,
	[add_coin] [int] NULL,
	[add_coin_max] [int] NULL,
	[add_coupon_id] [int] NULL,
	[add_coupon_max] [int] NULL,
	[checkin_expire_date] [int] NULL,
	[prize_rate] [int] NULL,
	[uncondition_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[result_id] [varchar](16) NULL,
 CONSTRAINT [PK_game_prizes_1] PRIMARY KEY CLUSTERED 
(
	[prize_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gamepark_prize_types]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gamepark_prize_types](
	[prize_type_id] [int] NOT NULL,
	[prize_type_name] [varchar](120) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_game_prize_types] PRIMARY KEY CLUSTERED 
(
	[prize_type_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gamepark_places]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gamepark_places](
	[place_id] [int] NOT NULL,
	[place_name] [varchar](120) NOT NULL,
	[lat] [float] NOT NULL,
	[lon] [float] NOT NULL,
	[margin] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_game_places] PRIMARY KEY CLUSTERED 
(
	[place_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gamepark_games]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gamepark_games](
	[game_id] [int] NOT NULL,
	[game_title] [varchar](120) NOT NULL,
	[game_identifier] [varchar](32) NOT NULL,
	[point_master_code] [varchar](32) NOT NULL,
	[point_master_code_detail] [varchar](32) NOT NULL,
	[login_flag] [tinyint] NOT NULL,
	[count_flag] [tinyint] NOT NULL,
	[count_limit] [tinyint] NULL,
	[start_datetime] [datetime] NOT NULL,
	[end_datetime] [datetime] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_games] PRIMARY KEY CLUSTERED 
(
	[game_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gamepark_customer_distribute_rules]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gamepark_customer_distribute_rules](
	[id] [int] NOT NULL,
	[game_id] [varchar](120) NOT NULL,
	[name] [varchar](255) NOT NULL,
	[device] [tinyint] NULL,
	[redirect_url] [varchar](255) NOT NULL,
	[redirect_image] [varchar](255) NOT NULL,
	[redirect_start_at] [datetime] NULL,
	[redirect_end_at] [datetime] NULL,
	[priority] [int] NOT NULL,
	[daily_customers_limit] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_gamepark_customer_distribute_rules] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_gamepark_customer_distribute_rules_001] ON [dbo].[gamepark_customer_distribute_rules] 
(
	[game_id] ASC,
	[redirect_start_at] ASC,
	[redirect_end_at] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[gamepark_complete_banners]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gamepark_complete_banners](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[game_id] [int] NOT NULL,
	[point_site_type] [tinyint] NOT NULL,
	[detail_text_first] [varchar](128) NULL,
	[detail_text_second] [varchar](128) NULL,
	[detail_text_third] [varchar](128) NULL,
	[pc_upload_id_first] [int] NULL,
	[pc_upload_id_second] [int] NULL,
	[pc_upload_id_third] [int] NULL,
	[smart_upload_id_first] [int] NULL,
	[smart_upload_id_second] [int] NULL,
	[smart_upload_id_third] [int] NULL,
	[pc_destination_url_first] [varchar](256) NULL,
	[pc_destination_url_second] [varchar](256) NULL,
	[pc_destination_url_third] [varchar](256) NULL,
	[smart_destination_url_first] [varchar](256) NULL,
	[smart_destination_url_second] [varchar](256) NULL,
	[smart_destination_url_third] [varchar](256) NULL,
	[coin_get_game_id] [int] NULL,
	[coin_get_flag] [int] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[link_type] [tinyint] NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_gamepark_complete_banners] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_gamepark_complete_banners_001] ON [dbo].[gamepark_complete_banners] 
(
	[game_id] ASC,
	[display_date_from] ASC,
	[display_date_to] ASC,
	[display_flag] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[gamepark_checkins]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gamepark_checkins](
	[checkin_id] [int] IDENTITY(1000,1) NOT FOR REPLICATION NOT NULL,
	[play_id] [int] NOT NULL,
	[issue_datetime] [datetime] NOT NULL,
	[place_id] [int] NULL,
	[checkin_datetime] [datetime] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_game_checkin] PRIMARY KEY CLUSTERED 
(
	[checkin_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[gamepark_at_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gamepark_at_members](
	[play_id] [int] IDENTITY(1000,1) NOT FOR REPLICATION NOT NULL,
	[game_id] [int] NOT NULL,
	[at_member_id] [int] NOT NULL,
	[play_date] [datetime] NOT NULL,
	[prize_id] [int] NULL,
	[rule_id] [int] NULL,
	[recieved_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[exec_date] [date] NULL,
	[play_count] [int] NULL,
	[distribute_id] [int] NULL,
 CONSTRAINT [PK_game_at_members] PRIMARY KEY CLUSTERED 
(
	[play_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [<Name of Missing Index, sysname,>] ON [dbo].[gamepark_at_members] 
(
	[game_id] ASC,
	[deleted_flag] ASC,
	[exec_date] ASC,
	[distribute_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_gamepark_at_members_001] ON [dbo].[gamepark_at_members] 
(
	[prize_id] ASC,
	[play_date] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_gamepark_at_members_002] ON [dbo].[gamepark_at_members] 
(
	[play_date] ASC,
	[game_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_gamepark_at_members_02] ON [dbo].[gamepark_at_members] 
(
	[game_id] ASC,
	[at_member_id] ASC,
	[deleted_flag] ASC,
	[play_date] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[gamecomp_at_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[gamecomp_at_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[point_gadget_masters_id] [int] NOT NULL,
	[at_member_id] [int] NOT NULL,
	[exec_date] [date] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_gamecomp_at_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_gamecomp_at_members_001] ON [dbo].[gamecomp_at_members] 
(
	[point_gadget_masters_id] ASC,
	[at_member_id] ASC,
	[exec_date] ASC,
	[deleted_flag] ASC
)
INCLUDE ( [id]) WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[game_group_masters]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[game_group_masters](
	[id] [bigint] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[group_id] [int] NOT NULL,
	[group_name] [varchar](32) NOT NULL,
	[display_time_from] [time](7) NULL,
	[display_time_to] [time](7) NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_game_group_masters] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_game_group_masters_001] ON [dbo].[game_group_masters] 
(
	[group_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[fortune_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[fortune_is_members](
	[point_master_id] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[point_site_type] [int] NOT NULL,
	[earn_coin] [int] NOT NULL,
	[point_master_detail_id] [int] NULL,
	[apply_member_status] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_fortune_is_members] PRIMARY KEY CLUSTERED 
(
	[point_master_id] ASC,
	[istyle_id] ASC,
	[created_at] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[fb_click_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[fb_click_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[like_url] [varchar](512) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_fb_click_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_fb_click_is_members_001] ON [dbo].[fb_click_is_members] 
(
	[istyle_id] ASC,
	[like_url] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[expire_mail_free_edits]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[expire_mail_free_edits](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[delivery_date] [date] NOT NULL,
	[device_flag] [int] NOT NULL,
	[content] [varchar](1024) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[expire_mail_conditions]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[expire_mail_conditions](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[delivery_date] [date] NOT NULL,
	[status] [int] NOT NULL,
	[file_name] [varchar](128) NULL,
	[adbook] [varchar](128) NULL,
	[impid] [int] NULL,
	[mailid] [int] NULL,
	[delivtime] [datetime] NULL,
	[delivid] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[device_flag] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[enquetes]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[enquetes](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[title] [varchar](1024) NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[reward_coins] [int] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_enquetes] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[enquete_questions]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[enquete_questions](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[enquete_id] [int] NOT NULL,
	[question_no] [int] NOT NULL,
	[question] [varchar](1024) NULL,
	[answer_1] [varchar](1024) NULL,
	[answer_2] [varchar](1024) NULL,
	[answer_3] [varchar](1024) NULL,
	[answer_4] [varchar](1024) NULL,
	[answer_5] [varchar](1024) NULL,
	[answer_6] [varchar](1024) NULL,
	[answer_7] [varchar](1024) NULL,
	[answer_8] [varchar](1024) NULL,
	[answer_9] [varchar](1024) NULL,
	[answer_10] [varchar](1024) NULL,
	[answer_text_flag] [tinyint] NOT NULL,
	[answer_text_caption] [varchar](1024) NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_enquete_questions] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_enquete_questions_001] ON [dbo].[enquete_questions] 
(
	[enquete_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[enquete_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[enquete_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[point_master_id] [int] NOT NULL,
	[point_site_id] [int] NOT NULL,
	[enquete_id] [int] NOT NULL,
	[is_member_id] [int] NOT NULL,
	[question_id] [int] NOT NULL,
	[answer_date] [datetime] NOT NULL,
	[response_no] [int] NOT NULL,
	[response_text] [varchar](1024) NULL,
	[enquete_reward_coins] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_enquete_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_enquete_is_members_001] ON [dbo].[enquete_is_members] 
(
	[enquete_id] ASC,
	[question_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_question_is_members_002] ON [dbo].[enquete_is_members] 
(
	[enquete_id] ASC,
	[is_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[diagnose_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[diagnose_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[diagnose_id] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_diagnose_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [index_diagnose_is_members_001] ON [dbo].[diagnose_is_members] 
(
	[diagnose_id] ASC,
	[istyle_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[cpn_click_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[cpn_click_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[cpn_id] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[cpn_url] [varchar](1024) NOT NULL,
	[ad_url] [varchar](1024) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_cpn_click_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[coupon_store]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[coupon_store](
	[id] [bigint] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[coupon_store_name] [varchar](256) NOT NULL,
	[coupon_id] [bigint] NOT NULL,
	[area_code_big] [bigint] NOT NULL,
	[area_code_middle] [bigint] NULL,
	[area_code_small] [bigint] NULL,
	[address] [varchar](256) NOT NULL,
	[exchange_limit] [int] NOT NULL,
	[store_password] [varchar](8) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_coupon_store] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[coupon_member_rel]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[coupon_member_rel](
	[id] [bigint] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[coupon_id] [bigint] NOT NULL,
	[user_id] [bigint] NOT NULL,
	[use_flag] [tinyint] NOT NULL,
	[store_id] [bigint] NULL,
	[time_limit] [datetime] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_coupon_member_rel] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[coupon_campaign_page]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[coupon_campaign_page](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[coupon_campaign_id] [int] NOT NULL,
	[point_site_type] [tinyint] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[main_color] [varchar](12) NULL,
	[font_color] [varchar](12) NULL,
	[pc_sub_color] [varchar](12) NULL,
	[smb_sub_color] [varchar](12) NULL,
	[button_color] [varchar](12) NULL,
	[button_font_color] [varchar](12) NULL,
	[campaign_title] [varchar](512) NULL,
	[pc_main_upload_id] [int] NULL,
	[smb_main_upload_id] [int] NULL,
	[campaign_text] [varchar](2048) NULL,
	[additional_campaign_text] [varchar](2048) NULL,
	[present_upload_id_first] [int] NULL,
	[prize_name_first] [varchar](512) NULL,
	[present_upload_id_second] [int] NULL,
	[prize_name_second] [varchar](512) NULL,
	[present_acceptance_text] [varchar](2048) NULL,
	[new_goods_upload_id] [int] NULL,
	[new_goods_description_text] [varchar](2048) NULL,
	[client_link] [varchar](256) NULL,
	[description_text] [varchar](512) NULL,
	[notes_text] [varchar](2048) NULL,
	[display_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_coupon_campaign_page] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_coupon_campaign_page_001] ON [dbo].[coupon_campaign_page] 
(
	[coupon_campaign_id] ASC,
	[display_date_from] ASC,
	[display_date_to] ASC,
	[display_flag] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[coupon_campaign_master]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[coupon_campaign_master](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[coupon_campaign_code] [varchar](32) NOT NULL,
	[coupon_campaign_name] [varchar](256) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_coupon_campaign_master] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[coupon_area_code_small]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[coupon_area_code_small](
	[id] [bigint] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[area_code_small_name] [varchar](256) NOT NULL,
	[area_code_middle] [bigint] NOT NULL,
	[display_order] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_coupon_area_code_small] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[coupon_area_code_middle]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[coupon_area_code_middle](
	[id] [bigint] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[area_code_middle_name] [varchar](256) NOT NULL,
	[area_code_big] [bigint] NOT NULL,
	[display_order] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_coupon_area_code_middle] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[coupon_area_code_big]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[coupon_area_code_big](
	[id] [bigint] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[area_code_big_name] [varchar](256) NOT NULL,
	[coupon_campaign_id] [int] NOT NULL,
	[display_order] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_coupon_area_code_big] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[coupon]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[coupon](
	[id] [bigint] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[coupon_name] [varchar](256) NOT NULL,
	[disp_flag] [tinyint] NOT NULL,
	[get_date_from] [datetime] NOT NULL,
	[get_date_to] [datetime] NOT NULL,
	[use_date_from] [datetime] NOT NULL,
	[use_date_to] [datetime] NOT NULL,
	[coupon_info] [varchar](512) NOT NULL,
	[free_word] [varchar](512) NULL,
	[coupon_image] [int] NULL,
	[coupon_campaign_id] [int] NOT NULL,
	[exchange_point] [int] NOT NULL,
	[exchange_coin] [int] NOT NULL,
	[immediate_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_coupon] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[contents_frames]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[contents_frames](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_site_type] [tinyint] NOT NULL,
	[site_type_code] [int] NOT NULL,
	[otoku_type_code] [int] NOT NULL,
	[service_type_code] [int] NOT NULL,
	[campaign_title] [varchar](512) NOT NULL,
	[campaign_detail_word] [varchar](1024) NOT NULL,
	[brand_name] [varchar](256) NULL,
	[category] [varchar](256) NULL,
	[area_name] [varchar](256) NULL,
	[prefectures_name] [varchar](256) NULL,
	[pc_upload_id] [int] NULL,
	[smart_upload_id] [int] NULL,
	[pc_image_url] [varchar](256) NULL,
	[smart_image_url] [varchar](256) NULL,
	[pc_destination_url] [varchar](512) NULL,
	[smart_destination_url] [varchar](512) NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[priority] [int] NOT NULL,
	[detail_link_flag] [tinyint] NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[recommend_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[top_display_flag] [int] NOT NULL,
	[coin_get_flag] [int] NOT NULL,
	[game_id] [int] NULL,
	[campaign_detail_word_html] [varchar](8000) NULL,
	[image_display_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_contents_frames] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_contents_frames_001] ON [dbo].[contents_frames] 
(
	[display_date_from] ASC,
	[display_date_to] ASC,
	[display_flag] ASC,
	[top_display_flag] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[common_headers]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[common_headers](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[header_type] [tinyint] NOT NULL,
	[point_site_type] [tinyint] NOT NULL,
	[upload_id] [int] NULL,
	[spn_upload_id] [int] NULL,
	[login_upload_id] [int] NULL,
	[spn_login_upload_id] [int] NULL,
	[image_url] [varchar](256) NULL,
	[spn_image_url] [varchar](256) NULL,
	[login_image_url] [varchar](256) NULL,
	[spn_login_image_url] [varchar](256) NULL,
	[word] [varchar](80) NULL,
	[login_word] [varchar](80) NULL,
	[destination_url] [varchar](512) NULL,
	[login_destination_url] [varchar](512) NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[display_order] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_common_headers] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[campaign_redirect_masters]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[campaign_redirect_masters](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[campaign_code] [varchar](16) NOT NULL,
	[redirect_url_pc] [varchar](1024) NULL,
	[redirect_url_spn] [varchar](1024) NULL,
	[start_date] [datetime] NOT NULL,
	[end_date] [datetime] NOT NULL,
	[disable_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_campaign_redirect_masters] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[campaign_redirect_histories]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[campaign_redirect_histories](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[campaign_id] [int] NULL,
	[redirected_at] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_campaign_redirect_histories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[batch_regist_reserves]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[batch_regist_reserves](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[kind] [int] NOT NULL,
	[service_code] [varchar](16) NOT NULL,
	[point_type] [int] NOT NULL,
	[point] [int] NOT NULL,
	[exec_date] [datetime] NOT NULL,
	[expiration_month] [int] NOT NULL,
	[content] [varchar](256) NOT NULL,
	[remarks] [varchar](4000) NOT NULL,
	[display_remarks] [varchar](512) NULL,
	[point_master_id] [int] NOT NULL,
	[point_master_code] [varchar](16) NOT NULL,
	[exec_result] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_batch_regist_reserves] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[batch_regist_reserve_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[batch_regist_reserve_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[batch_regist_reserve_id] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[exec_result] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_batch_regist_reserve_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[articles]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[articles](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[title] [varchar](1024) NOT NULL,
	[layout_type] [int] NOT NULL,
	[article_type] [int] NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[fee_coins] [int] NULL,
	[enquete_id] [int] NULL,
	[present_url] [varchar](1024) NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[pc_thumbnail_id] [int] NULL,
	[sp_thumbnail_id] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_articles] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[article_sections]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[article_sections](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[article_id] [int] NOT NULL,
	[page] [int] NOT NULL,
	[section_no] [int] NOT NULL,
	[section_title] [varchar](1024) NULL,
	[section_text] [varchar](max) NULL,
	[image_id] [int] NULL,
	[image_caption] [varchar](1024) NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_article_sections] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_article_sections_001] ON [dbo].[article_sections] 
(
	[article_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[article_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[article_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[point_master_id] [int] NOT NULL,
	[point_site_id] [int] NOT NULL,
	[article_id] [int] NOT NULL,
	[is_member_id] [int] NOT NULL,
	[article_type] [int] NOT NULL,
	[exec_date] [datetime] NOT NULL,
	[fee_coins] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_article_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_article_is_members_001] ON [dbo].[article_is_members] 
(
	[article_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_article_is_members_002] ON [dbo].[article_is_members] 
(
	[article_id] ASC,
	[is_member_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[aggregate_result_shopping_point]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[aggregate_result_shopping_point](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[aggregate_date] [datetime] NOT NULL,
	[aggregate_type] [int] NOT NULL,
	[total_point_flag] [tinyint] NOT NULL,
	[service_id] [int] NULL,
	[total_grant_point] [bigint] NOT NULL,
	[total_grant_uu] [int] NOT NULL,
	[total_use_point] [bigint] NOT NULL,
	[total_use_uu] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_aggregate_result_shopping_point] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[aggregate_result_revocation_balance_old]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[aggregate_result_revocation_balance_old](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[aggregate_date] [datetime] NOT NULL,
	[aggregate_type] [int] NOT NULL,
	[bc_revocation_all] [bigint] NOT NULL,
	[bc_revocation_uu_all] [int] NOT NULL,
	[bc_revocation_for_resign] [bigint] NOT NULL,
	[bc_revocation_uu_for_resign] [int] NOT NULL,
	[sp_revocation_all] [bigint] NOT NULL,
	[sp_revocation_uu_all] [int] NOT NULL,
	[sp_revocation_for_resign] [bigint] NOT NULL,
	[sp_revocation_uu_for_resign] [int] NOT NULL,
	[bc_balance_all] [bigint] NOT NULL,
	[bc_balance_uu_all] [int] NOT NULL,
	[sp_balance_all] [bigint] NOT NULL,
	[sp_balance_uu_all] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_aggregate_result_revocation_balance_old] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[aggregate_result_revocation_balance]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[aggregate_result_revocation_balance](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[aggregate_date] [datetime] NOT NULL,
	[aggregate_type] [int] NOT NULL,
	[bc_revocation_expire_all] [bigint] NOT NULL,
	[bc_revocation_expire_uu_all] [int] NOT NULL,
	[bc_revocation_resign_all] [bigint] NOT NULL,
	[bc_revocation_resign_uu_all] [int] NOT NULL,
	[sp_revocation_expire_com] [bigint] NOT NULL,
	[sp_revocation_expire_uu_com] [int] NOT NULL,
	[sp_revocation_expire_store] [bigint] NOT NULL,
	[sp_revocation_expire_uu_store] [int] NOT NULL,
	[sp_revocation_expire_cosme] [bigint] NOT NULL,
	[sp_revocation_expire_uu_cosme] [int] NOT NULL,
	[sp_revocation_resign_com] [bigint] NOT NULL,
	[sp_revocation_resign_uu_com] [int] NOT NULL,
	[sp_revocation_resign_store] [bigint] NOT NULL,
	[sp_revocation_resign_uu_store] [int] NOT NULL,
	[sp_revocation_resign_cosme] [bigint] NOT NULL,
	[sp_revocation_resign_uu_cosme] [int] NOT NULL,
	[bc_balance_all] [bigint] NOT NULL,
	[bc_balance_uu_all] [int] NOT NULL,
	[sp_balance_com] [bigint] NOT NULL,
	[sp_balance_uu_com] [int] NOT NULL,
	[sp_balance_store] [bigint] NOT NULL,
	[sp_balance_uu_store] [int] NOT NULL,
	[sp_balance_cosme] [bigint] NOT NULL,
	[sp_balance_uu_cosme] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[sp_revocation_expire_ispot] [bigint] NOT NULL,
	[sp_revocation_expire_uu_ispot] [int] NOT NULL,
	[sp_revocation_resign_ispot] [bigint] NOT NULL,
	[sp_revocation_resign_uu_ispot] [int] NOT NULL,
	[sp_balance_ispot] [bigint] NOT NULL,
	[sp_balance_uu_ispot] [int] NOT NULL,
 CONSTRAINT [PK_aggregate_result_revocation_balance] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[aggregate_result_range_balance]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[aggregate_result_range_balance](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[aggregate_date] [datetime] NOT NULL,
	[range_yen] [varchar](16) NOT NULL,
	[bc_uu] [int] NOT NULL,
	[total_bc_yen] [bigint] NOT NULL,
	[sp_uu] [int] NOT NULL,
	[total_sp_yen] [bigint] NOT NULL,
	[bc_sp_uu] [int] NOT NULL,
	[total_bc_sp_yen] [bigint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_aggregate_result_range_balance] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[aggregate_result_program_shopping_point]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[aggregate_result_program_shopping_point](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[aggregate_date] [datetime] NOT NULL,
	[aggregate_type] [int] NOT NULL,
	[total_point_flag] [tinyint] NOT NULL,
	[point_master_code] [varchar](16) NULL,
	[total_grant_point] [bigint] NOT NULL,
	[total_grant_uu] [int] NOT NULL,
	[pc_grant_point] [bigint] NOT NULL,
	[pc_grant_uu] [int] NOT NULL,
	[sp_grant_point] [bigint] NOT NULL,
	[sp_grant_uu] [int] NOT NULL,
	[mb_grant_point] [bigint] NOT NULL,
	[mb_grant_uu] [int] NOT NULL,
	[other_grant_point] [bigint] NOT NULL,
	[other_grant_uu] [int] NOT NULL,
	[total_use_point] [bigint] NOT NULL,
	[total_use_uu] [int] NOT NULL,
	[pc_use_point] [bigint] NOT NULL,
	[pc_use_uu] [int] NOT NULL,
	[sp_use_point] [bigint] NOT NULL,
	[sp_use_uu] [int] NOT NULL,
	[mb_use_point] [bigint] NOT NULL,
	[mb_use_uu] [int] NOT NULL,
	[other_use_point] [bigint] NOT NULL,
	[other_use_uu] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_aggregate_result_program_shopping_point] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[aggregate_result_beauty_coin]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[aggregate_result_beauty_coin](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[aggregate_date] [datetime] NOT NULL,
	[aggregate_type] [int] NOT NULL,
	[total_point_flag] [tinyint] NOT NULL,
	[point_master_code] [varchar](16) NULL,
	[total_grant_point] [bigint] NOT NULL,
	[total_grant_uu] [int] NOT NULL,
	[pc_grant_point] [bigint] NOT NULL,
	[pc_grant_uu] [int] NOT NULL,
	[sp_grant_point] [bigint] NOT NULL,
	[sp_grant_uu] [int] NOT NULL,
	[mb_grant_point] [bigint] NOT NULL,
	[mb_grant_uu] [int] NOT NULL,
	[other_grant_point] [bigint] NOT NULL,
	[other_grant_uu] [int] NOT NULL,
	[total_use_point] [bigint] NOT NULL,
	[total_use_uu] [int] NOT NULL,
	[pc_use_point] [bigint] NOT NULL,
	[pc_use_uu] [int] NOT NULL,
	[sp_use_point] [bigint] NOT NULL,
	[sp_use_uu] [int] NOT NULL,
	[mb_use_point] [bigint] NOT NULL,
	[mb_use_uu] [int] NOT NULL,
	[other_use_point] [bigint] NOT NULL,
	[other_use_uu] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[app_grant_point] [bigint] NOT NULL,
	[app_grant_uu] [int] NOT NULL,
	[app_use_point] [bigint] NOT NULL,
	[app_use_uu] [int] NOT NULL,
 CONSTRAINT [PK_aggregate_result_beauty_coin] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[aggregate_result_ana_shopping_point]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[aggregate_result_ana_shopping_point](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[aggregate_date] [datetime] NOT NULL,
	[max_preserve_point] [bigint] NULL,
	[member_count] [int] NOT NULL,
	[com_amount_all] [bigint] NOT NULL,
	[com_use_point_all] [bigint] NOT NULL,
	[com_purchase_member_count] [int] NOT NULL,
	[com_purchase_count] [bigint] NOT NULL,
	[store_use_point_all] [bigint] NOT NULL,
	[store_purchase_member_count] [int] NOT NULL,
	[store_purchase_count] [bigint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[store_amount_all] [bigint] NOT NULL,
 CONSTRAINT [PK_aggregate_result_ana_shopping_point] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[aggregate_result_ana_beauty_coin]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[aggregate_result_ana_beauty_coin](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[aggregate_date] [datetime] NOT NULL,
	[max_preserve_coin] [bigint] NULL,
	[member_count] [int] NOT NULL,
	[exchange_coin_total] [bigint] NOT NULL,
	[exchange_point_total] [bigint] NOT NULL,
	[exchange_uu_total] [int] NOT NULL,
	[com_amount_all] [bigint] NOT NULL,
	[com_use_point_all] [bigint] NOT NULL,
	[com_purchase_member_count] [int] NOT NULL,
	[com_purchase_count] [bigint] NOT NULL,
	[store_use_point_all] [bigint] NOT NULL,
	[store_purchase_member_count] [int] NOT NULL,
	[store_purchase_count] [bigint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[store_amount_all] [bigint] NOT NULL,
 CONSTRAINT [PK_aggregate_result_ana_beauty_coin] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[af_data_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[af_data_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[proc_id] [varchar](768) NOT NULL,
	[istyle_id] [int] NOT NULL,
	[ad_company_id] [varchar](16) NOT NULL,
	[ad_id] [int] NOT NULL,
	[ad_commodity_id] [varchar](32) NOT NULL,
	[order_id] [varchar](256) NULL,
	[sales_at] [datetime] NULL,
	[approval_at] [datetime] NULL,
	[point] [int] NOT NULL,
	[sales] [int] NULL,
	[sales_amount] [int] NULL,
	[commision] [int] NULL,
	[receive_url] [varchar](1024) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_af_data_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_af_data_is_members_001] ON [dbo].[af_data_is_members] 
(
	[proc_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_af_data_is_members_002] ON [dbo].[af_data_is_members] 
(
	[point] ASC,
	[ad_company_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_af_data_is_members_003] ON [dbo].[af_data_is_members] 
(
	[istyle_id] ASC,
	[ad_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[af_click_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[af_click_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[ad_company_id] [varchar](16) NOT NULL,
	[ad_id] [int] NOT NULL,
	[ad_url] [varchar](1024) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_af_click_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_af_click_is_members_001] ON [dbo].[af_click_is_members] 
(
	[istyle_id] ASC,
	[ad_id] ASC,
	[ad_company_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ad_gifts]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[ad_gifts](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[gift_name] [varchar](512) NULL,
	[display_flag] [tinyint] NULL,
	[display_date_from] [datetime] NULL,
	[display_date_to] [datetime] NULL,
	[display_type] [tinyint] NULL,
	[category_type] [tinyint] NULL,
	[pc_campaign_url] [varchar](1024) NULL,
	[pc_image_id] [int] NULL,
	[sp_campaign_url] [varchar](1024) NULL,
	[sp_banner_image_id] [int] NULL,
	[sp_image_id] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_ad_gifts] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[ad_companies]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[ad_companies](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[ad_company_id] [varchar](16) NOT NULL,
	[ad_company_name] [varchar](128) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_ad_companies] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY],
 CONSTRAINT [UQ_ad_companies_ad_company_id] UNIQUE NONCLUSTERED 
(
	[ad_company_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[ad_commodities]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[ad_commodities](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[ad_commodity_id] [varchar](32) NOT NULL,
	[ad_commodity_name] [varchar](512) NOT NULL,
	[ad_company_id] [varchar](16) NOT NULL,
	[point_type] [tinyint] NOT NULL,
	[point] [int] NOT NULL,
	[ad_url] [varchar](1024) NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[display_type] [tinyint] NOT NULL,
	[member_status] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[sort_no] [int] NULL,
	[icon_flag] [tinyint] NULL,
	[category_type] [tinyint] NULL,
	[premium_flag] [tinyint] NULL,
	[genre_name] [varchar](512) NULL,
	[catch_phrase] [varchar](512) NULL,
	[appeal_text] [varchar](2048) NULL,
	[provided_company_name] [varchar](512) NULL,
	[coin_expected_date] [varchar](512) NULL,
	[notes] [varchar](2048) NULL,
	[image_upload_id] [int] NULL,
	[condition1_text] [varchar](512) NULL,
	[condition2_text] [varchar](512) NULL,
	[dummy_point] [int] NULL,
	[display_flag] [tinyint] NULL,
	[display_app_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_ad_commodities] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_ad_commodities_001] ON [dbo].[ad_commodities] 
(
	[ad_commodity_id] ASC,
	[ad_company_id] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ad_campaign_banners]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[ad_campaign_banners](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[banner_title] [varchar](512) NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[pc_upload_id] [int] NULL,
	[sp_upload_id] [int] NULL,
	[url_pc] [varchar](2083) NULL,
	[url_sp] [varchar](2083) NULL,
	[display_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_ad_campaign_banners] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_campaign_frames]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_campaign_frames](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_site_type] [int] NOT NULL,
	[master_type] [int] NOT NULL,
	[master_type_id] [int] NULL,
	[point_type] [int] NOT NULL,
	[title] [varchar](512) NOT NULL,
	[body] [varchar](2048) NOT NULL,
	[catch_copy] [varchar](256) NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[upload_id] [int] NULL,
	[use_upload_id] [int] NULL,
	[url_pc] [varchar](2083) NULL,
	[url_sp] [varchar](2083) NULL,
	[url_mobile] [varchar](2083) NULL,
	[display_page_type] [int] NOT NULL,
	[display_order] [int] NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[link_type] [tinyint] NOT NULL,
	[display_login] [tinyint] NULL,
	[icon_upload_id] [int] NULL,
 CONSTRAINT [PK_point_campaign_frames] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_areas]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_areas](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[area_name] [varchar](256) NOT NULL,
	[area_name_id] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_areas] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[pickup_areas]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[pickup_areas](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[prefectures_name_id] [int] NOT NULL,
	[disp_prefectures_name_id] [int] NOT NULL,
	[sort] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_pickup_areas] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[pickup]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[pickup](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_site_type] [tinyint] NOT NULL,
	[site_type_code] [int] NOT NULL,
	[otoku_type_code] [int] NOT NULL,
	[service_type_code] [int] NOT NULL,
	[identifier] [varchar](64) NOT NULL,
	[campaign_title] [varchar](512) NULL,
	[campaign_detail_word] [varchar](1024) NULL,
	[brand_name] [varchar](256) NULL,
	[category] [varchar](256) NULL,
	[area_name] [varchar](256) NULL,
	[area_name_id] [int] NULL,
	[prefectures_name] [varchar](256) NULL,
	[prefectures_name_id] [int] NULL,
	[pc_image_url] [varchar](256) NULL,
	[smart_image_url] [varchar](256) NULL,
	[pc_destination_url] [varchar](512) NULL,
	[smart_destination_url] [varchar](512) NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[detail_link_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[top_display_flag] [int] NOT NULL,
	[coin_get_flag] [int] NOT NULL,
	[game_id] [int] NULL,
	[vip_sort] [int] NULL,
	[discount_type] [tinyint] NULL,
	[discount_price] [int] NULL,
	[sname] [varchar](256) NULL,
	[zip] [varchar](7) NULL,
	[address] [varchar](256) NULL,
	[main_area_name] [varchar](256) NULL,
	[sub_area_name] [varchar](256) NULL,
	[latitude] [float] NULL,
	[longitude] [float] NULL,
 CONSTRAINT [PK_pickup] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_pickup_001] ON [dbo].[pickup] 
(
	[display_date_from] ASC,
	[display_date_to] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[otokuapp_push_result]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[otokuapp_push_result](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[push_id] [varchar](64) NOT NULL,
	[push_time] [time](7) NOT NULL,
	[success_cnt] [int] NOT NULL,
	[false_cnt] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_otokuapp_push_result] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_otokuapp_push_result_001] ON [dbo].[otokuapp_push_result] 
(
	[push_id] ASC,
	[push_time] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[otokuapp_push_reg]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[otokuapp_push_reg](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[reg_id] [varchar](4096) NOT NULL,
	[istyle_id] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_otokuapp_push_reg] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_otokuapp_push_reg_001] ON [dbo].[otokuapp_push_reg] 
(
	[istyle_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_otokuapp_push_reg_002] ON [dbo].[otokuapp_push_reg] 
(
	[reg_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[otokuapp_pre_registrations]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[otokuapp_pre_registrations](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[pre_register_code] [varchar](128) NOT NULL,
	[birthday] [datetime] NOT NULL,
	[pref_id] [int] NOT NULL,
	[skin_id] [int] NOT NULL,
	[sez_id] [int] NOT NULL,
	[password] [varchar](64) NOT NULL,
	[pc_email] [varchar](128) NULL,
	[mbl_email] [varchar](128) NULL,
	[blood_type_id] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_otokuapp_pre_registrations] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_otokuapp_pre_registrations_001] ON [dbo].[otokuapp_pre_registrations] 
(
	[pre_register_code] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[otokuapp_manual_push]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[otokuapp_manual_push](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[push_date] [date] NOT NULL,
	[push_hour] [varchar](2) NOT NULL,
	[ticker] [varchar](64) NOT NULL,
	[title] [varchar](64) NOT NULL,
	[message] [varchar](64) NOT NULL,
	[image_upload_id] [int] NOT NULL,
	[text] [text] NOT NULL,
	[goto_url] [varchar](1024) NULL,
	[screen] [int] NOT NULL,
	[btn_text] [varchar](64) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_otokuapp_manual_push] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_otokuapp_manual_push_001] ON [dbo].[otokuapp_manual_push] 
(
	[push_date] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[otokuapp_mainte_schedule]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[otokuapp_mainte_schedule](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[start_time] [datetime] NOT NULL,
	[end_time] [datetime] NOT NULL,
	[text] [text] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_otokuapp_mainte_schedule] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_otokuapp_mainte_schedule_001] ON [dbo].[otokuapp_mainte_schedule] 
(
	[start_time] ASC,
	[end_time] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[otokuapp_client_ids]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[otokuapp_client_ids](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[uuid] [varchar](128) NOT NULL,
	[client_id] [varchar](128) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_otokuapp_client_ids] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_otokuapp_client_ids_001] ON [dbo].[otokuapp_client_ids] 
(
	[uuid] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_otokuapp_client_ids_002] ON [dbo].[otokuapp_client_ids] 
(
	[client_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[omikuji_session_histories]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji_session_histories](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[device_flag] [int] NOT NULL,
	[omikuji_project_id] [int] NOT NULL,
	[omikuji_segment_id] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[history_at] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_omikuji_session_histories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[omikuji_segments]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji_segments](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[omikuji_project_id] [int] NOT NULL,
	[name] [varchar](255) NOT NULL,
	[attribute] [int] NOT NULL,
	[age_from] [int] NULL,
	[age_to] [int] NULL,
	[hair_type_id] [int] NULL,
	[skin_type_id] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[prefecture_id] [int] NULL,
	[image_pattern] [int] NULL,
 CONSTRAINT [PK_omikuji_segments] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[omikuji_segment_summary]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji_segment_summary](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[record_flag] [int] NOT NULL,
	[omikuji_segment_id] [int] NOT NULL,
	[device_flag] [int] NOT NULL,
	[session_counts] [int] NOT NULL,
	[unique_user_counts] [int] NOT NULL,
	[summary_at] [datetime] NOT NULL,
	[aggregated_at] [date] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_omikuji_segment_summary] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[omikuji_segment_materials]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji_segment_materials](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[omikuji_segment_id] [int] NOT NULL,
	[device_flag] [int] NOT NULL,
	[bg_image_id] [int] NOT NULL,
	[logo_image_id] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_omikuji_segment_materials] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[omikuji_projects]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji_projects](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[name] [varchar](255) NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[prize_sync_flag] [tinyint] NOT NULL,
	[get_button_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_omikuji_projects] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[morning_pre_registrations]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[morning_pre_registrations](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[user_id] [int] NOT NULL,
	[unique_key] [varchar](64) NOT NULL,
	[email] [varchar](139) NULL,
	[delivery_time] [time](7) NULL,
	[mail_type_flag] [smallint] NOT NULL,
	[delivered_flag] [smallint] NOT NULL,
	[action_type] [smallint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_morning_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[morning_mail_free_edits]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[morning_mail_free_edits](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[delivery_date] [date] NOT NULL,
	[mail_type_flag] [smallint] NOT NULL,
	[content] [varchar](1024) NULL,
	[campaign_banner_alt] [varchar](256) NULL,
	[campaign_banner_link] [varchar](256) NULL,
	[campaign_banner_img] [varchar](256) NULL,
	[free_frame_link1] [varchar](256) NULL,
	[free_frame_title1] [varchar](512) NULL,
	[free_frame_text1] [varchar](512) NULL,
	[free_frame_link2] [varchar](256) NULL,
	[free_frame_title2] [varchar](512) NULL,
	[free_frame_text2] [varchar](512) NULL,
	[free_frame_link3] [varchar](256) NULL,
	[free_frame_title3] [varchar](512) NULL,
	[free_frame_text3] [varchar](512) NULL,
	[free_frame_link4] [varchar](256) NULL,
	[free_frame_title4] [varchar](512) NULL,
	[free_frame_text4] [varchar](512) NULL,
	[free_frame_link5] [varchar](256) NULL,
	[free_frame_title5] [varchar](512) NULL,
	[free_frame_text5] [varchar](512) NULL,
	[delivery_mail_flag] [smallint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[campaign_banner_img_upload_id] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[morning_mail_conditions]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[morning_mail_conditions](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[delivery_date] [date] NOT NULL,
	[status] [int] NOT NULL,
	[file_name] [varchar](128) NULL,
	[adbook] [varchar](128) NULL,
	[impid] [int] NULL,
	[mailid] [int] NULL,
	[delivtime] [datetime] NULL,
	[delivid] [int] NULL,
	[mail_type_flag] [smallint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[morning_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[morning_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[user_id] [int] NOT NULL,
	[email] [varchar](139) NOT NULL,
	[delivery_time] [time](7) NULL,
	[mail_type_flag] [smallint] NOT NULL,
	[delivered_flag] [smallint] NOT NULL,
	[action_type] [smallint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_morning_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[migration_excursion_pv]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[migration_excursion_pv](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[started_at] [datetime] NOT NULL,
	[pc_pv] [int] NOT NULL,
	[smart_phone_pv] [int] NOT NULL,
	[jp_mobile_pv] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_migration_excursion_pv] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[mgm_is_invitees]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[mgm_is_invitees](
	[istyle_id] [int] NOT NULL,
	[introducer_id] [varchar](40) NOT NULL,
	[campaign_code] [varchar](16) NOT NULL,
	[point_master_id] [int] NULL,
	[point_master_detail_id] [int] NULL,
	[earn_points] [int] NOT NULL,
	[point_receipt_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[processed_flag] [tinyint] NOT NULL,
	[device_type] [tinyint] NOT NULL,
 CONSTRAINT [PK_mgm_is_invitees] PRIMARY KEY CLUSTERED 
(
	[istyle_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[mgm_is_introducers]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[mgm_is_introducers](
	[istyle_id] [int] NOT NULL,
	[introducer_istyle_id] [int] NOT NULL,
	[point_master_id] [int] NOT NULL,
	[point_master_detail_id] [int] NOT NULL,
	[earn_points] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_mgm_is_introducers] PRIMARY KEY CLUSTERED 
(
	[istyle_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[mgm_introducers]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[mgm_introducers](
	[istyle_id] [int] NOT NULL,
	[introducer_id] [varchar](40) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_mgm_introducers] PRIMARY KEY CLUSTERED 
(
	[istyle_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[mgm_campaign_code]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[mgm_campaign_code](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[campaign_code] [varchar](16) NOT NULL,
	[point_master_code] [varchar](16) NOT NULL,
	[point_master_detail_code] [varchar](16) NOT NULL,
	[points] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_mgm_campaign_code] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[main_banners]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[main_banners](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_site_type] [int] NOT NULL,
	[display_type] [int] NOT NULL,
	[alt_text] [varchar](50) NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[pc_upload_id] [varchar](256) NULL,
	[mobile_upload_id] [varchar](256) NULL,
	[url_pc] [varchar](512) NULL,
	[url_sp] [varchar](512) NULL,
	[display_order] [int] NOT NULL,
	[display_flag] [int] NOT NULL,
	[link_type] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[site_type_code] [int] NOT NULL,
 CONSTRAINT [PK_main_banners] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_main_banners_001] ON [dbo].[main_banners] 
(
	[point_site_type] ASC,
	[display_type] ASC,
	[link_type] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_main_banners_002] ON [dbo].[main_banners] 
(
	[display_date_from] ASC,
	[display_date_to] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[omikuji_creatives]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji_creatives](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[omikuji_segment_id] [int] NOT NULL,
	[device_flag] [int] NOT NULL,
	[creative_no] [int] NOT NULL,
	[name] [varchar](255) NULL,
	[prize_image_id] [int] NOT NULL,
	[prize_url] [varchar](255) NULL,
	[point_master_detail_code] [varchar](16) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_omikuji_creatives] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[omikuji_creative_summary]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji_creative_summary](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[record_flag] [int] NOT NULL,
	[omikuji_creative_id] [int] NOT NULL,
	[device_flag] [int] NOT NULL,
	[scene_flag] [int] NOT NULL,
	[display_counts] [int] NOT NULL,
	[click_counts] [int] NOT NULL,
	[summary_at] [datetime] NOT NULL,
	[aggregated_at] [date] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_omikuji_creative_summary] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[omikuji_creative_display_histories]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji_creative_display_histories](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[device_flag] [int] NOT NULL,
	[omikuji_project_id] [int] NOT NULL,
	[omikuji_segment_id] [int] NOT NULL,
	[omikuji_creative_id] [int] NOT NULL,
	[scene_flag] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[history_at] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_omikuji_creative_display_histories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_omikuji_creative_display_histories_001] ON [dbo].[omikuji_creative_display_histories] 
(
	[history_at] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[omikuji_creative_click_histories]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji_creative_click_histories](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[device_flag] [int] NOT NULL,
	[omikuji_project_id] [int] NOT NULL,
	[omikuji_segment_id] [int] NOT NULL,
	[omikuji_creative_id] [int] NOT NULL,
	[scene_flag] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[history_at] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_omikuji_creative_click_histories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[omikuji_at_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji_at_members](
	[point_master_id] [int] NOT NULL,
	[at_member_id] [int] NOT NULL,
	[exec_date] [date] NOT NULL,
	[point_site_type] [int] NOT NULL,
	[earn_coin] [int] NOT NULL,
	[point_master_detail_id] [int] NULL,
	[apply_member_status] [int] NULL,
	[apply_campaign_member_status] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[coin_receipt_flag] [tinyint] NULL,
	[prize_creative_id] [int] NULL,
 CONSTRAINT [PK_omikuji_at_members] PRIMARY KEY CLUSTERED 
(
	[point_master_id] ASC,
	[at_member_id] ASC,
	[exec_date] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_omikuji_at_members_001] ON [dbo].[omikuji_at_members] 
(
	[at_member_id] ASC
)
INCLUDE ( [point_master_id],
[exec_date],
[earn_coin],
[point_master_detail_id],
[coin_receipt_flag],
[prize_creative_id]) WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_omikuji_at_members_002] ON [dbo].[omikuji_at_members] 
(
	[point_master_id] ASC,
	[at_member_id] ASC,
	[exec_date] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_omikuji_at_members_003] ON [dbo].[omikuji_at_members] 
(
	[deleted_flag] ASC,
	[point_master_detail_id] ASC
)
INCLUDE ( [point_master_id],
[exec_date],
[earn_coin]) WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_omikuji_at_members_004] ON [dbo].[omikuji_at_members] 
(
	[exec_date] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[point_earn_frames]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_earn_frames](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_category_id] [int] NOT NULL,
	[point_site_type] [int] NOT NULL,
	[point_type] [int] NOT NULL,
	[title] [varchar](512) NOT NULL,
	[body] [varchar](2048) NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[upload_id] [int] NULL,
	[url_pc] [varchar](2083) NULL,
	[url_sp] [varchar](2083) NULL,
	[url_mobile] [varchar](2083) NULL,
	[display_order] [int] NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[point_master_id] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[link_type] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_earn_frames] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_contents]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_contents](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_site_type] [int] NOT NULL,
	[site_type_code] [int] NOT NULL,
	[display_type] [int] NOT NULL,
	[alt_text] [varchar](50) NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[pc_upload_id] [varchar](256) NULL,
	[mobile_upload_id] [varchar](256) NULL,
	[url_pc] [varchar](512) NULL,
	[url_sp] [varchar](512) NULL,
	[display_order] [int] NOT NULL,
	[display_flag] [int] NOT NULL,
	[link_type] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_contents] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_categories]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_categories](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[category_type] [int] NOT NULL,
	[name] [varchar](128) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_categories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[slot_creatives]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slot_creatives](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[slot_segment_id] [int] NOT NULL,
	[device_flag] [int] NOT NULL,
	[creative_no] [int] NOT NULL,
	[name] [varchar](255) NULL,
	[lizhi_image_id] [int] NOT NULL,
	[prize_image_id] [int] NOT NULL,
	[prize_url] [varchar](255) NULL,
	[point_master_detail_code] [varchar](16) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_slot_creatives] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[slot_creative_summary]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slot_creative_summary](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[record_flag] [int] NOT NULL,
	[slot_creative_id] [int] NOT NULL,
	[device_flag] [int] NOT NULL,
	[scene_flag] [int] NOT NULL,
	[display_counts] [int] NOT NULL,
	[click_counts] [int] NOT NULL,
	[summary_at] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[aggregated_at] [date] NOT NULL,
 CONSTRAINT [PK_slot_creative_summary] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[slot_creative_display_histories]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slot_creative_display_histories](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[device_flag] [int] NOT NULL,
	[slot_project_id] [int] NOT NULL,
	[slot_segment_id] [int] NOT NULL,
	[slot_creative_id] [int] NOT NULL,
	[scene_flag] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[history_at] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_slot_creative_display_histories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[slot_creative_click_histories]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slot_creative_click_histories](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[device_flag] [int] NOT NULL,
	[slot_project_id] [int] NOT NULL,
	[slot_segment_id] [int] NOT NULL,
	[slot_creative_id] [int] NOT NULL,
	[scene_flag] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[history_at] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_slot_creative_click_histories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_slot_creative_click_histories_001] ON [dbo].[slot_creative_click_histories] 
(
	[history_at] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[shop_research_master]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[shop_research_master](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[lat] [float] NOT NULL,
	[lon] [float] NOT NULL,
	[enquete_url] [varchar](1024) NOT NULL,
	[name] [varchar](100) NOT NULL,
	[zip_code1] [varchar](3) NOT NULL,
	[zip_code2] [varchar](4) NOT NULL,
	[address1] [varchar](64) NOT NULL,
	[address2] [varchar](64) NULL,
	[telephone] [varchar](32) NOT NULL,
	[business_time] [varchar](256) NOT NULL,
	[reguler_holiday] [varchar](256) NOT NULL,
	[condition] [varchar](100) NULL,
	[point_type] [tinyint] NOT NULL,
	[point] [int] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[activated_at] [datetime] NOT NULL,
	[expire_at] [datetime] NOT NULL,
	[display_order] [int] NOT NULL,
	[display_finish_flag] [tinyint] NOT NULL,
	[display_finish_date] [datetime] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[enquete_url_spn] [varchar](1024) NOT NULL,
 CONSTRAINT [PK_shop_research_master] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[shop_research_checkin_histories]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[shop_research_checkin_histories](
	[id] [bigint] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[shop_research_id] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[checkin_status] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[checkin_at] [datetime] NULL,
	[user_lat] [float] NULL,
	[user_lon] [float] NULL,
 CONSTRAINT [PK_shop_research_checkin_histories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_shop_research_checkin_histories_001] ON [dbo].[shop_research_checkin_histories] 
(
	[shop_research_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_shop_research_checkin_histories_002] ON [dbo].[shop_research_checkin_histories] 
(
	[istyle_id] ASC,
	[checkin_status] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[sansan_member_file]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[sansan_member_file](
	[id] [bigint] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[file_date] [varchar](10) NOT NULL,
	[user_id] [int] NULL,
	[match_count] [int] NOT NULL,
	[status] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_sansan_member_file] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_sansan_member_file_001] ON [dbo].[sansan_member_file] 
(
	[file_date] ASC,
	[user_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[realworld_enquetes_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[realworld_enquetes_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[user_id] [int] NOT NULL,
	[point] [int] NOT NULL,
	[survey_id] [varchar](16) NOT NULL,
	[survey_name] [varchar](512) NOT NULL,
	[answer_date] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [varchar](16) NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [varchar](16) NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [varchar](16) NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_realworld_enquetes_is_members_001] ON [dbo].[realworld_enquetes_is_members] 
(
	[user_id] ASC,
	[survey_id] ASC,
	[survey_name] ASC,
	[answer_date] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[reado_game_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[reado_game_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[user_id] [int] NOT NULL,
	[point] [int] NOT NULL,
	[game_type] [int] NOT NULL,
	[grant_timestamp] [bigint] NOT NULL,
	[grant_date] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[reado_game_batch_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[reado_game_batch_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[user_id] [int] NOT NULL,
	[point] [int] NOT NULL,
	[game_type] [int] NOT NULL,
	[grant_date] [date] NOT NULL,
	[status] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[read_personal_informations]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[read_personal_informations](
	[at_member_id] [int] NOT NULL,
	[information_type] [tinyint] NOT NULL,
	[information_cd] [varchar](20) NOT NULL,
	[point_site_type] [int] NOT NULL,
	[read_datetime] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_read_personal_informations] PRIMARY KEY CLUSTERED 
(
	[at_member_id] ASC,
	[information_type] ASC,
	[information_cd] ASC,
	[point_site_type] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[questions]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[questions](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[set_id] [int] NOT NULL,
	[question_no] [int] NOT NULL,
	[question_type] [tinyint] NOT NULL,
	[question_text] [varchar](2048) NOT NULL,
	[choices1] [varchar](512) NULL,
	[choices2] [varchar](512) NULL,
	[choices3] [varchar](512) NULL,
	[choices4] [varchar](512) NULL,
	[answer] [tinyint] NOT NULL,
	[comment] [varchar](2048) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_questions] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[question_sets]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[question_sets](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[set_name] [varchar](256) NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[coins] [int] NOT NULL,
	[time_limit] [int] NOT NULL,
	[nice_comment] [varchar](256) NULL,
	[disp_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[difficulty] [tinyint] NOT NULL,
	[ques_num] [int] NOT NULL,
	[target] [tinyint] NOT NULL,
	[present_item_id] [int] NULL,
	[present_item_cnt] [int] NULL,
 CONSTRAINT [PK_question_sets] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_weekly_present]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_weekly_present](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[received_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_weekly_present] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_user_status]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_user_status](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[exec_date] [date] NOT NULL,
	[answer_started_at] [datetime] NULL,
	[now_set_id] [int] NOT NULL,
	[now_question_id] [int] NOT NULL,
	[now_question_no] [int] NOT NULL,
	[status_cd] [varchar](3) NOT NULL,
	[penalty_count] [int] NOT NULL,
	[set_count] [int] NOT NULL,
	[use_item_id] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[start_level] [int] NOT NULL,
	[current_level] [int] NOT NULL,
	[set_correct_count] [int] NOT NULL,
	[continuous_correct_count] [int] NOT NULL,
	[set_wrong_count] [int] NOT NULL,
	[total_correct_count] [int] NOT NULL,
	[level_flag] [tinyint] NOT NULL,
	[quiz_list] [varchar](1024) NULL,
	[latest_score_id] [int] NOT NULL,
	[use_item_id_2] [int] NOT NULL,
	[use_item_id_3] [int] NOT NULL,
	[use_item_id_4] [int] NOT NULL,
	[use_item_id_5] [int] NOT NULL,
	[set_combo_sum] [int] NULL,
	[pass_count] [int] NULL,
 CONSTRAINT [PK_qualify_user_status] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_user_items]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_user_items](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[item_id] [int] NOT NULL,
	[counts] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_user_items] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_user_expenditure]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_user_expenditure](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[year] [int] NOT NULL,
	[month] [int] NOT NULL,
	[coin_sum] [int] NOT NULL,
	[point_sum] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_user_expenditure] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_score]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_score](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[clear_date] [datetime] NOT NULL,
	[set_id] [int] NOT NULL,
	[score] [decimal](9, 1) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_score] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_qualify_score_001] ON [dbo].[qualify_score] 
(
	[istyle_id] ASC,
	[clear_date] ASC,
	[set_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[qualify_ranking]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_ranking](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[rank] [int] NOT NULL,
	[score] [decimal](9, 1) NOT NULL,
	[top_date] [varchar](5) NOT NULL,
	[batch_date] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_ranking] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_questions_change]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_questions_change](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[set_id] [int] NOT NULL,
	[change_date] [datetime] NOT NULL,
	[fluctuate_cnt] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_questions_change] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_play_past_log]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_play_past_log](
	[id] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[log_time] [datetime] NOT NULL,
	[log_type] [tinyint] NOT NULL,
	[set_id] [int] NULL,
	[question_id] [int] NULL,
	[question_no] [int] NULL,
	[item_id] [int] NULL,
	[item_count_io] [int] NULL,
	[item_count_result] [int] NULL,
	[coin_io] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_play_past_log2] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_play_log]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_play_log](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[log_time] [datetime] NOT NULL,
	[log_type] [tinyint] NOT NULL,
	[set_id] [int] NULL,
	[question_id] [int] NULL,
	[question_no] [int] NULL,
	[item_id] [int] NULL,
	[item_count_io] [int] NULL,
	[item_count_result] [int] NULL,
	[coin_io] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_play_log2] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_qualify_play_log_001] ON [dbo].[qualify_play_log] 
(
	[istyle_id] ASC,
	[log_time] ASC,
	[log_type] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_qualify_play_log_002] ON [dbo].[qualify_play_log] 
(
	[log_type] ASC
)
INCLUDE ( [istyle_id],
[log_time],
[set_id],
[question_no]) WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[qualify_past_score]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_past_score](
	[id] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[clear_date] [datetime] NOT NULL,
	[set_id] [int] NOT NULL,
	[score] [decimal](9, 1) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qqualify_past_score] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_past_ranking]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_past_ranking](
	[id] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[rank] [int] NOT NULL,
	[score] [decimal](9, 1) NOT NULL,
	[top_date] [varchar](5) NOT NULL,
	[batch_date] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_past_ranking] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_message]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_message](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[screen_flg] [int] NOT NULL,
	[dev_flg] [int] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[title] [varchar](512) NOT NULL,
	[message] [varchar](4096) NOT NULL,
	[display_flag] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_message] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_level]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_level](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[level] [int] NOT NULL,
	[correct_count] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_level] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_items]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_items](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[item_name] [varchar](512) NOT NULL,
	[item_type] [int] NOT NULL,
	[effect] [int] NOT NULL,
	[image_filename] [varchar](256) NOT NULL,
	[item_use_date_from] [datetime] NOT NULL,
	[item_use_date_to] [datetime] NOT NULL,
	[item_sale_date_from] [datetime] NOT NULL,
	[item_sale_date_to] [datetime] NOT NULL,
	[comment] [varchar](1024) NOT NULL,
	[coins] [int] NOT NULL,
	[dist_num] [int] NOT NULL,
	[shop_disp_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[points] [int] NOT NULL,
	[sale_target] [tinyint] NOT NULL,
	[note] [varchar](256) NULL,
 CONSTRAINT [PK_qualify_items] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_event_user_flag]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_event_user_flag](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[event_id] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[received_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_event_user_flag] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_event]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_event](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[name] [varchar](512) NOT NULL,
	[message] [varchar](1024) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_event] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_batch_process]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_batch_process](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[process_name] [varchar](64) NOT NULL,
	[exec_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_qualify_batch_process] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[qualify_answer_histories]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[qualify_answer_histories](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[set_id] [int] NOT NULL,
	[complete_flag] [tinyint] NOT NULL,
	[start_at] [datetime] NULL,
	[end_at] [datetime] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_answer_histories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[presents]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[presents](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[present_name] [varchar](256) NOT NULL,
	[brand_name] [varchar](256) NULL,
	[fee_coins] [int] NOT NULL,
	[elect_num] [int] NOT NULL,
	[special_flag] [tinyint] NOT NULL,
	[brand_id] [int] NULL,
	[product_id] [int] NULL,
	[note] [varchar](1024) NOT NULL,
	[upload_id] [int] NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[display_type] [tinyint] NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[sort_no] [int] NOT NULL,
	[memo] [varchar](1024) NULL,
	[elected_at] [datetime] NULL,
	[hit_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[present_limit_flag] [int] NOT NULL,
	[present_limit_num] [int] NOT NULL,
	[present_senchaku_flag] [int] NULL,
	[present_new_response] [int] NOT NULL,
 CONSTRAINT [PK_presetns] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[present_subscribes]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[present_subscribes](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[present_id] [int] NOT NULL,
	[at_member_id] [int] NOT NULL,
	[elect_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[units] [int] NOT NULL,
 CONSTRAINT [PK_present_subscribes] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_present_subscribes_001] ON [dbo].[present_subscribes] 
(
	[at_member_id] ASC,
	[deleted_flag] ASC
)
INCLUDE ( [present_id],
[elect_flag],
[units]) WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_present_subscribes_002] ON [dbo].[present_subscribes] 
(
	[present_id] ASC,
	[deleted_flag] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_present_subscribes_003] ON [dbo].[present_subscribes] 
(
	[present_id] ASC
)
INCLUDE ( [at_member_id],
[elect_flag]) WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE UNIQUE NONCLUSTERED INDEX [UK_present_subscribes_001] ON [dbo].[present_subscribes] 
(
	[present_id] ASC,
	[at_member_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[pre_registration]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[pre_registration](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[email] [varchar](128) NULL,
	[mbl_email] [varchar](128) NULL,
	[unique_key] [varchar](64) NOT NULL,
	[istyle_id] [int] NULL,
	[facebook_access_token] [varchar](256) NULL,
	[password] [varchar](16) NULL,
	[birthday] [datetime] NULL,
	[skin_type_id] [smallint] NULL,
	[prefecture_id] [int] NULL,
	[mailmagazine] [varchar](512) NULL,
	[asatoku_delivered_flag] [smallint] NULL,
	[asatoku_delivery_time] [time](7) NULL,
	[asatoku_mail_type_flag] [smallint] NULL,
	[asatoku_district_id] [varchar](16) NULL,
	[asatoku_area_id] [varchar](16) NULL,
	[asatoku_municipality_id] [varchar](16) NULL,
	[credit_params] [varchar](512) NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[agent_code] [varchar](16) NULL,
 CONSTRAINT [PK_pre_registration] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_whats_new_informations]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_whats_new_informations](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[title] [varchar](512) NOT NULL,
	[point_site_type] [int] NOT NULL,
	[target_page_type] [int] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[top_display_flag] [tinyint] NOT NULL,
	[url_pc] [varchar](2083) NULL,
	[url_sp] [varchar](2083) NULL,
	[url_mobile] [varchar](2083) NULL,
	[display_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NULL,
	[created_by] [int] NULL,
	[created_type] [varchar](16) NULL,
	[updated_at] [datetime] NULL,
	[updated_by] [int] NULL,
	[updated_type] [varchar](16) NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[link_type] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_whats_new_informations] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_use_frames]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_use_frames](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_category_id] [int] NOT NULL,
	[point_site_type] [int] NOT NULL,
	[point_type] [int] NOT NULL,
	[title] [varchar](512) NOT NULL,
	[body] [varchar](2048) NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[upload_id] [int] NULL,
	[url_pc] [varchar](2083) NULL,
	[url_sp] [varchar](2083) NULL,
	[url_mobile] [varchar](2083) NULL,
	[display_order] [int] NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[point_master_id] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[link_type] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_use_frames] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_top_banners]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_top_banners](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[banner_caption] [varchar](512) NOT NULL,
	[point_site_type] [int] NOT NULL,
	[alt_text] [varchar](512) NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[pc_upload_id] [int] NULL,
	[mobile_upload_id] [int] NULL,
	[url_pc] [varchar](2083) NULL,
	[url_sp] [varchar](2083) NULL,
	[url_mobile] [varchar](2083) NULL,
	[display_order] [int] NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[link_type] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_top_banners] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_site_informations]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_site_informations](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[title] [varchar](512) NOT NULL,
	[body] [varchar](4096) NOT NULL,
	[point_site_type] [int] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[frame_type] [tinyint] NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[link_type] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_site_informations] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_prefectures]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_prefectures](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[prefectures_name] [varchar](256) NOT NULL,
	[prefectures_name_id] [int] NOT NULL,
	[area_name_id] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_prefectures] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_pickup_frames]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_pickup_frames](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[pickup_caption] [varchar](512) NOT NULL,
	[point_site_type] [int] NOT NULL,
	[alt_text] [varchar](512) NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[pc_upload_id] [int] NULL,
	[mobile_upload_id] [int] NULL,
	[url_pc] [varchar](2083) NULL,
	[url_sp] [varchar](2083) NULL,
	[url_mobile] [varchar](2083) NULL,
	[display_order] [int] NOT NULL,
	[display_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[link_type] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_pickup_frames] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_otoku_mail_conditions]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_otoku_mail_conditions](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[delivery_date] [date] NOT NULL,
	[status] [int] NOT NULL,
	[file_name] [varchar](128) NULL,
	[adbook] [varchar](128) NULL,
	[impid] [int] NULL,
	[mailid] [int] NULL,
	[delivtime] [datetime] NULL,
	[delivid] [int] NULL,
	[mail_type_flag] [smallint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_masters_bk20170628]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_masters_bk20170628](
	[id] [int] IDENTITY(1001,1) NOT NULL,
	[point_master_code] [varchar](16) NOT NULL,
	[point_category_id] [int] NOT NULL,
	[point_site_type] [int] NOT NULL,
	[title] [varchar](256) NOT NULL,
	[body] [varchar](2048) NOT NULL,
	[point_type] [int] NOT NULL,
	[expiration_month] [int] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[list_display_flag] [tinyint] NOT NULL,
	[upload_id] [int] NULL,
	[url_pc] [varchar](2083) NULL,
	[url_sp] [varchar](2083) NULL,
	[url_mobile] [varchar](2083) NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[weather_spot]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[weather_spot](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[istyle_id] [int] NOT NULL,
	[district_id] [varchar](16) NOT NULL,
	[district_name] [varchar](32) NOT NULL,
	[area_id] [varchar](16) NOT NULL,
	[area_name] [varchar](32) NOT NULL,
	[municipality_id] [varchar](16) NOT NULL,
	[municipality_name] [varchar](32) NOT NULL,
	[spot_id] [varchar](16) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_weather_spot] PRIMARY KEY CLUSTERED 
(
	[istyle_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[weather_report]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[weather_report](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[district_id] [varchar](16) NOT NULL,
	[district_name] [varchar](32) NOT NULL,
	[area_id] [varchar](16) NOT NULL,
	[area_name] [varchar](32) NOT NULL,
	[municipality_id] [varchar](16) NOT NULL,
	[municipality_name] [varchar](32) NOT NULL,
	[temp_name] [varchar](32) NOT NULL,
	[temp_name_week] [varchar](32) NOT NULL,
	[latitude] [float] NOT NULL,
	[longitude] [float] NOT NULL,
	[spot_id] [varchar](16) NOT NULL,
	[announce_day] [datetime] NOT NULL,
	[announce_day_weekly] [datetime] NOT NULL,
	[weather1] [varchar](8) NULL,
	[weather2] [varchar](8) NULL,
	[weather3] [varchar](8) NULL,
	[weather4] [varchar](8) NULL,
	[weather5] [varchar](8) NULL,
	[weather6] [varchar](8) NULL,
	[weather7] [varchar](8) NULL,
	[weather8] [varchar](8) NULL,
	[prob_rain_1_1] [varchar](8) NULL,
	[prob_rain_1_2] [varchar](8) NULL,
	[prob_rain_1_3] [varchar](8) NULL,
	[prob_rain_1_4] [varchar](8) NULL,
	[prob_rain_2_1] [varchar](8) NULL,
	[prob_rain_2_2] [varchar](8) NULL,
	[prob_rain_2_3] [varchar](8) NULL,
	[prob_rain_2_4] [varchar](8) NULL,
	[prob_rain_3] [varchar](8) NULL,
	[prob_rain_4] [varchar](8) NULL,
	[prob_rain_5] [varchar](8) NULL,
	[prob_rain_6] [varchar](8) NULL,
	[prob_rain_7] [varchar](8) NULL,
	[prob_rain_8] [varchar](8) NULL,
	[temp_high_1] [varchar](8) NULL,
	[temp_high_2] [varchar](8) NULL,
	[temp_high_3] [varchar](8) NULL,
	[temp_high_4] [varchar](8) NULL,
	[temp_high_5] [varchar](8) NULL,
	[temp_high_6] [varchar](8) NULL,
	[temp_high_7] [varchar](8) NULL,
	[temp_high_8] [varchar](8) NULL,
	[temp_low_1] [varchar](8) NULL,
	[temp_low_2] [varchar](8) NULL,
	[temp_low_3] [varchar](8) NULL,
	[temp_low_4] [varchar](8) NULL,
	[temp_low_5] [varchar](8) NULL,
	[temp_low_6] [varchar](8) NULL,
	[temp_low_7] [varchar](8) NULL,
	[temp_low_8] [varchar](8) NULL,
	[uv_level1] [varchar](8) NULL,
	[uv_level2] [varchar](8) NULL,
	[uv_level3] [varchar](8) NULL,
	[uv_level4] [varchar](8) NULL,
	[uv_level5] [varchar](8) NULL,
	[uv_level6] [varchar](8) NULL,
	[uv_level7] [varchar](8) NULL,
	[uv_level8] [varchar](8) NULL,
	[moisture_level1] [varchar](8) NULL,
	[moisture_level2] [varchar](8) NULL,
	[moisture_level3] [varchar](8) NULL,
	[moisture_level4] [varchar](8) NULL,
	[moisture_level5] [varchar](8) NULL,
	[moisture_level6] [varchar](8) NULL,
	[moisture_level7] [varchar](8) NULL,
	[moisture_level8] [varchar](8) NULL,
	[hair_style_level1] [varchar](8) NULL,
	[hair_style_level2] [varchar](8) NULL,
	[hair_style_level3] [varchar](8) NULL,
	[hair_style_level4] [varchar](8) NULL,
	[hair_style_level5] [varchar](8) NULL,
	[hair_style_level6] [varchar](8) NULL,
	[hair_style_level7] [varchar](8) NULL,
	[hair_style_level8] [varchar](8) NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_weather_report] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[typing_top_banners]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[typing_top_banners](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[pc_upload_id] [int] NULL,
	[display_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_typing_top_banners] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[tieup_redirect_stop_lists]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tieup_redirect_stop_lists](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[tieup_id] [varchar](40) NOT NULL,
	[brand_id] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_tieup_redirect_stop_lists] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_tieup_redirect_stop_lists_001] ON [dbo].[tieup_redirect_stop_lists] 
(
	[tieup_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[tieup_redirect_masters]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[tieup_redirect_masters](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[tieup_id] [varchar](40) NOT NULL,
	[brand_id] [int] NULL,
	[opened_date] [datetime] NOT NULL,
	[closed_date] [datetime] NOT NULL,
	[tieup_type] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_tieup_redirect_masters] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[test_morning_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[test_morning_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[user_id] [int] NOT NULL,
	[email] [varchar](139) NULL,
	[delivery_time] [time](7) NULL,
	[mail_type_flag] [smallint] NOT NULL,
	[delivered_flag] [smallint] NOT NULL,
	[action_type] [smallint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_test_morning_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[suzukito_target_date]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[suzukito_target_date](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[target_date] [datetime] NOT NULL,
	[execute_date] [datetime] NULL,
 CONSTRAINT [PK_suzukito_target_date] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[suzukito_del_count]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[suzukito_del_count](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[delete_count] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
 CONSTRAINT [PK_suzukito_del_count] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[sugoroku_game_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[sugoroku_game_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[is_member_id] [int] NOT NULL,
	[exec_date] [datetime] NOT NULL,
	[point] [int] NOT NULL,
	[game_score] [int] NULL,
	[point_site_type] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_sugoroku_game_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_sugoroku_game_is_members_001] ON [dbo].[sugoroku_game_is_members] 
(
	[exec_date] ASC,
	[point_site_type] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_sugoroku_game_is_members_002] ON [dbo].[sugoroku_game_is_members] 
(
	[is_member_id] ASC,
	[exec_date] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[sugoroku_af_is_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[sugoroku_af_is_members](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[session_id] [varchar](16) NOT NULL,
	[is_member_id] [int] NOT NULL,
	[approval_at] [datetime] NOT NULL,
	[point] [int] NOT NULL,
	[ad_id] [varchar](30) NULL,
	[sales_total] [int] NULL,
	[commision] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_sugoroku_af_is_members] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_sugoroku_af_is_members_001] ON [dbo].[sugoroku_af_is_members] 
(
	[approval_at] ASC,
	[ad_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_sugoroku_af_is_members_002] ON [dbo].[sugoroku_af_is_members] 
(
	[session_id] ASC,
	[is_member_id] ASC,
	[point] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[stamp_presents]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[stamp_presents](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[disp_date] [date] NOT NULL,
	[stamp] [int] NOT NULL,
	[present_name] [varchar](256) NOT NULL,
	[elect_num] [int] NOT NULL,
	[note] [varchar](1024) NOT NULL,
	[catch_copy] [varchar](256) NOT NULL,
	[brand_id] [int] NULL,
	[product_id1] [int] NULL,
	[product_id2] [int] NULL,
	[product_id3] [int] NULL,
	[product_id4] [int] NULL,
	[product_id5] [int] NULL,
	[point_site_type] [int] NOT NULL,
	[upload_id] [int] NULL,
	[memo] [varchar](1024) NULL,
	[display_flag] [tinyint] NOT NULL,
	[elected_at] [datetime] NULL,
	[hit_flag] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_stamp_presents] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[stamp_present_subscribes]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[stamp_present_subscribes](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[stamp_present_id] [int] NOT NULL,
	[at_member_id] [int] NOT NULL,
	[lucky_code] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_stamp_present_subscribe] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY],
 CONSTRAINT [UQ_stamp_present_sbscribes] UNIQUE NONCLUSTERED 
(
	[stamp_present_id] ASC,
	[at_member_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[stamp_cards_at_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[stamp_cards_at_members](
	[point_master_id] [int] NOT NULL,
	[at_member_id] [int] NOT NULL,
	[earn_date] [date] NOT NULL,
	[point_site_type] [int] NOT NULL,
	[earn_coin] [int] NOT NULL,
	[point_master_detail_id] [int] NULL,
	[apply_member_status] [int] NULL,
	[apply_campaign_member_status] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_stamp_cards_at_members] PRIMARY KEY CLUSTERED 
(
	[point_master_id] ASC,
	[at_member_id] ASC,
	[earn_date] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_stamp_cards_at_members_001] ON [dbo].[stamp_cards_at_members] 
(
	[earn_date] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[slots_at_members]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slots_at_members](
	[point_master_id] [int] NOT NULL,
	[at_member_id] [int] NOT NULL,
	[exec_date] [date] NOT NULL,
	[point_site_type] [int] NOT NULL,
	[earn_coin] [int] NOT NULL,
	[point_master_detail_id] [int] NULL,
	[apply_member_status] [int] NULL,
	[apply_campaign_member_status] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[coin_receipt_flag] [tinyint] NULL,
	[prize_creative_id] [int] NULL,
 CONSTRAINT [PK_slots_at_members] PRIMARY KEY CLUSTERED 
(
	[point_master_id] ASC,
	[at_member_id] ASC,
	[exec_date] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE NONCLUSTERED INDEX [IDX_slots_at_members_001] ON [dbo].[slots_at_members] 
(
	[at_member_id] ASC
)
INCLUDE ( [point_master_id],
[exec_date],
[earn_coin],
[point_master_detail_id],
[coin_receipt_flag],
[prize_creative_id]) WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_slots_at_members_002] ON [dbo].[slots_at_members] 
(
	[deleted_flag] ASC,
	[point_master_detail_id] ASC
)
INCLUDE ( [point_master_id],
[exec_date],
[earn_coin]) WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_slots_at_members_003] ON [dbo].[slots_at_members] 
(
	[at_member_id] ASC,
	[exec_date] ASC,
	[point_master_id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
CREATE NONCLUSTERED INDEX [IDX_slots_at_members_004] ON [dbo].[slots_at_members] 
(
	[exec_date] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[slot_session_histories]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slot_session_histories](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[device_flag] [int] NOT NULL,
	[slot_project_id] [int] NOT NULL,
	[slot_segment_id] [int] NOT NULL,
	[istyle_id] [int] NOT NULL,
	[history_at] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_slot_session_histories] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[slot_segments]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slot_segments](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[slot_project_id] [int] NOT NULL,
	[name] [varchar](255) NOT NULL,
	[attribute] [int] NOT NULL,
	[age_from] [int] NULL,
	[age_to] [int] NULL,
	[hair_type_id] [int] NULL,
	[skin_type_id] [int] NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_slot_segments] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[slot_segment_summary]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slot_segment_summary](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[record_flag] [int] NOT NULL,
	[slot_segment_id] [int] NOT NULL,
	[device_flag] [int] NOT NULL,
	[session_counts] [int] NOT NULL,
	[unique_user_counts] [int] NOT NULL,
	[summary_at] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[aggregated_at] [date] NOT NULL,
 CONSTRAINT [PK_slot_segment_summary] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[slot_segment_materials]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slot_segment_materials](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[slot_segment_id] [int] NOT NULL,
	[device_flag] [int] NOT NULL,
	[bg_image_id] [int] NOT NULL,
	[drum_normal_image_id] [int] NOT NULL,
	[drum_slow_image_id] [int] NOT NULL,
	[logo_image_id] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_slot_segment_materials] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[slot_projects]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slot_projects](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[name] [varchar](255) NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[prize_sync_flag] [tinyint] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[get_button_flag] [tinyint] NOT NULL,
	[origin_lizhi_flag] [tinyint] NULL,
 CONSTRAINT [PK_slot_projects] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_gadget_masters]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_gadget_masters](
	[id] [int] IDENTITY(1,1) NOT FOR REPLICATION NOT NULL,
	[point_master_id] [int] NOT NULL,
	[earn_frame_id] [int] NOT NULL,
	[ad_url_pc] [varchar](1024) NOT NULL,
	[ad_url_spn] [varchar](1024) NOT NULL,
	[disp_no] [int] NOT NULL,
	[disp_title] [varchar](64) NOT NULL,
	[group_id] [int] NOT NULL,
	[comment] [varchar](1024) NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[disp_flag] [tinyint] NOT NULL,
	[display_date_from] [datetime] NULL,
	[display_date_to] [datetime] NULL,
 CONSTRAINT [PK_point_gadget_masters] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_exchange_rates]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_exchange_rates](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[rate] [int] NOT NULL,
	[limit_exchange] [int] NOT NULL,
	[started_at] [datetime] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_exchange_rates] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[slot_details]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slot_details](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[slot_id] [int] NOT NULL,
	[point_master_detail_id] [int] NOT NULL,
	[winner_count] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_slot_details] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[slots]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[slots](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_master_id] [int] NOT NULL,
	[start_year] [int] NOT NULL,
	[start_month] [int] NOT NULL,
	[normal_probability] [int] NOT NULL,
	[low_probability] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[normal_probability_numerator] [int] NOT NULL,
	[low_probability_numerator] [int] NOT NULL,
 CONSTRAINT [PK_slots] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[point_masters]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_masters](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_master_code] [varchar](16) NOT NULL,
	[point_category_id] [int] NOT NULL,
	[point_site_type] [int] NOT NULL,
	[title] [varchar](256) NOT NULL,
	[body] [varchar](2048) NOT NULL,
	[point_type] [int] NOT NULL,
	[expiration_month] [int] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[list_display_flag] [tinyint] NOT NULL,
	[upload_id] [int] NULL,
	[url_pc] [varchar](2083) NULL,
	[url_sp] [varchar](2083) NULL,
	[url_mobile] [varchar](2083) NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_masters] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE UNIQUE NONCLUSTERED INDEX [UQ_point_masters] ON [dbo].[point_masters] 
(
	[point_master_code] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[point_master_details]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_master_details](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_master_id] [int] NOT NULL,
	[point_master_detail_code] [varchar](16) NOT NULL,
	[title] [varchar](128) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_master_details] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE UNIQUE NONCLUSTERED INDEX [UQ_point_master_details] ON [dbo].[point_master_details] 
(
	[point_master_id] ASC,
	[point_master_detail_code] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[point_master_detail_points]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_master_detail_points](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_master_detail_id] [int] NOT NULL,
	[member_status] [int] NOT NULL,
	[started_at] [datetime] NOT NULL,
	[point] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_master_detail_points] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE UNIQUE NONCLUSTERED INDEX [UQ_point_master_detail_points] ON [dbo].[point_master_detail_points] 
(
	[point_master_detail_id] ASC,
	[member_status] ASC,
	[started_at] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[point_campaign_masters]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_campaign_masters](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_master_id] [int] NOT NULL,
	[point_site_type] [int] NOT NULL,
	[display_date_from] [datetime] NOT NULL,
	[display_date_to] [datetime] NOT NULL,
	[title] [varchar](256) NOT NULL,
	[expiration_month] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_campaign_masters] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE UNIQUE NONCLUSTERED INDEX [UQ_point_campaign_masters] ON [dbo].[point_campaign_masters] 
(
	[point_master_id] ASC,
	[point_site_type] ASC,
	[display_date_from] ASC,
	[display_date_to] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[point_campaign_master_details]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[point_campaign_master_details](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[campaign_master_id] [int] NOT NULL,
	[member_status] [int] NOT NULL,
	[point_specified_type] [int] NOT NULL,
	[value] [numeric](12, 2) NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_point_campaign_master_details] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
CREATE UNIQUE NONCLUSTERED INDEX [UQ_point_campaign_master_details] ON [dbo].[point_campaign_master_details] 
(
	[campaign_master_id] ASC,
	[member_status] ASC
)
WHERE ([deleted_flag]=(0))
WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[omikuji]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_master_id] [int] NOT NULL,
	[start_year] [int] NOT NULL,
	[start_month] [int] NOT NULL,
	[normal_probability] [int] NOT NULL,
	[low_probability] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
	[normal_probability_numerator] [int] NOT NULL,
	[low_probability_numerator] [int] NOT NULL,
 CONSTRAINT [PK_omikuji] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[login_stamp_rally_details]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[login_stamp_rally_details](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[login_stamp_rally_id] [int] NOT NULL,
	[point_master_detail_id] [int] NOT NULL,
	[stamp_count] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_login_stamp_rally_details] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[login_stamp_rallies]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[login_stamp_rallies](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[point_master_id] [int] NOT NULL,
	[start_year] [int] NOT NULL,
	[start_month] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_login_stamp_rallies] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Table [dbo].[omikuji_details]    Script Date: 06/10/2025 13:59:41 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[omikuji_details](
	[id] [int] IDENTITY(1001,1) NOT FOR REPLICATION NOT NULL,
	[omikuji_id] [int] NOT NULL,
	[point_master_detail_id] [int] NOT NULL,
	[winner_count] [int] NOT NULL,
	[created_at] [datetime] NOT NULL,
	[created_by] [int] NOT NULL,
	[created_type] [varchar](16) NOT NULL,
	[updated_at] [datetime] NOT NULL,
	[updated_by] [int] NOT NULL,
	[updated_type] [varchar](16) NOT NULL,
	[deleted_at] [datetime] NULL,
	[deleted_by] [int] NULL,
	[deleted_type] [varchar](16) NULL,
	[deleted_flag] [tinyint] NOT NULL,
 CONSTRAINT [PK_omikuji_details] PRIMARY KEY CLUSTERED 
(
	[id] ASC
)WITH (PAD_INDEX  = OFF, STATISTICS_NORECOMPUTE  = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS  = ON, ALLOW_PAGE_LOCKS  = ON) ON [PRIMARY]
) ON [PRIMARY]
GO
SET ANSI_PADDING ON
GO
/****** Object:  Default [DF__ad_campai__creat__330B79E8]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_campaign_banners] ADD  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF__ad_campai__updat__33FF9E21]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_campaign_banners] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__ad_campai__delet__34F3C25A]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_campaign_banners] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_ad_commodities_display_type]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  CONSTRAINT [DF_ad_commodities_display_type]  DEFAULT ((0)) FOR [display_type]
GO
/****** Object:  Default [DF_ad_commodities_member_status]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  CONSTRAINT [DF_ad_commodities_member_status]  DEFAULT ((0)) FOR [member_status]
GO
/****** Object:  Default [DF_ad_commodities_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  CONSTRAINT [DF_ad_commodities_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_ad_commodities_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  CONSTRAINT [DF_ad_commodities_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_ad_commodities_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  CONSTRAINT [DF_ad_commodities_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__ad_commod__sort___4460231C]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  DEFAULT ((0)) FOR [sort_no]
GO
/****** Object:  Default [DF__ad_commod__icon___46486B8E]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  DEFAULT ((0)) FOR [icon_flag]
GO
/****** Object:  Default [DF__ad_commod__categ__4830B400]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  DEFAULT ((0)) FOR [category_type]
GO
/****** Object:  Default [DF__ad_commod__premi__4A18FC72]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  DEFAULT ((0)) FOR [premium_flag]
GO
/****** Object:  Default [DF__ad_commod__image__51BA1E3A]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  DEFAULT ((0)) FOR [image_upload_id]
GO
/****** Object:  Default [DF__ad_commod__dummy__558AAF1E]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  DEFAULT ((0)) FOR [dummy_point]
GO
/****** Object:  Default [DF__ad_commod__displ__5772F790]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  DEFAULT ((0)) FOR [display_flag]
GO
/****** Object:  Default [DF__ad_commod__displ__6E96540A]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_commodities] ADD  DEFAULT ((0)) FOR [display_app_flag]
GO
/****** Object:  Default [DF_ad_companies_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_companies] ADD  CONSTRAINT [DF_ad_companies_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_ad_companies_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_companies] ADD  CONSTRAINT [DF_ad_companies_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_ad_companies_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_companies] ADD  CONSTRAINT [DF_ad_companies_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__ad_gifts__displa__5B438874]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_gifts] ADD  DEFAULT ((0)) FOR [display_flag]
GO
/****** Object:  Default [DF__ad_gifts__displa__5C37ACAD]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_gifts] ADD  DEFAULT ((0)) FOR [display_type]
GO
/****** Object:  Default [DF__ad_gifts__catego__5D2BD0E6]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_gifts] ADD  DEFAULT ((0)) FOR [category_type]
GO
/****** Object:  Default [DF__ad_gifts__create__5E1FF51F]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_gifts] ADD  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF__ad_gifts__update__5F141958]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_gifts] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__ad_gifts__delete__60083D91]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[ad_gifts] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_af_click_is_members_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[af_click_is_members] ADD  CONSTRAINT [DF_af_click_is_members_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_af_click_is_members_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[af_click_is_members] ADD  CONSTRAINT [DF_af_click_is_members_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_af_click_is_members_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[af_click_is_members] ADD  CONSTRAINT [DF_af_click_is_members_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_af_data_is_members_point]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[af_data_is_members] ADD  CONSTRAINT [DF_af_data_is_members_point]  DEFAULT ((0)) FOR [point]
GO
/****** Object:  Default [DF_af_data_is_members_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[af_data_is_members] ADD  CONSTRAINT [DF_af_data_is_members_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_af_data_is_members_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[af_data_is_members] ADD  CONSTRAINT [DF_af_data_is_members_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_af_data_is_members_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[af_data_is_members] ADD  CONSTRAINT [DF_af_data_is_members_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_aggregate_result_ana_beauty_coin_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_ana_beauty_coin] ADD  CONSTRAINT [DF_aggregate_result_ana_beauty_coin_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_aggregate_result_ana_beauty_coin_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_ana_beauty_coin] ADD  CONSTRAINT [DF_aggregate_result_ana_beauty_coin_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__aggregate__delet__02C769E9]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_ana_beauty_coin] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__aggregate__store__67E9567B]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_ana_beauty_coin] ADD  DEFAULT ('0') FOR [store_amount_all]
GO
/****** Object:  Default [DF_aggregate_result_ana_shopping_point_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_ana_shopping_point] ADD  CONSTRAINT [DF_aggregate_result_ana_shopping_point_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_aggregate_result_ana_shopping_point_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_ana_shopping_point] ADD  CONSTRAINT [DF_aggregate_result_ana_shopping_point_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__aggregate__delet__078C1F06]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_ana_shopping_point] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__aggregate__store__69D19EED]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_ana_shopping_point] ADD  DEFAULT ('0') FOR [store_amount_all]
GO
/****** Object:  Default [DF__aggregate__total__0A688BB1]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_beauty_coin] ADD  DEFAULT ((0)) FOR [total_point_flag]
GO
/****** Object:  Default [DF_aggregate_result_beauty_coin_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_beauty_coin] ADD  CONSTRAINT [DF_aggregate_result_beauty_coin_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_aggregate_result_beauty_coin_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_beauty_coin] ADD  CONSTRAINT [DF_aggregate_result_beauty_coin_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__aggregate__delet__0D44F85C]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_beauty_coin] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__aggregate__app_g__60B24907]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_beauty_coin] ADD  DEFAULT ((0)) FOR [app_grant_point]
GO
/****** Object:  Default [DF__aggregate__app_g__629A9179]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_beauty_coin] ADD  DEFAULT ((0)) FOR [app_grant_uu]
GO
/****** Object:  Default [DF__aggregate__app_u__6482D9EB]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_beauty_coin] ADD  DEFAULT ((0)) FOR [app_use_point]
GO
/****** Object:  Default [DF__aggregate__app_u__666B225D]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_beauty_coin] ADD  DEFAULT ((0)) FOR [app_use_uu]
GO
/****** Object:  Default [DF_aggregate_result_program_shopping_total_point_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_program_shopping_point] ADD  CONSTRAINT [DF_aggregate_result_program_shopping_total_point_flag]  DEFAULT ((0)) FOR [total_point_flag]
GO
/****** Object:  Default [DF_aggregate_result_program_shopping_point_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_program_shopping_point] ADD  CONSTRAINT [DF_aggregate_result_program_shopping_point_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_aggregate_result_program_shopping_point_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_program_shopping_point] ADD  CONSTRAINT [DF_aggregate_result_program_shopping_point_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_aggregate_result_program_shopping_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_program_shopping_point] ADD  CONSTRAINT [DF_aggregate_result_program_shopping_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_aggregate_result_range_balance_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_range_balance] ADD  CONSTRAINT [DF_aggregate_result_range_balance_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_aggregate_result_range_balance_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_range_balance] ADD  CONSTRAINT [DF_aggregate_result_range_balance_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_aggregate_result_range_balance_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_range_balance] ADD  CONSTRAINT [DF_aggregate_result_range_balance_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_aggregate_result_revocation_balance_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_revocation_balance] ADD  CONSTRAINT [DF_aggregate_result_revocation_balance_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_aggregate_result_revocation_balance_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_revocation_balance] ADD  CONSTRAINT [DF_aggregate_result_revocation_balance_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__aggregate__delet__3EDC53F0]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_revocation_balance] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_aggregate_result_revocation_balance_created_at_old]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_revocation_balance_old] ADD  CONSTRAINT [DF_aggregate_result_revocation_balance_created_at_old]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_aggregate_result_revocation_balance_updated_at_old]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_revocation_balance_old] ADD  CONSTRAINT [DF_aggregate_result_revocation_balance_updated_at_old]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__aggregate__delet__2BC97F7C_old]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_revocation_balance_old] ADD  CONSTRAINT [DF__aggregate__delet__2BC97F7C_old]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__aggregate__total__14E61A24]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_shopping_point] ADD  DEFAULT ((0)) FOR [total_point_flag]
GO
/****** Object:  Default [DF_aggregate_result_shopping_point_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_shopping_point] ADD  CONSTRAINT [DF_aggregate_result_shopping_point_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_aggregate_result_shopping_point_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_shopping_point] ADD  CONSTRAINT [DF_aggregate_result_shopping_point_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__aggregate__delet__17C286CF]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[aggregate_result_shopping_point] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__article_i__delet__2EC5E7B8]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[article_is_members] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__article_s__delet__2BE97B0D]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[article_sections] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__articles__delete__290D0E62]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[articles] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_batch_regist_reserve_members_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[batch_regist_reserve_members] ADD  CONSTRAINT [DF_batch_regist_reserve_members_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_batch_regist_reserve_members_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[batch_regist_reserve_members] ADD  CONSTRAINT [DF_batch_regist_reserve_members_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_batch_regist_reserve_members_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[batch_regist_reserve_members] ADD  CONSTRAINT [DF_batch_regist_reserve_members_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_batch_regist_reserves_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[batch_regist_reserves] ADD  CONSTRAINT [DF_batch_regist_reserves_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_batch_regist_reserves_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[batch_regist_reserves] ADD  CONSTRAINT [DF_batch_regist_reserves_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_batch_regist_reserves_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[batch_regist_reserves] ADD  CONSTRAINT [DF_batch_regist_reserves_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__campaign___creat__15B0212B]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[campaign_redirect_histories] ADD  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF__campaign___updat__16A44564]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[campaign_redirect_histories] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__campaign___delet__1798699D]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[campaign_redirect_histories] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__campaign___disab__1A74D648]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[campaign_redirect_masters] ADD  DEFAULT ((0)) FOR [disable_flag]
GO
/****** Object:  Default [DF__campaign___creat__1B68FA81]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[campaign_redirect_masters] ADD  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF__campaign___updat__1C5D1EBA]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[campaign_redirect_masters] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__campaign___delet__1D5142F3]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[campaign_redirect_masters] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__common_he__creat__6FF48C97]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[common_headers] ADD  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF__common_he__updat__70E8B0D0]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[common_headers] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__common_he__delet__71DCD509]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[common_headers] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__contents___creat__76A18A26]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[contents_frames] ADD  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF__contents___updat__7795AE5F]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[contents_frames] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__contents___delet__7889D298]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[contents_frames] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__contents___top_d__2DF1BF10]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[contents_frames] ADD  DEFAULT ('1') FOR [top_display_flag]
GO
/****** Object:  Default [DF__contents___coin___36870511]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[contents_frames] ADD  DEFAULT ('0') FOR [coin_get_flag]
GO
/****** Object:  Default [DF__contents___image__4159993F]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[contents_frames] ADD  DEFAULT ((1)) FOR [image_display_flag]
GO
/****** Object:  Default [DF__coupon__coupon_i__08211BE3]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon] ADD  DEFAULT ('') FOR [coupon_info]
GO
/****** Object:  Default [DF__coupon__created___0915401C]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon] ADD  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF__coupon__updated___0A096455]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__coupon__deleted___0AFD888E]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__coupon_ar__delet__0DD9F539]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon_area_code_big] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__coupon_ar__delet__10B661E4]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon_area_code_middle] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__coupon_ar__delet__1392CE8F]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon_area_code_small] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__coupon_ca__delet__166F3B3A]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon_campaign_master] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__coupon_ca__creat__194BA7E5]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon_campaign_page] ADD  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF__coupon_ca__updat__1A3FCC1E]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon_campaign_page] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__coupon_ca__delet__1B33F057]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon_campaign_page] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__coupon_me__delet__1E105D02]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon_member_rel] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__coupon_st__delet__20ECC9AD]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[coupon_store] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_cpn_click_is_members_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[cpn_click_is_members] ADD  CONSTRAINT [DF_cpn_click_is_members_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_cpn_click_is_members_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[cpn_click_is_members] ADD  CONSTRAINT [DF_cpn_click_is_members_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_cpn_click_is_members_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[cpn_click_is_members] ADD  CONSTRAINT [DF_cpn_click_is_members_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_diagnose_is_members_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[diagnose_is_members] ADD  CONSTRAINT [DF_diagnose_is_members_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_diagnose_is_members_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[diagnose_is_members] ADD  CONSTRAINT [DF_diagnose_is_members_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_diagnose_at_members_delet_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[diagnose_is_members] ADD  CONSTRAINT [DF_diagnose_at_members_delet_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__enquete_i__delet__2630A1B7]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[enquete_is_members] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__enquete_q__delet__2077C861]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[enquete_questions] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__enquetes__delete__2354350C]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[enquetes] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__expire_ma__statu__2334397B]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[expire_mail_conditions] ADD  DEFAULT ((0)) FOR [status]
GO
/****** Object:  Default [DF__expire_ma__creat__24285DB4]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[expire_mail_conditions] ADD  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF__expire_ma__updat__251C81ED]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[expire_mail_conditions] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__expire_ma__delet__2610A626]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[expire_mail_conditions] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__expire_ma__devic__2704CA5F]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[expire_mail_conditions] ADD  DEFAULT ((1)) FOR [device_flag]
GO
/****** Object:  Default [DF__expire_ma__creat__1C873BEC]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[expire_mail_free_edits] ADD  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF__expire_ma__updat__1D7B6025]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[expire_mail_free_edits] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__expire_ma__delet__1E6F845E]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[expire_mail_free_edits] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_fb_click_is_members_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[fb_click_is_members] ADD  CONSTRAINT [DF_fb_click_is_members_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_fb_click_is_members_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[fb_click_is_members] ADD  CONSTRAINT [DF_fb_click_is_members_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_fb_click_is_members_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[fb_click_is_members] ADD  CONSTRAINT [DF_fb_click_is_members_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_fortune_at_members_earn_coin]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[fortune_is_members] ADD  CONSTRAINT [DF_fortune_at_members_earn_coin]  DEFAULT ((0)) FOR [earn_coin]
GO
/****** Object:  Default [DF_fortune_is_members_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[fortune_is_members] ADD  CONSTRAINT [DF_fortune_is_members_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_fortune_is_members_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[fortune_is_members] ADD  CONSTRAINT [DF_fortune_is_members_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_fortune_at_members_delet_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[fortune_is_members] ADD  CONSTRAINT [DF_fortune_at_members_delet_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF__game_grou__creat__007FFA1B]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[game_group_masters] ADD  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF__game_grou__updat__01741E54]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[game_group_masters] ADD  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF__game_grou__delet__0268428D]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[game_group_masters] ADD  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_gamecomp_at_members_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[gamecomp_at_members] ADD  CONSTRAINT [DF_gamecomp_at_members_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_gamecomp_at_members_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[gamecomp_at_members] ADD  CONSTRAINT [DF_gamecomp_at_members_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_gamecomp_at_members_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[gamecomp_at_members] ADD  CONSTRAINT [DF_gamecomp_at_members_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_game_at_members_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[gamepark_at_members] ADD  CONSTRAINT [DF_game_at_members_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_game_at_members_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[gamepark_at_members] ADD  CONSTRAINT [DF_game_at_members_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_game_at_members_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[gamepark_at_members] ADD  CONSTRAINT [DF_game_at_members_deleted_flag]  DEFAULT ((0)) FOR [deleted_flag]
GO
/****** Object:  Default [DF_game_checkin_created_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[gamepark_checkins] ADD  CONSTRAINT [DF_game_checkin_created_at]  DEFAULT (getdate()) FOR [created_at]
GO
/****** Object:  Default [DF_game_checkin_updated_at]    Script Date: 06/10/2025 13:59:41 ******/
ALTER TABLE [dbo].[gamepark_checkins] ADD  CONSTRAINT [DF_game_checkin_updated_at]  DEFAULT (getdate()) FOR [updated_at]
GO
/****** Object:  Default [DF_game_checkin_deleted_flag]    Script Date: 06/10/2025 13:59:41 ******/