CREATE function [dbo].[fnc_product_skus]()
returns table
as
return
(
select * from openquery( productmydb01replica, 'select p.product_id
, s.sku_id
, sc.color_id
, cl.name # 色番
, si.upload_id
, ssi.sales_date
# , p.deleted_flag p_deleted_flag # 商品の削除フラグ
# , s.deleted_flag s_deleted_flag # SKUの削除フラグ
# , c.deleted_flag c_deleted_flag # 色マスタの削除フラグ
# , cl.deleted_flag cl_deleted_flag # 色マスタ（多言語）の削除フラグ
# , psi.sales_end_flag # 商品の廃版フラグ
# , ssi.sales_end_flag # SKUの廃版フラグ
from products.products p
left join products.product_skus ps on p.product_id = ps.product_id
left join products.product_sales_informations psi on psi.product_id = p.product_id
left join products.skus s on s.sku_id = ps.sku_id
left join products.sku_sales_informations ssi on ssi.sku_id = s.sku_id
inner join products.sku_colors sc on sc.sku_id = s.sku_id
left join products.colors c on c.color_id = sc.color_id
left join products.color_languages cl on cl.color_id = c.color_id
left join products.sku_images si on s.sku_id = si.sku_id
where p.deleted_flag = 0
and s.deleted_flag = 0
and c.deleted_flag = 0
and cl.deleted_flag = 0
and psi.sales_end_flag = 0
and ssi.sales_end_flag = 0
and si.deleted_flag = 0
and si.image_type <> 0
' )
)