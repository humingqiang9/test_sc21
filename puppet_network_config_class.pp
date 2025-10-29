# Puppet class for network configuration
class puppet_network_config {
  # Define network interface parameters
  $interface_name = 'eth0'
  $ip_address = '192.168.1.100'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Install network tools if needed
  package { 'network-manager':
    ensure => installed,
  }

  # Manage networking service
  service { 'networking':
    ensure => running,
    enable => true,
  }

  # Set DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.epp'),
    require => Package['net-tools'],
  }
}

# Alternative implementation for different OS families
class puppet_network_config (
  String $interface_name = 'eth0',
  String $ip_address = '192.168.1.100',
  String $netmask = '255.255.255.0',
  String $gateway = '192.168.1.1',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4'],
  String $network_os = $facts['os']['family'],
) {
  if $network_os == 'RedHat' {
    # Configuration for RedHat-based systems
    file { "/etc/sysconfig/network-scripts/ifcfg-${interface_name}":
      ensure  => file,
      content => "TYPE=Ethernet
BOOTPROTO=static
NAME=${interface_name}
DEVICE=${interface_name}
ONBOOT=yes
IPADDR=${ip_address}
NETMASK=${netmask}
GATEWAY=${gateway}
DNS1=${dns_servers[0]}
DNS2=${dns_servers[1]}
",
      require => Package['network-scripts'],
      notify  => Exec['restart-network'],
    }

    exec { 'restart-network':
      command     => '/sbin/service network restart',
      refreshonly => true,
    }
  } elsif $network_os == 'Debian' {
    # Configuration for Debian-based systems
    file { "/etc/network/interfaces.d/${interface_name}":
      ensure  => file,
      content => "auto ${interface_name}
iface ${interface_name} inet static
    address ${ip_address}
    netmask ${netmask}
    gateway ${gateway}
    dns-nameservers ${join($dns_servers, ' ')}
",
      require => Package['net-tools'],
      notify  => Exec['restart-networking'],
    }

    exec { 'restart-networking':
      command     => '/bin/systemctl restart networking',
      refreshonly => true,
    }
  }

  # Install required packages
  package { ['net-tools', 'iproute2']:
    ensure => installed,
  }
}