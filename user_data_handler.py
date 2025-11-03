import json
import random
import string
import os


def save_user_data(user_data, directory="./user_data/"):
    """
    Manipula um dicionário com dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_data (dict): Dicionário contendo os dados do usuário
        directory (str): Diretório onde o arquivo será salvo (padrão: './user_data/')
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    # Garante que o diretório existe
    os.makedirs(directory, exist_ok=True)
    
    # Gera um nome de arquivo aleatório
    random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.json'
    filepath = os.path.join(directory, random_filename)
    
    # Salva o dicionário em formato JSON no arquivo
    with open(filepath, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=4)
    
    return filepath


def load_user_data(filepath):
    """
    Carrega dados de usuário de um arquivo JSON.
    
    Args:
        filepath (str): Caminho do arquivo a ser carregado
    
    Returns:
        dict: Dicionário com os dados do usuário
    """
    with open(filepath, 'r', encoding='utf-8') as file:
        return json.load(file)


def add_user_field(user_data, field_name, field_value):
    """
    Adiciona ou atualiza um campo no dicionário de dados do usuário.
    
    Args:
        user_data (dict): Dicionário contendo os dados do usuário
        field_name (str): Nome do campo a ser adicionado/atualizado
        field_value: Valor do campo
    
    Returns:
        dict: Dicionário atualizado com o novo campo
    """
    user_data[field_name] = field_value
    return user_data


def remove_user_field(user_data, field_name):
    """
    Remove um campo do dicionário de dados do usuário.
    
    Args:
        user_data (dict): Dicionário contendo os dados do usuário
        field_name (str): Nome do campo a ser removido
    
    Returns:
        dict: Dicionário atualizado sem o campo removido
    """
    if field_name in user_data:
        del user_data[field_name]
    return user_data


# Exemplo de uso
if __name__ == "__main__":
    # Dados de exemplo do usuário
    user_info = {
        "nome": "João Silva",
        "idade": 30,
        "email": "joao.silva@example.com",
        "cidade": "São Paulo"
    }
    
    print("Dados do usuário antes de salvar:")
    print(user_info)
    
    # Salva os dados em um arquivo com nome aleatório
    saved_file = save_user_data(user_info)
    print(f"\nDados salvos no arquivo: {saved_file}")
    
    # Carrega os dados do arquivo
    loaded_data = load_user_data(saved_file)
    print("\nDados carregados do arquivo:")
    print(loaded_data)
    
    # Adiciona um novo campo
    updated_user = add_user_field(user_info, "profissao", "Engenheiro")
    print("\nDados do usuário com novo campo:")
    print(updated_user)
    
    # Salva os dados atualizados
    new_saved_file = save_user_data(updated_user)
    print(f"\nDados atualizados salvos no arquivo: {new_saved_file}")
    
    # Remove um campo
    final_user = remove_user_field(updated_user, "cidade")
    print("\nDados do usuário após remover campo 'cidade':")
    print(final_user)
    
    # Salva os dados finais
    final_saved_file = save_user_data(final_user)
    print(f"\nDados finais salvos no arquivo: {final_saved_file}")