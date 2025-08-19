EXEC sp_addlinkedsrvlogin
@rmtsrvname=N'stg_cosme_cosme_blog', -- sp_addlinkserver の @serverで指定した名称
@useself=N'False',
@locallogin=NULL,
@rmtuser=N'cosme_blog_linkserver_writer',
@rmtpassword='~5RiPAncYJpa'
