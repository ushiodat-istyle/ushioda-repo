EXEC sp_addlinkedsrvlogin
@rmtsrvname=N'stg_cosmecomdb_cosme_brand_pv', -- sp_addlinkserver の @serverで指定した名称
@useself=N'False',
@locallogin=NULL,
@rmtuser=N'cosme_brand_pv_linkserver_writer',
@rmtpassword='29P|Ud)Ne99V'
