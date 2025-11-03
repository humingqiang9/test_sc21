import macros, os, random, times

# 定义一个宏，用于生成重复代码
macro generateRepeatedCode(count: static[int], code: untyped): untyped =
  ## 生成重复的代码块
  result = newStmtList()
  for i in 0..<count:
    # 创建一个新的代码块，将原始代码包装进去
    let repeatedCode = newStmtList()
    repeatedCode.add(code)
    result.add(newBlockStmt(newEmptyNode(), repeatedCode))

# 使用示例
proc exampleFunction() =
  echo "This is an example function"

# 生成重复的代码
proc generateAndSaveRepeatedCode(count: int, filename: string) =
  # 生成包含重复代码的字符串
  var codeContent = "import macros\n\n"
  codeContent.add "# Generated at: " & $getTime() & "\n\n"
  
  for i in 1..count:
    codeContent.add "# Repetition " & $i & "\n"
    codeContent.add("proc repeatedFunction" & $i & "() =\n")
    codeContent.add("  echo \"Repeated function " & $i & " called\"\n\n")
  
  codeContent.add "# Main execution\n"
  for i in 1..count:
    codeContent.add("repeatedFunction" & $i & "()\n")
  
  # 保存到文件
  writeFile(filename, codeContent)
  echo "Generated code saved to ", filename

# 生成随机文件名
proc generateRandomFilename(): string =
  let randomPart = rand(10000..99999)
  return "generated_code_" & $randomPart & ".nim"

# 主程序
when isMainModule:
  # 生成随机文件名
  let randomFilename = generateRandomFilename()
  
  # 生成并保存重复代码
  generateAndSaveRepeatedCode(5, randomFilename)
  
  echo "Macro example - generating repeated code:"
  
  # 使用宏的示例（在编译时展开）
  generateRepeatedCode(3):
    echo "This line will be repeated"