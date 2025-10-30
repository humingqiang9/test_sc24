# Puppet class for network configuration
class puppet_network_config {
  # Define network interface configuration parameters
  $interface = $facts['networking']['primary']
  $ipaddress = $facts['networking']['ip']
  $netmask = $facts['networking']['netmask']
  $gateway = $facts['networking']['default_gateway']

  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['network-manager'],
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.epp'),
    mode    => '0644',
  }

  # Optional: Configure firewall rules
  firewall { '100 allow http':
    dport => 80,
    proto => tcp,
    action => accept,
  }

  firewall { '101 allow https':
    dport => 443,
    proto => tcp,
    action => accept,
  }

  # Configure hostname
  file { '/etc/hostname':
    ensure  => file,
    content => "${facts['networking']['hostname']}\n",
    mode    => '0644',
  }
}

# Alternative implementation using network module
class puppet_network_config_alt {
  # Using the puppetlabs-network module (requires puppet module install puppetlabs-network)
  network::interface { 'eth0':
    ipaddress => '192.168.1.10',
    netmask   => '255.255.255.0',
    gateway   => '192.168.1.1',
    dns1      => '8.8.8.8',
    dns2      => '8.8.4.4',
  }
}