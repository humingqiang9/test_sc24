# Classe base (pai)
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "O animal faz um som"
  end

  def apresentar
    "Olá, sou #{@nome}"
  end
end

# Classe derivada (filha) que herda de Animal
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o construtor da classe pai
    @raca = raca
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "O cachorro late: Au au!"
  end

  # Método adicional específico da classe Cachorro
  def mostrar_raca
    "Sou um #{@raca}"
  end
end

# Exemplo de uso
puts "=== Exemplo de Herança e Sobrescrita em Ruby ==="
puts

# Criando uma instância de Animal
animal_generico = Animal.new("Bicho")
puts animal_generico.apresentar
puts animal_generico.fazer_som
puts

# Criando uma instância de Cachorro
meu_cachorro = Cachorro.new("Rex", "Pastor Alemão")
puts meu_cachorro.apresentar
puts meu_cachorro.fazer_som  # Este método foi sobrescrito
puts meu_cachorro.mostrar_raca