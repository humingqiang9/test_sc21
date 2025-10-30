#!/usr/bin/env python3
"""
Script para simular o uso de template do Chef para gerar arquivos de configuração
com nomes aleatórios.
"""

import os
import random
import string
from datetime import datetime
from pathlib import Path


def generate_random_filename(prefix="config", extension="conf"):
    """Gera um nome de arquivo aleatório."""
    random_part = ''.join(random.choices(string.digits, k=6))
    return f"{prefix}_{random_part}.{extension}"


def render_template(template_content, **variables):
    """Renderiza um template substituindo variáveis."""
    content = template_content
    
    # Substitui as variáveis no template (simulando ERB do Ruby)
    replacements = {
        '<%= @server_host || \'localhost\' %>': variables.get('server_host', 'localhost'),
        '<%= @server_port || 8080 %>': str(variables.get('server_port', 8080)),
        '<%= @debug || false %>': str(variables.get('debug', False)).lower(),
        '<%= @database_url || \'sqlite:///default.db\' %>': variables.get('database_url', 'sqlite:///default.db'),
        '<%= @max_connections || 10 %>': str(variables.get('max_connections', 10)),
        '<%= @app_name || \'MyApp\' %>': variables.get('app_name', 'MyApp'),
        '<%= @version || \'1.0.0\' %>': variables.get('version', '1.0.0'),
        '<%= Time.now %>': datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    }
    
    for placeholder, value in replacements.items():
        content = content.replace(placeholder, str(value))
    
    return content


def main():
    # Conteúdo do template (equivalente ao config.erb)
    template_content = """# Arquivo de Configuração Gerado pelo Chef
# Criado em: <%= Time.now %>

[server_config]
host = <%= @server_host || 'localhost' %>
port = <%= @server_port || 8080 %>
debug = <%= @debug || false %>

[database_config]
database_url = <%= @database_url || 'sqlite:///default.db' %>
max_connections = <%= @max_connections || 10 %>

[app_settings]
app_name = <%= @app_name || 'MyApp' %>
version = <%= @version || '1.0.0' %>
"""
    
    # Variáveis para o template
    variables = {
        'server_host': '192.168.1.100',
        'server_port': 3000,
        'debug': True,
        'database_url': 'postgresql://user:pass@localhost/mydb',
        'max_connections': 25,
        'app_name': 'SampleApp',
        'version': '2.1.0'
    }
    
    # Gera o nome aleatório para o arquivo
    random_filename = generate_random_filename()
    
    # Renderiza o template com as variáveis
    rendered_content = render_template(template_content, **variables)
    
    # Salva o arquivo de configuração em /tmp
    config_path = Path('/tmp') / random_filename
    with open(config_path, 'w') as f:
        f.write(rendered_content)
    
    print(f"Arquivo de configuração gerado: {config_path}")
    print(f"Nome do arquivo: {random_filename}")
    
    # Exibe o conteúdo do arquivo gerado
    print("\nConteúdo do arquivo gerado:")
    print("-" * 40)
    print(rendered_content)


if __name__ == "__main__":
    main()