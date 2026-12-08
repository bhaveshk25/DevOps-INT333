# INT333 Practical 3: Basic Puppet Manifest
# Validate: puppet parser validate site_basics.pp
# Dry-run:  sudo puppet apply --noop site_basics.pp
# Apply:    sudo puppet apply site_basics.pp

group { 'devops':
  ensure => present,
}

user { 'devops_lab':
  ensure     => present,
  gid        => 'devops',
  managehome => true,
  shell      => '/bin/bash',
  require    => Group['devops'],
}

file { '/opt/int333-lab':
  ensure  => directory,
  owner   => 'devops_lab',
  group   => 'devops',
  mode    => '0755',
  require => User['devops_lab'],
}

file { '/opt/int333-lab/welcome.txt':
  ensure  => file,
  owner   => 'devops_lab',
  group   => 'devops',
  mode    => '0644',
  content => "Managed by Puppet on ${facts['networking']['fqdn']} (${facts['os']['name']})\n",
  require => File['/opt/int333-lab'],
}
