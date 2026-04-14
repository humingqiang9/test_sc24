// Trait Scala com métodos abstratos e concretos

trait ExemploTrait {
  // Métodos abstratos (devem ser implementados pelas classes que usam o trait)
  def nome: String
  def idade: Int
  def saudacao(): String

  // Método concreto com implementação padrão
  def anoNascimento(anoAtual: Int): Int = {
    anoAtual - idade
  }

  // Outro método concreto
  def descricao(): String = {
    s"Olá, meu nome é $nome e tenho $idade anos. $saudacao()"
  }

  // Método concreto que usa métodos abstratos
  def maiorDeIdade(): Boolean = {
    idade >= 18
  }
}
