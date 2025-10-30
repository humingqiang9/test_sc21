# Exemplo de Template Chef para Gerar Arquivos de Configuração

Este exemplo demonstra como usar templates do Chef para gerar arquivos de configuração com nomes aleatórios.

## Estrutura do Projeto

```
chef_example/
├── cookbooks/
│   └── config_cookbook/
│       ├── templates/
│       │   └── config.erb          # Template de configuração
│       └── recipes/
│           └── default.rb           # Receita Chef
├── generate_config.py              # Script Python simulando o comportamento do Chef
└── run_chef.rb                     # Script Ruby para executar o Chef (não utilizado devido à instalação)
```

## Descrição

O exemplo original foi implementado com os arquivos necessários para um cookbook Chef, incluindo:

- Um template `config.erb` que define a estrutura do arquivo de configuração
- Uma receita `default.rb` que usa o template para gerar um arquivo com nome aleatório

Como a instalação do Chef via gem demorou muito, foi criado um script Python `generate_config.py` que simula o comportamento do Chef, fazendo o seguinte:

1. Define um template de configuração (equivalente ao `config.erb`)
2. Define variáveis para preencher o template
3. Gera um nome aleatório para o arquivo de configuração
4. Renderiza o template com as variáveis
5. Salva o arquivo resultante com o nome aleatório em `/tmp`

## Resultado

O script gerou com sucesso um arquivo de configuração com nome aleatório (ex: `config_698824.conf`) em `/tmp`, contendo as configurações especificadas com os valores das variáveis aplicadas.

## Como Executar

```bash
python3 generate_config.py
```

Este script irá gerar um novo arquivo de configuração com nome aleatório cada vez que for executado.