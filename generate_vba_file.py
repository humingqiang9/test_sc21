import random
import string
import os

def generate_random_vba_filename():
    """生成随机的VBA文件名"""
    # 生成8个字符的随机字符串
    random_string = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"{random_string}.vba"

def main():
    # VBA代码内容
    vba_code = '''Sub FillCellsUsingLoop()
    ' 声明变量
    Dim i As Integer
    Dim j As Integer
    
    ' 填充A1到E10的单元格，使用循环
    For i = 1 To 10 ' 行循环
        For j = 1 To 5 ' 列循环 (A到E)
            ' 在单元格中填入值，格式为"Row-Col"，例如"1-1", "1-2", 等
            Cells(i, j).Value = "R" & i & "-C" & j
        Next j
    Next i
    
    ' 可选：添加一些格式化
    Range("A1:E10").Select
    Selection.Font.Bold = True
    Selection.Interior.Color = RGB(200, 200, 200) ' 浅灰色背景
    
    MsgBox "单元格填充完成！数据范围：A1到E10"
End Sub

Sub FillCellsAdvanced()
    ' 更高级的填充示例
    Dim i As Integer
    Dim ws As Worksheet
    
    ' 设置工作表
    Set ws = ActiveSheet
    
    ' 使用For Each循环填充A列到J列的1到100的数字
    For i = 1 To 100
        ws.Cells(i, 1).Value = i           ' A列：数字1到100
        ws.Cells(i, 2).Value = i * 2       ' B列：数字的2倍
        ws.Cells(i, 3).Value = i ^ 2       ' C列：数字的平方
        ws.Cells(i, 4).Value = "Text" & i  ' D列：文本+数字
        ws.Cells(i, 5).Value = Date + i    ' E列：日期递增
    Next i
    
    MsgBox "高级填充完成！数据范围：A1到E100"
End Sub'''

    # 生成随机文件名
    filename = generate_random_vba_filename()
    
    # 保存VBA代码到文件
    with open(filename, 'w', encoding='utf-8') as file:
        file.write(vba_code)
    
    print(f"VBA代码已保存到: {filename}")
    return filename

if __name__ == "__main__":
    main()