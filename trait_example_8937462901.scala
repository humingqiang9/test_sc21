// Scala trait with both abstract and concrete methods
trait Vehicle {
  // Abstract methods (no implementation)
  def start(): Unit
  def stop(): Unit
  def maxSpeed: Int
  
  // Concrete method (with implementation)
  def vehicleInfo(): String = {
    s"This vehicle can go up to ${maxSpeed} mph."
  }
  
  // Another concrete method
  def drive(): Unit = {
    println("Vehicle is being driven...")
  }
}

// Example implementation of the trait
class Car(val maxSpeed: Int) extends Vehicle {
  def start(): Unit = {
    println("Car engine started.")
  }
  
  def stop(): Unit = {
    println("Car engine stopped.")
  }
}

// Usage example
object Main extends App {
  val myCar = new Car(120)
  myCar.start()
  println(myCar.vehicleInfo())
  myCar.drive()
  myCar.stop()
}