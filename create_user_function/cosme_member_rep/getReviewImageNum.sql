/*
クチコミの画像数を取得する
Toshinori Ishibashi
*/
CREATE FUNCTION [dbo].[getReviewImageNum](
@REVIEW_ID        int        -- クチコミID
)
RETURNS bigint
AS
BEGIN
DECLARE        @NUM        int
SET @NUM = 0
SELECT @NUM = count(*)
FROM reviews_uploads , uploads
WHERE uploads.id = reviews_uploads.upload_id
AND reviews_uploads.review_id = @REVIEW_ID
AND reviews_uploads.deleted_flag = 0
AND uploads.deleted_flag = 0
RETURN @NUM
END