import macros, random, times, strutils

# 初始化随机数生成器
randomize()

# 定义一个宏，用于生成重复的代码
macro generateRepeatedCode(n: static[int], code: untyped): untyped =
  result = newNimNode(nnkStmtList)
  for i in 0..<n:
    # 为每次重复添加一个代码块
    let repeatedStmt = code.copyNimTree()
    result.add repeatedStmt

# 使用宏生成重复的打印语句作为示例
proc exampleUsage() =
  echo "Generating repeated code..."
  generateRepeatedCode(5):
    echo "This line is repeated"

# 更实用的宏：生成带计数器的重复代码
macro generateCountedCode(n: static[int], body: untyped): untyped =
  result = newNimNode(nnkStmtList)
  for idx in 0..<n:
    # 创建一个新的语句块，其中包含当前计数值
    var modifiedBody = body.copyNimTree()
    
    # 定义一个替换过程
    proc walk(node: NimNode) =
      if node == nil: return
      for j in 0..<node.len:
        if node[j].kind == nnkIdent and node[j].strVal == "counter":
          node[j] = newLit(idx + 1)
        else:
          walk(node[j])
    
    walk(modifiedBody)
    result.add modifiedBody

# 生成随机文件名的函数
proc generateRandomNimFilename(): string =
  let timestamp = $(getTime().toUnix)
  let randomPart = rand(100000..999999)
  return "generated_code_" & timestamp & "_" & $randomPart & ".nim"

# 将宏生成的代码写入随机命名的文件
proc saveGeneratedCodeToFile() =
  let filename = generateRandomNimFilename()
  var generatedCode = ""
  
  # 构建生成的代码内容
  generatedCode.add "# Generated Nim code with repeated statements\n"
  generatedCode.add "import strutils\n\n"
  generatedCode.add "proc generatedRepeatedCode() =\n"
  
  # 添加重复的代码块
  for i in 1..10:
    generatedCode.add "  echo \"Generated repeated line: " & $i & "\"\n"
  
  generatedCode.add "\n# Call the generated procedure\n"
  generatedCode.add "generatedRepeatedCode()\n"
  
  # 写入文件
  writeFile(filename, generatedCode)
  echo "Generated code saved to: ", filename

# 示例：使用宏生成代码并保存
when isMainModule:
  echo "Generating code with macros..."
  
  # 使用计数宏
  echo "Using counted code generation:"
  generateCountedCode(3):
    echo "Iteration number: " & $counter
  
  # 保存到随机命名的文件
  saveGeneratedCodeToFile()