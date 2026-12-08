# Parameterized Puppet class managing Nginx across Debian/RedHat families
class webserver (
  String $app_env      = 'development',
  String $doc_root     = '/var/www/html',
  String $package_name = 'nginx',
  String $service_name = 'nginx',
) {
  package { $package_name:
    ensure => installed,
  }

  file { $doc_root:
    ensure  => directory,
    owner   => 'root',
    group   => 'root',
    mode    => '0755',
    require => Package[$package_name],
  }

  file { "${doc_root}/index.html":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('webserver/index.html.epp', {
      'app_env' => $app_env,
    }),
    require => File[$doc_root],
    notify  => Service[$service_name],
  }

  service { $service_name:
    ensure    => running,
    enable    => true,
    subscribe => File["${doc_root}/index.html"],
  }
}
