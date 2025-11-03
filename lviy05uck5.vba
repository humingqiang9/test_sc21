' VBA Macro to format an Excel sheet
Sub FormatExcelSheet()
    ' Declare variables
    Dim ws As Worksheet
    Set ws = ActiveSheet
    
    ' Format headers (row 1)
    With ws.Rows(1)
        .Font.Bold = True
        .Interior.Color = RGB(51, 102, 255) ' Blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit column widths
    ws.Columns.AutoFit
    
    ' Format alternating row colors
    Dim i As Integer
    Dim lastRow As Integer
    Dim lastCol As Integer
    
    lastRow = ws.Cells(ws.Rows.Count, 1).End(xlUp).Row
    lastCol = ws.Cells(1, ws.Columns.Count).End(xlToLeft).Column
    
    For i = 2 To lastRow
        If i Mod 2 = 0 Then
            ws.Rows(i).Interior.Color = RGB(240, 240, 240) ' Light gray for even rows
        End If
    Next i
    
    ' Add borders to the data range
    ws.Range(ws.Cells(1, 1), ws.Cells(lastRow, lastCol)).Borders.LineStyle = xlContinuous
    
    ' Format numbers in columns that contain numbers
    Dim cell As Range
    For Each cell In ws.Range(ws.Cells(2, 1), ws.Cells(lastRow, lastCol))
        If IsNumeric(cell.Value) And cell.Value <> "" Then
            If InStr(cell.Text, ".") > 0 Then
                cell.NumberFormat = "#,##0.00" ' Format decimals
            Else
                cell.NumberFormat = "#,##0" ' Format integers
            End If
        End If
    Next cell
    
    MsgBox "Excel sheet formatting completed successfully!", vbInformation, "Format Complete"
End Sub