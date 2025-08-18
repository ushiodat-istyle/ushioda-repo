EXEC sp_addlinkedsrvlogin
@rmtsrvname=N'stg_cosme_affiliate', -- sp_addlinkserver の @serverで指定した名称
@useself=N'False',
@locallogin=NULL,
@rmtuser=N'affiliate_linkserver_writer',
@rmtpassword='Nwa4TyN5jPN3'
