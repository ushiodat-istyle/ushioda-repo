EXEC sp_addlinkedserver
@server = N'stg_cosmecomdb_cosmecomdb',
@srvproduct=N'SQL Server',
@provider=N'MSOLEDBSQL', -- もしくは 'SQLNCLI' (AWS非推奨)
@datasrc=N'stg_cosmecomdb', -- 接続先の更新系サーバーインスタンスのエンドポイント
@catalog=N'cosmecomdb' -- 接続先のデータベース
