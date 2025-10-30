import toml
import datetime
import random
import string

# Gerar um nome aleatório para o arquivo
def generate_random_filename():
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.toml'

# Criar um dicionário com um valor datetime
config_data = {
    'config': {
        'timestamp': datetime.datetime.now()
    }
}

# Gerar nome aleatório para o arquivo
filename = generate_random_filename()

# Escrever os dados no arquivo TOML
with open(filename, 'w') as f:
    toml.dump(config_data, f)

print(f'Arquivo TOML criado com nome: {filename}')
print(f'Conteúdo do arquivo:\n{toml.dumps(config_data)}')