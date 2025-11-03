import macros, random, strutils, times, os

# 定义一个宏来生成重复代码
macro generateRepeatedCode(count: static[int], template: untyped): untyped =
  ## 生成指定数量的重复代码
  result = newStmtList()
  for i in 0..<count:
    let code = template.copyNimTree()
    # 替换模板中的占位符
    proc replacePlaceholder(node: NimNode): NimNode =
      result = node.copyNimTree()
      if node.kind == nnkIdent and $node == "$i":
        result = newLit(i)
      else:
        for j in 0..<node.len:
          if node[j] != nil:
            result[j] = replacePlaceholder(node[j])
    result.add replacePlaceholder(code)

# 另一个宏，生成重复的赋值语句
macro generateRepeatedAssignments(varName: untyped, count: static[int], valueTemplate: static[string]): untyped =
  ## 生成多个赋值语句
  result = newStmtList()
  for i in 0..<count:
    let value = valueTemplate.replace("$i", $i)
    let assignment = quote do:
      `varName` = `value`
    result.add assignment

# 生成循环结构的宏
macro repeatBlock(count: static[int], body: untyped): untyped =
  ## 重复执行指定的代码块
  result = newStmtList()
  for i in 0..<count:
    var processedBody = body.copyNimTree()
    # 替换占位符 $i 为当前索引
    proc processNode(node: NimNode): NimNode =
      result = node.copyNimTree()
      if node.kind == nnkIdent and $node == "$i":
        result = newLit(i)
      else:
        for i in 0..<node.len:
          if node[i] != nil:
            result[i] = processNode(node[i])
    result.add processNode(processedBody)

# 示例：生成随机命名的.nim文件
proc generateRandomNimFile() =
  import times, os
  # 生成随机文件名
  randomize()
  let randomNum = rand(1000000)
  let timestamp = $int(epochTime() * 1000).mod(1000000000)
  let filename = fmt"generated_code_{timestamp}_{randomNum}.nim"
  
  var content = ""
  content.add "# 自动生成的重复代码文件\n"
  content.add "# 文件生成时间: " & $now() & "\n\n"
  
  # 添加一些使用宏的示例
  content.add "# 使用repeatBlock宏生成重复代码\n"
  for i in 0..<5:
    content.add fmt"var value{i} = \"Value number {i}\"\n"
  
  content.add "\nproc exampleFunction() =\n"
  for i in 0..<3:
    content.add fmt"  echo \"这是第{i}次重复的代码\"\n"
  
  # 写入文件
  writeFile(filename, content)
  echo "已生成文件: ", filename

# 主程序
when isMainModule:
  echo "使用Nim宏生成重复代码示例"
  
  # 生成随机命名的.nim文件
  generateRandomNimFile()
  
  # 使用宏的示例
  var counter = 0
  repeatBlock(3):
    inc(counter)
    echo "执行第 $i 次，计数器值: ", counter