(* 数学函数模块接口 *)

(* 基本算术运算 *)
val add : float -> float -> float
val subtract : float -> float -> float
val multiply : float -> float -> float
val divide : float -> float -> float

(* 幂运算 *)
val power : float -> float -> float

(* 开方运算 *)
val sqrt : float -> float

(* 绝对值 *)
val abs : float -> float

(* 最大值和最小值 *)
val max : float -> float -> float
val min : float -> float -> float

(* 三角函数 *)
val sin : float -> float
val cos : float -> float
val tan : float -> float

(* 对数函数 *)
val log : float -> float
val log10 : float -> float

(* 常数定义 *)
val pi : float
val e : float

(* 阶乘函数 *)
val factorial : int -> int

(* 求模运算 *)
val modulo : float -> float -> float