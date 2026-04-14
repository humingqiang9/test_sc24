# Template Chef para gerar arquivos de configuração com nome aleatório
# Este recipe usa o recurso 'template' do Chef para criar arquivos de configuração

# Define uma variável com nome aleatório para o arquivo de configuração
random_filename = "#{SecureRandom.hex(8)}_config.conf"

# Cria o arquivo de configuração usando o template
template "/etc/myapp/#{random_filename}" do
  source 'myapp_config.erb'
  owner 'root'
  group 'root'
  mode '0644'
  variables(
    :app_name => node['myapp']['name'] || 'myapp',
    :port => node['myapp']['port'] || 8080,
    :log_level => node['myapp']['log_level'] || 'info',
    :max_connections => node['myapp']['max_connections'] || 100
  )
  action :create
end

# Alternativa: usar cookbook_file com nome aleatório
cookbook_file "/etc/myapp/#{random_filename}" do
  source 'files/default/myapp_config.conf'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
  not_if { ::File.exist?("/etc/myapp/#{random_filename}") }
end
