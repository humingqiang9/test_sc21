Attribute VB_Name = "FormatExcelSheet"
Sub FormatExcelSheet()
    ' Format the active worksheet with common formatting options
    
    ' Turn off screen updating for faster execution
    Application.ScreenUpdating = False
    Application.Calculation = xlCalculationManual
    
    ' Format headers (assuming row 1 contains headers)
    With Range("1:1")
        .Font.Bold = True
        .Interior.Color = RGB(54, 96, 146) ' Dark blue background
        .Font.Color = RGB(255, 255, 255) ' White text
        .HorizontalAlignment = xlCenter
    End With
    
    ' Auto-fit all columns
    Cells.EntireColumn.AutoFit
    
    ' Format the first column as an example
    Columns(1).ColumnWidth = 20
    
    ' Add borders to the used range
    With ActiveSheet.UsedRange.Borders
        .LineStyle = xlContinuous
        .Weight = xlThin
        .ColorIndex = 1 ' Black
    End With
    
    ' Format any date columns (this is a simple example)
    Dim cell As Range
    For Each cell In UsedRange
        If IsDate(cell.Value) And Not IsEmpty(cell.Value) Then
            cell.NumberFormat = "mm/dd/yyyy"
        End If
    Next cell
    
    ' Format currency columns (assuming column C as an example)
    On Error Resume Next
    Columns("C:C").NumberFormat = "$#,##0.00"
    On Error GoTo 0
    
    ' Add a title to the sheet (in cell A1 of an empty sheet)
    If IsEmpty(Range("A1")) Then
        Range("A1").Value = "Formatted Data Report"
        Range("A1").Font.Size = 16
        Range("A1").Font.Bold = True
        Range("A1").Interior.Color = RGB(217, 225, 242)
    End If
    
    ' Format the total row if it exists (assuming last row might be totals)
    Dim lastRow As Long
    lastRow = Cells(Rows.Count, 1).End(xlUp).Row
    If lastRow > 1 Then
        With Rows(lastRow)
            .Font.Bold = True
            .Interior.Color = RGB(220, 220, 220) ' Light gray
        End With
    End If
    
    ' Turn screen updating back on
    Application.ScreenUpdating = True
    Application.Calculation = xlCalculationAutomatic
    
    MsgBox "Worksheet formatting completed!", vbInformation, "Format Complete"
End Sub