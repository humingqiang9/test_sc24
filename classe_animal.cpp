#include <iostream>
#include <string>

// Classe base
class Animal {
protected:
    std::string nome;
    int idade;

public:
    // Construtor
    Animal(const std::string& n, int id) : nome(n), idade(id) {}

    // Método virtual para exibir informações
    virtual void exibirInfo() const {
        std::cout << "Nome: " << nome << ", Idade: " << idade << std::endl;
    }

    // Método para fazer som
    virtual void emitirSom() const {
        std::cout << "Som genérico de animal" << std::endl;
    }
};

// Classe derivada
class Cachorro : public Animal {
private:
    std::string raca;

public:
    // Construtor
    Cachorro(const std::string& n, int id, const std::string& r) 
        : Animal(n, id), raca(r) {}

    // Sobrescreve o método exibirInfo
    void exibirInfo() const override {
        Animal::exibirInfo();
        std::cout << "Raça: " << raca << std::endl;
    }

    // Sobrescreve o método emitirSom
    void emitirSom() const override {
        std::cout << "Au au!" << std::endl;
    }
};

// Função principal
int main() {
    // Criando objeto da classe base
    Animal animalGenerico("Animal Genérico", 5);
    
    // Criando objeto da classe derivada
    Cachorro cachorro("Rex", 3, "Labrador");

    std::cout << "Informações do animal genérico:" << std::endl;
    animalGenerico.exibirInfo();
    animalGenerico.emitirSom();

    std::cout << "\nInformações do cachorro:" << std::endl;
    cachorro.exibirInfo();
    cachorro.emitirSom();

    return 0;
}