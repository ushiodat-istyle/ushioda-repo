EXEC sp_addlinkedsrvlogin
@rmtsrvname=N'stg_cosme_cosme', -- sp_addlinkserver の @serverで指定した名称
@useself=N'False',
@locallogin=NULL,
@rmtuser=N'cosme_linkserver_writer',
@rmtpassword='adESf*W6znGh'
