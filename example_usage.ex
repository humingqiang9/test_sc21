# 引入宏定义
defmodule ExampleModule do
  require CompileInfoMacro

  def example_function do
    # 使用宏打印编译时信息并保存到随机命名的.ex文件
    CompileInfoMacro.print_and_save_compile_info()
    IO.puts("This is the example function running at runtime.")
  end

  def another_function do
    IO.puts("Another function that also uses the macro:")
    CompileInfoMacro.print_and_save_compile_info()
  end
end

# 使用宏
ExampleModule.example_function()
ExampleModule.another_function()