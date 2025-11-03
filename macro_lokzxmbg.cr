# Macro para gerar métodos dinamicamente
module MethodGenerator
  macro define_methods(*names)
    {% for name in names %}
      def {{name.id}}
        puts "Método {{name.id}} foi chamado!"
        return "Resultado de {{name.id}}"
      end
    {% end %}  
  end
end

# Exemplo de uso do macro
class Exemplo
  include MethodGenerator
  define_methods :ola, :mundo, :crystal, :macro
end

# Testando os métodos gerados
ex = Exemplo.new
ex.ola
ex.mundo
ex.crystal
ex.macro