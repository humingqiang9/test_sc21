# Function to solve quadratic equations in Julia
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a, b, c)
    """
    Solves a quadratic equation of the form ax^2 + bx + c = 0
    Returns a tuple of the solutions (x1, x2)
    """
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

# Example usage
println("Example: Solving 2x^2 + 5x + 3 = 0")
solutions = solve_quadratic(2, 5, 3)
println("Solutions: ", solutions)

println("\nExample: Solving x^2 - 4x + 4 = 0")
solutions = solve_quadratic(1, -4, 4)
println("Solutions: ", solutions)

println("\nExample: Solving x^2 + x + 1 = 0 (complex solutions)")
solutions = solve_quadratic(1, 1, 1)
println("Solutions: ", solutions)