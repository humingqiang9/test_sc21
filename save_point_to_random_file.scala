import scala.util.Random
import java.io.PrintWriter
import java.io.File

// 定义一个表示坐标点的样例类
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object SavePointToRandomFile extends App {
  // 创建一个点的实例
  val point = Point(5.5, 7.8)
  
  // 生成随机文件名
  val randomFileName = s"point_data_${Random.alphanumeric.take(10).mkString}.txt"
  
  // 将点的信息写入随机命名的文件
  val writer = new PrintWriter(new File(randomFileName))
  writer.write(s"Coordinate Point Data:\n")
  writer.write(s"Point: $point\n")
  writer.write(s"X Coordinate: ${point.x}\n")
  writer.write(s"Y Coordinate: ${point.y}\n")
  writer.close()
  
  println(s"Point data saved to file: $randomFileName")
  println(s"Point details: $point")
}