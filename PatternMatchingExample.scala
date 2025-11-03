object PatternMatchingExample {
  def main(args: Array[String]): Unit = {
    // Function that uses pattern matching
    def analyzeValue(x: Any): String = x match {
      case 0 => "Zero"
      case n: Int if n > 0 => s"Positive integer: $n"
      case n: Int if n < 0 => s"Negative integer: $n"
      case s: String if s.isEmpty => "Empty string"
      case s: String => s"String with length ${s.length}: $s"
      case true => "Boolean true"
      case false => "Boolean false"
      case null => "Null value"
      case _ => "Unknown value"
    }
    
    // Test the function
    println(analyzeValue(0))
    println(analyzeValue(42))
    println(analyzeValue(-5))
    println(analyzeValue(""))
    println(analyzeValue("Hello"))
    println(analyzeValue(true))
    println(analyzeValue(false))
    println(analyzeValue(null))
    println(analyzeValue(3.14))
  }
}