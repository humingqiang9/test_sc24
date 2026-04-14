-- Tabela Lua com métodos usando metatables

-- Definindo a classe Pessoa
Pessoa = {}
Pessoa.__index = Pessoa

-- Construtor
function Pessoa:novo(nome, idade)
    local self = setmetatable({}, Pessoa)
    self.nome = nome
    self.idade = idade
    return self
end

-- Método para obter informações
function Pessoa:obterInformacoes()
    return string.format("Nome: %s, Idade: %d", self.nome, self.idade)
end

-- Método para fazer aniversário
function Pessoa:fazerAniversario()
    self.idade = self.idade + 1
    return string.format("%s fez %d anos!", self.nome, self.idade)
end

-- Método de saudação
function Pessoa:saudar()
    return string.format("Olá, meu nome é %s!", self.nome)
end

-- Criando instâncias
local pessoa1 = Pessoa:novo("Alice", 25)
local pessoa2 = Pessoa:novo("Bob", 30)

-- Testando os métodos
print(pessoa1:saudar())
print(pessoa1:obterInformacoes())
print(pessoa1:fazerAniversario())
print(pessoa1:obterInformacoes())

print("\n" .. pessoa2:saudar())
print(pessoa2:obterInformacoes())

-- Demonstrando o uso da metatable
print("\nMetatable de pessoa1:")
print(getmetatable(pessoa1) == Pessoa) -- true
