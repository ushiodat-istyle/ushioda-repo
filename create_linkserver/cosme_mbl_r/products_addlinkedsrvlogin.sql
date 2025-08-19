EXEC sp_addlinkedsrvlogin
@rmtsrvname=N'stg_cosme_products', -- sp_addlinkserver の @serverで指定した名称
@useself=N'False',
@locallogin=NULL,
@rmtuser=N'products_linkserver_writer',
@rmtpassword='aqa)Aac6HSQZ'
