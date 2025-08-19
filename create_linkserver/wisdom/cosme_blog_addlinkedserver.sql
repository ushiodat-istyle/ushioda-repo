EXEC sp_addlinkedserver
@server = N'stg_cosme_cosme_blog',
@srvproduct=N'SQL Server',
@provider=N'MSOLEDBSQL', -- もしくは 'SQLNCLI' (AWS非推奨)
@datasrc=N'stg_cosme', -- 接続先の更新系サーバーインスタンスのエンドポイント
@catalog=N'cosme_blog' -- 接続先のデータベース
