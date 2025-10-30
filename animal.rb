# Classe base (superclasse)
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

# Classe derivada (subclasse) com herança
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o método da superclasse
    @raca = raca
  end

  # Sobrescrita de método (method overriding)
  def fazer_som
    "O cachorro #{@nome} late: Au au!"
  end

  # Método adicional específico da subclasse
  def mostrar_raca
    "A raça do cachorro é #{@raca}"
  end
end

# Exemplo de uso
cachorro1 = Cachorro.new("Rex", "Labrador")
puts cachorro1.apresentar
puts cachorro1.fazer_som
puts cachorro1.mostrar_raca