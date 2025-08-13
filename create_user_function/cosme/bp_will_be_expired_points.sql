CREATE FUNCTION [dbo].[bp_will_be_expired_points] (@clock DATETIME = NULL)
RETURNS TABLE
AS
RETURN
(
-- パラメータ
-- @clock 処理時刻 (null または省略で現在時刻 通常は省略)
-- 結果表
-- at_member_id メンバー ID
-- date 失効日
-- bp 失効ポイント(-の値)
/*
* <b>失効ポイントの計算例</b>
* <pre>
* 繰越 +100 (point_passbooks.rebalanced_bp)
* 失効累積 -100 (point_passbooks.expired_bp)
*
* 日付 付与 使用 失効 残高
* -----------------------------------------------------
* | | | |
* 2009-7-30 | 100 | | | 100
* 2009-7-31 20 | | 120
* | |
* 2009-10-1 500 | | 620
* | |
* 2010-7-30 | -50 | 570
* -----------------------------------------------------
* 2010-7-31 -50 520
*
* 2010-7-30 失効のポイント計算手順は
* 1. 失効日の1年前 2009-7-30 までに付与したポイントの合計を求める
* (繰越分のポイントも含める
* この例では 200 ポイント
* 2. 失効日 2010-7-30 までに使用したポイントの合計を求める
* (累積失効分のポイントも含める)
* この例では 150 ポイント
* 3. 1 - 2 の値が 0 よりも大きければその値が失効ポイント
* この例では 200 - 150 = 50 で 50 ポイント失効することになる
*
* 注: 2/29 に獲得したポイントは 3/1 に獲得したものとして処理します
* </pre>
*
* <b>戻り値の例</b>
* <pre>
* 繰越 +100 (point_passbooks.rebalanced_bp)
* 失効累積 -100 (point_passbooks.expired_bp)
*
* 日付 付与 使用 残高
* -----------------------------------------------------
* | | | |
* 2009-7-30 | 100 | | | 100
* 2009-7-31 20 | | 120
* | |
* 2009-10-1 500 | | 620
* | |
* 2010-7-30 | -50 | 570
*
* 上記のポイント通帳の場合、戻り値は以下のようになる。
* at_member_id date bp
* ---------------------------------
* * 2010-7-30 -50
* * 2010-7-31 -70
* * 2010-10-1 -570
* </pre>
*/
WITH -- 現在時刻
clock (clock) AS
(SELECT ISNULL(@clock, CURRENT_TIMESTAMP)),
-- ポイント残高計算基準日 (5:00 より前なら前日、 5:00 以降なら当日)
balance_date (date) AS
(SELECT DATEADD(day,
CASE WHEN DATEDIFF(ms, '5:00',
CONVERT(time, clock)) >= 0
THEN 0 ELSE -1 END,
CONVERT(date, clock))
FROM clock),
-- 日別付与ポイントの集計
-- 意味: passbook_id が date に付与されたポイントの合計は bp である
point_gain(passbook_id, date, bp) AS
(SELECT point_passbook_id, date, SUM(bp)
FROM point_passbook_details
WHERE bp > 0
GROUP BY point_passbook_id, date),
-- 日別消費ポイントの集計
-- 意味: passbook_id が date に消費したポイントの合計は bp である
point_consume(passbook_id, date, bp) AS
(SELECT point_passbook_id, date, SUM(bp)
FROM point_passbook_details
WHERE bp < 0
GROUP BY point_passbook_id, date),
-- 日別付与ポイント累計の集計
-- 意味: passbook_id が date までに付与されたポイントの合計は bp である
point_gain_sum(passbook_id, date, bp) AS
(SELECT m.passbook_id, m.date, SUM(s.bp)
FROM point_gain m
INNER JOIN point_gain s
ON m.passbook_id = s.passbook_id AND
m.date >= s.date
GROUP BY m.passbook_id, m.date)
SELECT h.at_member_id AS at_member_id, -- メンバー ID
DATEADD(year, 1, lead.date) AS date, -- 失効日
-(lead.bp + h.rebalanced_bp + h.expired_bp + ISNULL(SUM(pc.bp), 0))
AS bp -- 失効ポイント
FROM point_passbooks h
INNER JOIN point_gain_sum lead
ON h.id = lead.passbook_id
LEFT JOIN point_consume pc
ON h.id = pc.passbook_id AND
DATEADD(year, 1, lead.date) >= pc.date
CROSS JOIN balance_date b
WHERE h.deleted_flag = 0 AND h.suspend_flag = 0
GROUP BY h.at_member_id, h.rebalanced_bp, h.expired_bp,
lead.date, lead.bp, b.date
HAVING lead.date BETWEEN DATEADD(year, -1, b.date) AND b.date
AND lead.bp + h.rebalanced_bp + h.expired_bp
> -ISNULL(SUM(pc.bp), 0)
);