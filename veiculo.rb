# Classe base (superclasse)
class Veiculo
  def initialize(marca, modelo)
    @marca = marca
    @modelo = modelo
  end

  def descricao
    "Veículo: #{@marca} #{@modelo}"
  end

  def tipo_combustivel
    "Tipo de combustível: variado"
  end
end

# Classe derivada (subclasse) com herança
class Carro < Veiculo
  def initialize(marca, modelo, portas)
    super(marca, modelo)  # Chama o método da superclasse
    @portas = portas
  end

  # Sobrescrita de método (method overriding)
  def descricao
    "Carro: #{@marca} #{@modelo} com #{@portas} portas"
  end

  # Método adicional específico da subclasse
  def tipo_carroceria
    "Tipo de carroceria: fechada"
  end
end

# Exemplo de uso
carro1 = Carro.new("Fiat", "Uno", 4)
puts carro1.descricao
puts carro1.tipo_combustivel
puts carro1.tipo_carroceria