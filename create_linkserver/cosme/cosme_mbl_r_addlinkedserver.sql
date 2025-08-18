EXEC sp_addlinkedserver
@server = N'stg_cosme_mbl_r_cosme_mbl_r',
@srvproduct=N'SQL Server',
@provider=N'MSOLEDBSQL', -- もしくは 'SQLNCLI' (AWS非推奨)
@datasrc=N'stg_cosme_mbl_r', -- 接続先の更新系サーバーインスタンスのエンドポイント
@catalog=N'cosme_mbl_r' -- 接続先のデータベース
