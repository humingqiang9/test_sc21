defmodule CompilerInfoMacro do
  @moduledoc """
  定义一个Elixir宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info(info) do
    # 获取当前时间戳和随机数生成文件名
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(100000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 准备要写入文件的信息
    module_name = __CALLER__.module
    file_path = __CALLER__.file
    line_number = __CALLER__.line

    info_content = """
    # 编译时信息
    # 模块: #{inspect(module_name)}
    # 文件: #{file_path}
    # 行号: #{line_number}
    # 编译时间: #{DateTime.utc_now() |> DateTime.to_string()}
    # 附加信息: #{inspect(info)}

    # 生成的文件内容
    """

    # 将信息写入随机命名的.ex文件
    File.write(filename, info_content)
    
    # 打印编译时信息
    quote do
      IO.puts("编译时信息已保存到文件: #{unquote(filename)}")
      IO.puts("模块: #{inspect(unquote(module_name))}")
      IO.puts("文件: #{unquote(file_path)}")
      IO.puts("行号: #{unquote(line_number)}")
      IO.puts("编译时间: #{DateTime.utc_now() |> DateTime.to_string()}")
      IO.puts("附加信息: #{inspect(unquote(info))}")
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfoMacro
  
  # 调用宏来打印和保存编译时信息
  CompilerInfoMacro.print_compile_time_info("这是测试信息")
  
  def test_function do
    :ok
  end
end