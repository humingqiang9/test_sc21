' VBA代码：使用循环填充Excel单元格
Sub FillCellsUsingLoop()
    Dim i As Integer
    Dim j As Integer
    
    ' 填充A列到E列，第1行到第10行
    For i = 1 To 10
        For j = 1 To 5
            Cells(i, j).Value = "Row " & i & ", Col " & j
        Next j
    Next i
    
    MsgBox "单元格填充完成！数据范围：A1:E10", vbInformation
End Sub

' 另一个示例：填充数字序列
Sub FillNumberSequence()
    Dim i As Integer
    
    ' 在A列填充1到20的数字
    For i = 1 To 20
        Cells(i, 1).Value = i
    Next i
    
    MsgBox "数字序列填充完成！A列：1-20", vbInformation
End Sub

' 使用For Each循环的示例
Sub FillUsingForEach()
    Dim cell As Range
    Dim rng As Range
    
    ' 定义要填充的范围
    Set rng = Range("B1:B10")
    
    ' 使用For Each循环填充
    For Each cell In rng
        cell.Value = "Filled: " & cell.Address
    Next cell
    
    MsgBox "For Each循环填充完成！B1:B10", vbInformation
End Sub