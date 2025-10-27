"""
Function to solve quadratic equations of the form ax^2 + bx + c = 0
Returns the solutions as a tuple (x1, x2) or appropriate values based on the discriminant
"""
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Calculate discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return (x1, x2)
    end
end

# Example usage:
println("Example: solving x^2 - 5x + 6 = 0 (a=1, b=-5, c=6)")
solutions = solve_quadratic(1.0, -5.0, 6.0)
println("Solutions: x1 = $(solutions[1]), x2 = $(solutions[2])")

println("\nExample: solving x^2 - 2x + 1 = 0 (a=1, b=-2, c=1)")
solutions = solve_quadratic(1.0, -2.0, 1.0)
println("Solutions: x1 = $(solutions[1]), x2 = $(solutions[2])")

println("\nExample: solving x^2 + 1 = 0 (a=1, b=0, c=1)")
solutions = solve_quadratic(1.0, 0.0, 1.0)
println("Solutions: x1 = $(solutions[1]), x2 = $(solutions[2])")