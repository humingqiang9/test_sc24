# Macro em Crystal para gerar métodos automaticamente

# Define uma macro que gera métodos getter e setter para cada propriedade listada
macro generate_methods(*properties)
  {% for prop in properties %}
    # Getter para {{ prop }}
    def {{ prop.id }}
      @{{ prop.id }}
    end

    # Setter para {{ prop }}
    def {{ prop.id }}=(value)
      @{{ prop.id }} = value
    end
  {% end %}
end

# Define uma macro que cria métodos de saudação personalizados
macro create_greetings(*names)
  {% for name in names %}
    def {{ "greet_" + name.stringify.gsub("-", "_").id }}
      puts "Olá, {{ name }}! Bem-vindo ao Crystal!"
    end
  {% end %}
end

# Classe de exemplo usando as macros
class Pessoa
  # Inicializa as variáveis de instância
  def initialize(@nome : String = "", @idade : Int32 = 0, @cidade : String = "")
  end

  # Gera getters e setters para nome, idade e cidade
  generate_methods(nome, idade, cidade)

  # Gera métodos de saudação
  create_greetings(maria, joao, ana)
end

# Demonstração do uso
puts "=== Demonstração das Macros em Crystal ==="
puts ""

pessoa = Pessoa.new
pessoa.nome = "Carlos"
pessoa.idade = 30
pessoa.cidade = "São Paulo"

puts "Nome: #{pessoa.nome}"
puts "Idade: #{pessoa.idade}"
puts "Cidade: #{pessoa.cidade}"
puts ""

pessoa.greet_maria
pessoa.greet_joao
pessoa.greet_ana
