EXEC sp_addlinkedserver
@server = N'stg_cosme_mbl_r_cosme_embulk',
@srvproduct=N'SQL Server',
@provider=N'MSOLEDBSQL', -- もしくは 'SQLNCLI' (AWS非推奨)
@datasrc=N'stg_cosme_mbl_r', -- 接続先の更新系サーバーインスタンスのエンドポイント
@catalog=N'cosme_embulk' -- 接続先のデータベース
