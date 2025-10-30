(* 数学函数模块 *)
module MathFunctions = struct
  (* 计算平方 *)
  let square x = x *. x

  (* 计算立方 *)
  let cube x = x *. x *. x

  (* 计算绝对值 *)
  let abs x = if x >= 0.0 then x else -.x

  (* 计算最大值 *)
  let max x y = if x > y then x else y

  (* 计算最小值 *)
  let min x y = if x < y then x else y

  (* 计算两个数的平均值 *)
  let average x y = (x +. y) /. 2.0

  (* 计算幂运算 *)
  let power base exp = base ** exp

  (* 计算阶乘 *)
  let factorial n =
    let rec fact acc i =
      if i <= 1 then acc
      else fact (acc * i) (i - 1)
    in
    if n < 0 then 0
    else fact 1 n

  (* 计算圆的面积 *)
  let circle_area radius = 3.141592653589793 *. (radius *. radius)

  (* 计算圆的周长 *)
  let circle_circumference radius = 2.0 *. 3.141592653589793 *. radius
end