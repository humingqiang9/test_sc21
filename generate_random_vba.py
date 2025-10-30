import random
import string
import os

def generate_random_vba_code():
    """生成使用循环填充Excel单元格的VBA代码"""
    vba_code = ''''
' 随机生成的VBA代码：使用循环填充Excel单元格
' 生成时间：{}
Sub FillCellsRandom{}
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
Sub FillWithDoWhile{}
    Dim counter As Integer
    counter = 1
    
    Do While counter <= 10
        Cells(counter, 6).Value = "DoWhile: " & counter
        counter = counter + 1
    Loop
    
    MsgBox "Do While循环填充完成！F列：1-10", vbInformation
End Sub

' 使用For Each循环的示例
Sub FillWithForEach{}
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
'''.format(
        random.randint(1000, 9999),  # 随机数用于标识
        ''.join(random.choices(string.ascii_uppercase, k=3)),  # 3个随机大写字母
        ''.join(random.choices(string.digits, k=2)),           # 2个随机数字
        ''.join(random.choices(string.ascii_uppercase, k=2))   # 2个随机大写字母
    )
    
    return vba_code

def generate_random_filename():
    """生成随机的VBA文件名"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"vba_fill_cells_{random_part}.bas"

def main():
    # 生成VBA代码
    vba_code = generate_random_vba_code()
    
    # 生成随机文件名
    filename = generate_random_filename()
    
    # 保存到文件
    filepath = os.path.join('/workspace', filename)
    
    with open(filepath, 'w', encoding='utf-8') as f:
        f.write(vba_code)
    
    print(f"VBA代码已生成并保存到: {filepath}")
    print("\n生成的VBA代码内容：")
    print(vba_code)
    
    return filepath

if __name__ == "__main__":
    main()