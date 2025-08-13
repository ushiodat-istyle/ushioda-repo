create function [dbo].[fnc_sample_extract]()
returns table
as
return
(
select * from openquery( productmydb01replica, 'select * from products.item_categories' )
)