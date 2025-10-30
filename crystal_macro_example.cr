# Macro para gerar métodos em Crystal
macro define_methods(*names)
  {% for name in names %}
    def {{name.id}}
      puts "Método {{name.id}} foi chamado!"
    end
  {% end %}
end

class Exemplo
  define_methods hello, world, crystal, macro
end

# Testando os métodos gerados
ex = Exemplo.new
ex.hello
ex.world
ex.crystal
ex.macro