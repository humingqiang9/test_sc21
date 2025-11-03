# Chef Recipe for installing a package
#
# This recipe installs the curl package

# Install the curl package
package 'curl' do
  action :install
end

# Optional: You can specify a particular package manager if needed
# package 'curl' do
#   action :install
#   provider :apt # for Debian/Ubuntu systems
#   # provider :yum # for RHEL/CentOS systems
#   # provider :homebrew # for macOS systems
# end

# Log completion
log 'Package installation completed' do
  message 'The curl package has been installed successfully.'
  level :info
end