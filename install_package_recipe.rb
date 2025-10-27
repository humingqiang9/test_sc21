# Chef Recipe to Install a Package
#
# This recipe installs a package using the package resource

# Install a common package (using 'git' as an example)
package 'git' do
  action :install
end

# Alternative example with explicit provider (uncomment to use)
# package 'git' do
#   provider :apt  # or :yum, :dnf, :homebrew depending on platform
#   action :install
# end

# You can also install multiple packages
%w[curl wget unzip].each do |pkg|
  package pkg do
    action :install
  end
end