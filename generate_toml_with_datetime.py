import toml
import datetime
import random
import string

# Gerar um datetime aleatório para simular tempo de configuração
random_datetime = datetime.datetime.now() - datetime.timedelta(days=random.randint(0, 365), 
                                                              hours=random.randint(0, 23), 
                                                              minutes=random.randint(0, 59))

# Criar um dicionário com dados de configuração contendo o datetime
config_data = {
    "configuracao": {
        "tempo_registro": random_datetime,
        "descricao": "Registro de configuração com datetime"
    }
}

# Gerar um nome de arquivo aleatório
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.toml'

# Salvar os dados em um arquivo TOML
with open(random_filename, 'w', encoding='utf-8') as f:
    toml.dump(config_data, f)

print(f"Arquivo TOML gerado: {random_filename}")
print(f"Datetime de configuração: {random_datetime}")