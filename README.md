# Elixir Compile-Time Info Macro

这是一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 功能

- 在编译时捕获并打印信息
- 收集以下编译时信息：
  - 消息内容
  - 源文件路径
  - 源代码行号
  - 模块名称
  - 函数名称
  - 时间戳
  - 随机生成的文件名
- 将收集的信息保存到随机命名的.ex文件中

## 使用方法

1. 引入宏定义：
```elixir
require CompileInfoMacro
```

2. 在代码中使用宏：
```elixir
CompileInfoMacro.print_compile_info("Your message here")
```

## 示例

```elixir
defmodule Example do
  require CompileInfoMacro

  def test_function do
    CompileInfoMacro.print_compile_info("This is a test message during compilation")
    IO.puts("Runtime execution")
  end
end
```

## 实现细节

- 宏使用`__CALLER__`来获取调用方的上下文信息
- 使用`:crypto.strong_rand_bytes/10`生成随机文件名
- 在编译时执行文件写入操作
- 使用`quote`和`unquote`来操作AST

## 文件命名

生成的文件使用随机的10字节十六进制字符串作为名称，后缀为`.ex`，例如：
- `51c1b2dabf9f04abc668.ex`
- `e6aba77bf10ea1079417.ex`

这些文件包含编译时收集的所有信息，可用于调试或分析编译过程。