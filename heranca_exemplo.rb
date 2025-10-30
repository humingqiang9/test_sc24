# Classe base (pai)
class Veiculo
  def initialize(marca, modelo)
    @marca = marca
    @modelo = modelo
  end

  def descricao
    "Este é um veículo #{@marca} #{@modelo}"
  end

  def tipo_combustivel
    "Combustível padrão: gasolina"
  end
end

# Classe derivada (filha) que herda de Veiculo
class Carro < Veiculo
  def initialize(marca, modelo, portas)
    super(marca, modelo)  # Chama o construtor da classe pai
    @portas = portas
  end

  # Sobrescrita do método tipo_combustivel
  def tipo_combustivel
    "Este carro #{@marca} #{@modelo} pode usar gasolina ou etanol"
  end

  # Método adicional específico da classe Carro
  def mostrar_portas
    "Este carro tem #{@portas} portas"
  end
end

# Exemplo de uso
puts "=== Exemplo de Herança e Sobrescrita em Ruby ==="
puts

# Criando uma instância de Veiculo
meu_veiculo = Veiculo.new("Generic", "Modelo X")
puts meu_veiculo.descricao
puts meu_veiculo.tipo_combustivel
puts

# Criando uma instância de Carro
meu_carro = Carro.new("Fiat", "Uno", 2)
puts meu_carro.descricao
puts meu_carro.tipo_combustivel  # Este método foi sobrescrito
puts meu_carro.mostrar_portas