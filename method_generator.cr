# A macro that generates methods dynamically
macro define_methods(*names)
  {% for name in names %}
    def {{name.id}}
      puts "Hello from method {{name.id}}!"
    end
  {% endfor %}
end

# Example usage of the macro
class ExampleClass
  define_methods(hello, world, crystal, macro)
end

# Test the generated methods
example = ExampleClass.new
example.hello
example.world
example.crystal
example.macro