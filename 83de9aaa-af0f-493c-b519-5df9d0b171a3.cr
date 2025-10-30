# Crystal macro that generates methods

macro define_methods(*names)
  {% for name in names %}
    def {{name.id}}
      puts "Hello from method {{name.id}}!"
    end
  {% endfor %}
end

class ExampleClass
  define_methods(greet, say_hello, introduce, welcome)
end

e = ExampleClass.new
e.greet
e.say_hello
e.introduce
e.welcome
