EXEC sp_addlinkedserver
@server = N'stg_cosme_is_member',
@srvproduct=N'SQL Server',
@provider=N'MSOLEDBSQL', -- もしくは 'SQLNCLI' (AWS非推奨)
@datasrc=N'stg_cosme', -- 接続先の更新系サーバーインスタンスのエンドポイント
@catalog=N'is_member' -- 接続先のデータベース
