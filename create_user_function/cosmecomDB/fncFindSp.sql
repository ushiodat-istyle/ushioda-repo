--スカラ関数
--@SpName : プロシージャの中味を取得するためのプロシージャ名
CREATE Function [dbo].[fncFindSp] (
@SPName Varchar(255)
)
Returns Varchar(8000) As
Begin
Declare @SpBody Varchar(8000)
Declare @RetText Varchar(8000)
Set @SpBody = ''
Set @RetText = ''
Begin
Declare Cur1 Cursor For
Select        syscomments.text
From        sysobjects
Inner Join syscomments
On sysobjects.id = syscomments.id
Where        sysobjects.xtype = 'P'
And        sysobjects.status >= 0
And        sysobjects.name = @SPName
Order By syscomments.colid
Open Cur1
Fetch Next From Cur1 Into @SpBody
While (@@Fetch_Status <> -1)
begin
If @SpBody <> ''
Begin
If RTrim(@RetText) = ''
Begin
Set @RetText = @SpBody
End
Else
Begin
Set @RetText = @RetText + @SpBody
End
End
Fetch Next From Cur1 Into @SpBody
End
Close Cur1
End
Return @RetText
End