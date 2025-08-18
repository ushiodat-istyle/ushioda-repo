USE master; -- ログインはmasterデータベースで管理されます
GO

CREATE LOGIN [cosme_brand_pv_linkserver_writer]
WITH PASSWORD = 'cosme_brand_pv_linkserver_writer', -- 強力なパスワードを設定してください
CHECK_POLICY = OFF,               -- パスワードポリシーを適用 (推奨)
CHECK_EXPIRATION = OFF,           -- パスワード有効期限を適用 (推奨)
DEFAULT_DATABASE = [cosme_brand_pv],       -- ログイン時のデフォルトデータベース
DEFAULT_LANGUAGE = [Japanese];  -- デフォルト言語
GO


-- 必要に応じて、特定のデータベースにこのログインをマッピングし、権限を付与します
USE [cosme_brand_pv];
GO
CREATE USER [cosme_brand_pv_linkserver_writer] FOR LOGIN [cosme_brand_pv_linkserver_writer];
GO
-- データベースレベルのロールを割り当てます（最小権限の原則に従う）
ALTER ROLE [db_datareader] ADD MEMBER [cosme_brand_pv_linkserver_writer]; -- データの読み取り
ALTER ROLE [db_datawriter] ADD MEMBER [cosme_brand_pv_linkserver_writer]; -- データの書き込み
GO