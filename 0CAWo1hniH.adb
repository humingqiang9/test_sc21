with Ada.Text_IO;
with Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;

procedure Parallel_Tasks is
   package Random_Int is new Ada.Numerics.Discrete_Random(Integer);
   use Random_Int;

   task type Worker_Task (ID : Integer);
   
   task body Worker_Task is
      Gen : Random_Int.Generator;
      Rand_Delay : Integer;
   begin
      Reset(Gen);  -- 初始化随机数生成器
      -- 生成随机延迟
      Rand_Delay := Random(Gen) mod 5 + 1;  -- 1到5秒的随机延迟
      
      -- 打印开始消息
      Ada.Text_IO.Put_Line("Task " & Integer'Image(ID) & " starting...");
      
      -- 等待随机时间
      delay Duration(Rand_Delay);
      
      -- 打印完成消息
      Ada.Text_IO.Put_Line("Task " & Integer'Image(ID) & " completed after" & 
                           Integer'Image(Rand_Delay) & " seconds.");
   end Worker_Task;
   
   -- 创建多个任务实例
   Task_1 : Worker_Task (1);
   Task_2 : Worker_Task (2);
   Task_3 : Worker_Task (3);
   Task_4 : Worker_Task (4);
   Task_5 : Worker_Task (5);

begin
   Ada.Text_IO.Put_Line("Main program starting...");
   
   -- 等待所有任务完成
   null;  -- 实际上，程序会等待所有任务完成后再结束
   
   Ada.Text_IO.Put_Line("Main program ending.");
end Parallel_Tasks;