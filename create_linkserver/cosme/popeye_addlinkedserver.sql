EXEC sp_addlinkedserver
@server = N'stg_cosme_mbl_r_popeye',
@srvproduct=N'SQL Server',
@provider=N'MSOLEDBSQL', -- もしくは 'SQLNCLI' (AWS非推奨)
@datasrc=N'stg_cosme_mbl_r', -- 接続先の更新系サーバーインスタンスのエンドポイント
@catalog=N'popeye' -- 接続先のデータベース
