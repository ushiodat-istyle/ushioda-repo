EXEC sp_addlinkedserver
@server = N'stg_point_program_point_program',
@srvproduct=N'SQL Server',
@provider=N'MSOLEDBSQL', -- もしくは 'SQLNCLI' (AWS非推奨)
@datasrc=N'stg_point_program', -- 接続先の更新系サーバーインスタンスのエンドポイント
@catalog=N'point_program' -- 接続先のデータベース
