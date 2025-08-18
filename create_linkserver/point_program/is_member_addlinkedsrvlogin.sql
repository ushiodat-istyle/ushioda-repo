EXEC sp_addlinkedsrvlogin
@rmtsrvname=N'stg_cosme_is_member', -- sp_addlinkserver の @serverで指定した名称
@useself=N'False',
@locallogin=NULL,
@rmtuser=N'is_member_linkserver_writer',
@rmtpassword='TzHhAgTg6cVe'
