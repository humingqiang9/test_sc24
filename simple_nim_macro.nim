import macros, random, strutils, times, os

# 简单的宏来生成重复代码
macro repeatCode(times: static[int], stmt: untyped): untyped =
  result = newStmtList()
  for i in 0..<times:
    let stmtCopy = stmt.copyNimTree()
    result.add(stmtCopy)

# 生成随机命名的.nim文件的函数
proc generateRandomNimFile() =
  randomize()
  let randomNum = rand(1000000)
  let timestamp = $int(epochTime() * 1000).mod(1000000000)
  let filename = "generated_code_" & timestamp & "_" & $randomNum & ".nim"
  
  var content = ""
  content.add("# 自动生成的重复代码文件\n")
  content.add("# 文件生成时间: " & $now() & "\n\n")
  
  # 添加一些重复的代码
  for i in 0..<10:
    content.add("let value" & $i & " = \"重复代码示例 " & $i & "\"\n")
  
  content.add("\nproc exampleFunction() =\n")
  for i in 0..<5:
    content.add("  echo \"这是第" & $i & "次重复的代码\"\n")
  
  content.add("\n# 使用repeatCode宏生成重复代码\n")
  for i in 0..<3:
    content.add("repeatCode(1): # 实际上这会重复1次，但展示宏的使用\n  echo \"宏生成的重复代码 " & $i & "\"\n")
  
  # 写入文件
  writeFile(filename, content)
  echo("已生成文件: ", filename)

# 主程序
when isMainModule:
  echo("使用Nim宏生成重复代码示例")
  
  # 生成随机命名的.nim文件
  generateRandomNimFile()
  
  # 使用宏的示例
  var counter = 0
  repeatCode(3):
    inc(counter)
    echo("执行第 ", counter, " 次，计数器值: ", counter)