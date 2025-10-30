# Classe base
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "Algum som genérico"
  end

  def apresentar
    "Olá, eu sou #{@nome}"
  end
end

# Classe derivada que herda de Animal
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o construtor da classe pai
    @raca = raca
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "Au au!"
  end

  # Método adicional específico da classe Cachorro
  def detalhes
    "#{apresentar} e sou da raça #{@raca}"
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex", "Labrador")
puts cachorro.apresentar      # Método herdado
puts cachorro.fazer_som       # Método sobrescrito
puts cachorro.detalhes        # Método específico da classe derivada