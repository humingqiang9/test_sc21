# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时捕获和保存系统信息。

## 功能

- 在编译时捕获系统信息
- 生成随机命名的文件保存信息
- 在控制台打印编译时信息

## 捕获的信息

- 文件路径
- 模块名称
- 函数信息
- 行号
- 节点信息
- Elixir版本
- OTP版本
- 操作系统信息
- 系统时间戳

## 使用方法

```elixir
defmodule YourModule do
  require CompileInfoMacro

  CompileInfoMacro.print_and_save_compile_info()
end
```

每次调用宏时，它都会：
1. 在编译时收集当前上下文信息
2. 生成一个随机命名的.ex文件
3. 将信息保存到文件中
4. 在控制台打印信息

## 文件说明

- `compile_info_macro.ex` - 原始宏定义文件
- `example_usage.ex` - 宏的使用示例
- 随机命名的.ex文件 - 保存的编译时信息