EXEC sp_addlinkedsrvlogin
@rmtsrvname=N'stg_cosme_mbl_r_cosme_embulk', -- sp_addlinkserver の @serverで指定した名称
@useself=N'False',
@locallogin=NULL,
@rmtuser=N'cosme_embulk_linkserver_writer',
@rmtpassword='ez2DW/UNtDkw'
