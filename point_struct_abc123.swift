import Foundation

struct Point {
    var x: Double
    var y: Double
    
    // Initialize with default values
    init() {
        self.x = 0.0
        self.y = 0.0
    }
    
    // Initialize with specific values
    init(x: Double, y: Double) {
        self.x = x
        self.y = y
    }
    
    // Method to get distance from origin
    func distanceFromOrigin() -> Double {
        return sqrt(x * x + y * y)
    }
    
    // Method to get distance from another point
    func distance(to otherPoint: Point) -> Double {
        let dx = self.x - otherPoint.x
        let dy = self.y - otherPoint.y
        return sqrt(dx * dx + dy * dy)
    }
}

// Example usage:
let point1 = Point(x: 3.0, y: 4.0)
let point2 = Point()

print("Point 1: (\(point1.x), \(point1.y))")
print("Point 2: (\(point2.x), \(point2.y))")
print("Distance from origin for point 1: \(point1.distanceFromOrigin())")
print("Distance between points: \(point1.distance(to: point2))")