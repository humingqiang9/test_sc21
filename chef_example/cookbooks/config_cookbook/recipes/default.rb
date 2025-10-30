# Receita Chef para gerar arquivo de configuração com nome aleatório

# Gerar um nome aleatório para o arquivo de configuração
random_name = "config_#{rand(100000..999999)}.conf"

template "/tmp/#{random_name}" do
  source 'config.erb'
  variables(
    server_host: '192.168.1.100',
    server_port: 3000,
    debug: true,
    database_url: 'postgresql://user:pass@localhost/mydb',
    max_connections: 25,
    app_name: 'SampleApp',
    version: '2.1.0'
  )
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Exibir o nome do arquivo gerado
ruby_block 'show_random_filename' do
  block do
    puts "Arquivo de configuração gerado: /tmp/#{random_name}"
  end
  action :run
end