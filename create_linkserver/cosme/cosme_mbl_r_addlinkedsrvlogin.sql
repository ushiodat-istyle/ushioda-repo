EXEC sp_addlinkedsrvlogin
@rmtsrvname=N'stg_cosme_mbl_r_cosme_mbl_r', -- sp_addlinkserver の @serverで指定した名称
@useself=N'False',
@locallogin=NULL,
@rmtuser=N'cosme_mbl_r_linkserver_writer',
@rmtpassword='/8vjNUkT%bHM'
