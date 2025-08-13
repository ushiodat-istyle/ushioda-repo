/*
* 商品（アイテム）カテゴリ自動付け替え
*/
CREATE FUNCTION [dbo].[productsItemCategoriesConvert](
@itemCategoryId INT, @productName VARCHAR(8000))
RETURNS INT AS
BEGIN
RETURN
CASE
WHEN @itemCategoryId IN (43, 44)
AND @productName LIKE '%リキッド%' THEN 1069
WHEN @itemCategoryId = 44
AND @productName LIKE '%クリーム%' THEN 1070
WHEN @itemCategoryId = 3
AND (
@productName LIKE '%ミスト%'
OR @productName LIKE '%霧%'
OR @productName LIKE '%スプレー%'
) THEN 1071
WHEN @itemCategoryId = 3
AND @productName LIKE '%ブース%' THEN 1072
WHEN @itemCategoryId = 6
AND (
@productName LIKE '%オールインワン%'
OR @productName LIKE '%ゲル%'
) THEN 1073
WHEN @itemCategoryId = 5
AND @productName LIKE '%バーム%' THEN 1067
WHEN @itemCategoryId = 5
AND (
@productName LIKE '%ネック%'
OR @productName LIKE '%デコルテ%'
) THEN 1100
WHEN @itemCategoryId = 5
AND @productName LIKE '%バスト%' THEN 1101
WHEN @itemCategoryId = 7
AND (
@productName LIKE '%クレイ%'
OR @productName LIKE '%泥%'
) THEN 1074
WHEN @itemCategoryId = 37
AND @productName LIKE '%ボディ%' THEN 1076
WHEN @itemCategoryId = 48
AND @productName LIKE '%マスカラ%' THEN 1077
WHEN @itemCategoryId = 20
AND @productName LIKE '%ジェル%' THEN 1079
WHEN @itemCategoryId = 21
AND (
@productName LIKE '%トップand%'
OR @productName LIKE '%ベースand%'
) THEN 1081
/*
WHEN @itemCategoryId = 50
AND (
@productName LIKE '%トリートメント%'
OR @productName LIKE '%ラッシュ%'
) THEN 1050
*/
WHEN @itemCategoryId = 19
AND (
@productName LIKE '%クリーム%'
OR @productName LIKE '%ジェル%'
OR @productName LIKE '%ベース%'
OR @productName LIKE '%アイリッド%'
) THEN 1082
WHEN @itemCategoryId = 18
AND (
@productName LIKE '%クリーム%'
OR @productName LIKE '%ジェル%'
) THEN 1083
WHEN @itemCategoryId = 23
AND (
@productName LIKE '%トップand%'
OR @productName LIKE '%ベースand%'
) THEN 1084
WHEN @itemCategoryId = 51
AND (
@productName LIKE '%オイル%'
OR @productName LIKE '%トリートメント%'
OR @productName LIKE '%ソフナー%'
) THEN 1086
WHEN @itemCategoryId = 51
AND (
@productName LIKE '%チップ%'
OR @productName LIKE '%つけ%'
) THEN 1085
WHEN @itemCategoryId = 9
AND @productName LIKE '%エマルジョン%' THEN 1011
WHEN @itemCategoryId IN (32, 52)
AND (
@productName LIKE '%スカルプ%'
OR @productName LIKE '%頭皮%'
) THEN 1088
WHEN @itemCategoryId = 61
AND @productName LIKE '%パーマ%' THEN 1089
WHEN @itemCategoryId = 61
AND @productName LIKE '%白髪%' THEN 1061
WHEN @itemCategoryId = 33
AND (
@productName LIKE '%スプレー%'
OR @productName LIKE '%ミスト%'
) THEN 1091
WHEN @itemCategoryId = 33
AND @productName LIKE '%クリーム%' THEN 1092
WHEN @itemCategoryId = 33
AND @productName LIKE '%ジェル%' THEN 1093
WHEN @itemCategoryId = 33
AND @productName LIKE '%ムース%' THEN 1094
WHEN @itemCategoryId = 34
AND (
@productName LIKE '%バスト%'
OR (@productName LIKE '%ヒップ%'
AND @productName NOT LIKE '%ローズヒップ%')
) THEN 1101
WHEN @itemCategoryId = 34
AND (
@productName LIKE '%ボディローション%'
OR @productName LIKE '%ボディミルク%'
) THEN 1095
WHEN @itemCategoryId = 34
AND (
@productName LIKE '%ボディクリーム%'
OR @productName LIKE '%ボディオイル%'
) THEN 1096
WHEN @itemCategoryId = 34
AND (
@productName LIKE '%脱色%'
OR @productName LIKE '%脱毛%'
OR @productName LIKE '%ブリーチ%'
) THEN 1102
WHEN @itemCategoryId = 34
AND (
@productName LIKE '%デオドラント%'
OR @productName LIKE '%消臭%'
OR @productName LIKE '%スプレー%'
OR @productName LIKE '%クリスタル%'
OR @productName LIKE '%スティック%'
OR @productName LIKE '%制汗%'
) THEN 1103
WHEN @itemCategoryId IN (28, 34)
AND @productName LIKE '%マッサージ%' THEN 1098
WHEN @itemCategoryId IN (28, 34)
AND @productName LIKE '%スクラブ%' THEN 1099
WHEN @itemCategoryId = 28
AND (
@productName LIKE '%石けん%'
OR @productName LIKE '%せっけん%'
) THEN 1097
WHEN @itemCategoryId = 53
AND (
@productName LIKE '%バスリリー%'
OR @productName LIKE '%スポンジ%'
OR @productName LIKE '%あかすり%'
OR @productName LIKE '%グローブ%'
OR @productName LIKE '%ミトン%'
) THEN 1117
WHEN @itemCategoryId = 57
AND (
@productName LIKE '%美白%'
OR @productName LIKE '%集中%'
OR @productName LIKE '%ホワイト%'
OR @productName LIKE '%毛穴%'
) THEN 1108
WHEN @itemCategoryId = 57
AND (
@productName LIKE '%メーク%'
OR @productName LIKE '%メイク%'
) THEN 1109
WHEN @itemCategoryId = 57
AND (
@productName LIKE '%スターター%'
OR @productName LIKE '%トライアル%'
OR @productName LIKE '%デビュー%'
) THEN 1110
WHEN @itemCategoryId = 62
AND (
@productName LIKE '%ネット%'
OR @productName LIKE '%洗顔%'
OR @productName LIKE '%タオル%'
) THEN 1111
WHEN @itemCategoryId = 62
AND @productName LIKE '%まつげ%' THEN 1054
WHEN @itemCategoryId = 56
AND (
@productName LIKE '%パフ%'
OR @productName LIKE '%スポンジ%'
) THEN 1112
WHEN @itemCategoryId = 56
AND (
@productName LIKE '%フェイスブラシ%'
OR @productName LIKE '%メイクブラシ%'
OR @productName LIKE '%チークブラシ%'
OR @productName LIKE '%アイシャドウブラシ%'
OR @productName LIKE '%スクリュー%'
OR @productName LIKE '%リップブラシ%'
) THEN 1113
WHEN @itemCategoryId = 56
AND (
@productName LIKE '%アイラッシュ%'
OR @productName LIKE '%つけ%'
) THEN 1114
WHEN @itemCategoryId = 56
AND (
@productName LIKE '%二重%'
OR @productName LIKE '%アイプチ%'
) THEN 1115
WHEN @itemCategoryId = 56
AND (
@productName LIKE '%ポーチ%'
OR @productName LIKE '%ボックス%'
) THEN 1116
WHEN @itemCategoryId = 65
AND (
@productName LIKE '%ブラシ%'
OR @productName LIKE '%コーム%'
) THEN 1118
WHEN @itemCategoryId = 29
AND (
@productName LIKE '%水%'
OR @productName LIKE '%ジュース%'
OR @productName LIKE '%ウォーター%'
OR @productName LIKE '%飲料%'
OR @productName LIKE '%飲む%'
OR @productName LIKE '%茶%'
OR @productName LIKE '%豆乳%'
OR @productName LIKE '%青汁%'
OR @productName LIKE '%野菜%'
) THEN 1119
WHEN @itemCategoryId = 29
AND (
@productName LIKE '%歯ブラシ%'
OR @productName LIKE '%フロス%'
OR @productName LIKE '%ようじ%'
OR @productName LIKE '%歯間%'
OR @productName LIKE '%歯みがき%'
OR @productName LIKE '%舌%'
) THEN 1105
WHEN @itemCategoryId = 29
AND @productName LIKE '%歯磨き%' THEN 1104
WHEN @itemCategoryId = 29
AND (
@productName LIKE '%マウスウォッシュ%'
OR @productName LIKE '%デンタルリンス%'
OR @productName LIKE '%マウススプレー%'
) THEN 1106
WHEN @itemCategoryId = 29
AND (
@productName LIKE '%キャンディー%'
OR @productName LIKE '%アセロラ%'
OR @productName LIKE '%スープ%'
OR @productName LIKE '%クッキー%'
OR @productName LIKE '%グミ%'
OR @productName LIKE '%ゼリー%'
OR @productName LIKE '%フルーツ%'
OR @productName LIKE '%ビスケット%'
OR @productName LIKE '%ヨーグルト%'
OR @productName LIKE '%ヌードル%'
) THEN 1120
ELSE @itemCategoryId + 1000 END
END