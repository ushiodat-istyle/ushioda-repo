create function [dbo].[function_sample]()
returns table
as
return
(
SELECT TOP 1000 [id]
,[parent_id]
,[name]
,[alias]
,[display_order]
,[display_type]
,[misc_flag]
,[product_ranking_flag]
,[item_category_ranking_flag]
,[created_at]
,[created_by]
,[created_type]
,[updated_at]
,[updated_by]
,[updated_type]
,[deleted_at]
,[deleted_by]
,[deleted_type]
,[deleted_flag]
,[feeling_alias]
,[feeling_pattern_type]
FROM [cosme].[dbo].[item_categories]
)