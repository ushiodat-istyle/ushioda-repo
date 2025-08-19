EXEC sp_addlinkedsrvlogin
@rmtsrvname=N'stg_cosmecomdb_cosmecomdb', -- sp_addlinkserver の @serverで指定した名称
@useself=N'False',
@locallogin=NULL,
@rmtuser=N'cosmecomdb_linkserver_writer',
@rmtpassword='8/p7RUi6SZYj'
