'
' 随机生成的VBA代码：使用循环填充Excel单元格
' 生成时间：6857
Sub FillCellsRandomJQO
    Dim i As Integer
    Dim j As Integer
    
    ' 使用For循环填充A到E列，第1到第15行
    For i = 1 To 15
        For j = 1 To 5
            Cells(i, j).Value = "Data: Row " & i & ", Col " & j
        Next j
    Next i
    
    ' 填充完成后显示消息
    MsgBox "循环填充完成！填充范围：A1:E15", vbInformation, "VBA填充完成"
End Sub

' 使用Do While循环的示例
Sub FillWithDoWhile28
    Dim counter As Integer
    counter = 1
    
    Do While counter <= 10
        Cells(counter, 6).Value = "DoWhile: " & counter
        counter = counter + 1
    Loop
    
    MsgBox "Do While循环填充完成！F列：1-10", vbInformation
End Sub

' 使用For Each循环的示例
Sub FillWithForEachUB
    Dim cell As Range
    Dim rng As Range
    
    ' 定义范围G1:G10
    Set rng = Range("G1:G10")
    
    ' 使用For Each循环填充
    For Each cell In rng
        cell.Value = "ForEach: " & cell.Row
    Next cell
    
    MsgBox "For Each循环填充完成！G列：1-10", vbInformation
End Sub
