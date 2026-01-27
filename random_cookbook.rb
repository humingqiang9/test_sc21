#
# Cookbook Name:: install_package
# Recipe:: default
#
# Устанавливает пакет vim (пример)
#

package 'vim' do
  action :install
end
