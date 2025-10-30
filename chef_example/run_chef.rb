#!/usr/bin/env ruby

# Script para executar o Chef localmente e gerar o arquivo de configuração com nome aleatório

require 'tmpdir'
require 'fileutils'

# Criar estrutura de diretórios temporários para o Chef
chef_dir = Dir.mktmpdir('chef_temp')
puts "Diretório temporário do Chef: #{chef_dir}"

begin
  # Copiar os arquivos do cookbook para o diretório temporário
  FileUtils.cp_r('/workspace/chef_example/cookbooks', chef_dir)
  
  # Criar arquivo de configuração do Chef
  config_file = File.join(chef_dir, 'client.rb')
  File.open(config_file, 'w') do |f|
    f.puts "cookbook_path ['#{File.join(chef_dir, 'cookbooks')}']"
    f.puts "node_path '#{File.join(chef_dir, 'nodes')}'"
    f.puts "file_cache_path '#{File.join(chef_dir, 'cache')}'"
    f.puts "verbose_logging false"
    f.puts "log_level :info"
  end
  
  # Criar diretório de nós
  FileUtils.mkdir_p(File.join(chef_dir, 'nodes'))
  
  # Criar arquivo de nó com informações básicas
  node_file = File.join(chef_dir, 'nodes', 'default.json')
  File.open(node_file, 'w') do |f|
    f.puts JSON.generate({
      'run_list' => ['recipe[config_cookbook::default]']
    })
  end

  # Executar o Chef
  system("chef-client", "-z", "-c", config_file, "-j", node_file, exception: true)
  
rescue => e
  puts "Erro ao executar o Chef: #{e.message}"
ensure
  # Limpar o diretório temporário
  FileUtils.rm_rf(chef_dir)
end