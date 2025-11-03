object PatternMatchExample {
  def matchExample(input: Any): String = input match {
    case i: Int if i < 0 => s"Negative integer: $i"
    case 0 => "Zero"
    case i: Int => s"Positive integer: $i"
    case s: String if s.length == 0 => "Empty string"
    case s: String => s"String: $s (length: ${s.length})"
    case true => "Boolean true"
    case false => "Boolean false"
    case null => "Null value"
    case lst: List[_] => s"List with ${lst.length} elements"
    case _ => "Other type"
  }
  
  def main(args: Array[String]): Unit = {
    println(matchExample(42))
    println(matchExample(-5))
    println(matchExample("Hello"))
    println(matchExample(""))
    println(matchExample(true))
    println(matchExample(List(1, 2, 3)))
    println(matchExample(3.14))
  }
}