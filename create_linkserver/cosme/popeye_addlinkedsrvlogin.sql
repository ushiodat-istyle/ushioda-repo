EXEC sp_addlinkedsrvlogin
@rmtsrvname=N'stg_cosme_mbl_r_popeye', -- sp_addlinkserver の @serverで指定した名称
@useself=N'False',
@locallogin=NULL,
@rmtuser=N'popeye_linkserver_writer',
@rmtpassword='%QnF5t949iEW'
