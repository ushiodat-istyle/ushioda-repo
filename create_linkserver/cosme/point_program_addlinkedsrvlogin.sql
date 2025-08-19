EXEC sp_addlinkedsrvlogin
@rmtsrvname=N'stg_point_program_point_program', -- sp_addlinkserver の @serverで指定した名称
@useself=N'False',
@locallogin=NULL,
@rmtuser=N'point_program_linkserver_writer',
@rmtpassword='u7p2ChRp!/vv'
