// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 示例使用
object PointExample extends App {
  val point1 = Point(3.5, 4.2)
  val point2 = Point(-1.0, 2.7)
  
  println(s"Point 1: $point1")
  println(s"Point 2: $point2")
  
  // 演示样例类的特性
  println(s"Point 1 x-coordinate: ${point1.x}")
  println(s"Point 1 y-coordinate: ${point1.y}")
  
  // 拷贝并修改
  val modifiedPoint = point1.copy(y = 10.0)
  println(s"Copied and modified point: $modifiedPoint")
  
  // 比较
  val point3 = Point(3.5, 4.2)
  println(s"Point 1 equals Point 3: ${point1 == point3}")
}