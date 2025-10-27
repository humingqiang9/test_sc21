# Chef Recipe to Install a Package
#
# This recipe demonstrates how to install a package using Chef

# Install the curl package
package 'curl' do
  action :install
end

# Example of installing multiple packages
%w[wget git vim].each do |pkg|
  package pkg do
    action :install
  end
end

# Alternative syntax for installing a package
# package 'nginx' do
#   action [:install]
# end