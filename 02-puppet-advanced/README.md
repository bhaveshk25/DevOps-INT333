# Unit II — Advanced Puppet

## 1. Resource Ordering & Dependencies

Puppet resources are declarative—written order in a file does not guarantee execution order unless relationships are specified:

- `require` / `before`: Enforce ordering (`Package['nginx']` installed before `File['/etc/nginx/nginx.conf']`).
- `notify` / `subscribe`: Enforce ordering **and** trigger a service refresh when a config file changes.
- Chaining arrows: `Package['nginx'] -> File['/etc/nginx/nginx.conf'] ~> Service['nginx']`.

---

## 2. Classes, Modules, and Parameterized Design

- **Class:** A named block of Puppet resources (`class webserver { ... }`) evaluated once per node.
- **Parameterized Class:** Accepts typed parameters (`String $port = '80'`) so the same logic adapts across environments.
- **Module:** A self-contained directory packaged under Puppet's `modulepath` (typically `/etc/puppetlabs/code/environments/production/modules/`):

```text
webserver/
├── manifests/
│   ├── init.pp          # class webserver
│   └── config.pp        # class webserver::config
├── templates/
│   └── index.html.epp   # Embedded Puppet template
├── files/               # Static assets served via puppet:///modules/webserver/...
└── lib/
    └── puppet/functions/ # Custom Ruby functions
```

---

## 3. Dynamic Configuration with Facter & Templates

Puppet supports **EPP** (Embedded Puppet) and **ERB** templates to inject Facter facts and class parameters into configuration files:

```puppet
file { '/var/www/html/index.html':
  ensure  => file,
  content => epp('webserver/index.html.epp', {
    'app_env' => $app_env,
    'port'    => $port,
  }),
}
```

Common Facter 4 lookups:
- `$facts['os']['family']` (`Debian`, `RedHat`)
- `$facts['networking']['ip']`
- `$facts['processors']['count']`

---

## 4. Extending Puppet with Custom Functions

When built-in functions (`stdlib`, `epp`, `regsubst`) aren't enough, Puppet 4+ supports namespaced Ruby functions in `lib/puppet/functions/<module>/<name>.rb`:

```ruby
# lib/puppet/functions/webserver/format_banner.rb
Puppet::Functions.create_function(:'webserver::format_banner') do
  dispatch :format_banner do
    param 'String', :env_name
  end

  def format_banner(env_name)
    "[INT333 - #{env_name.upcase}]"
  end
end
```

---

## 5. Master–Agent Communication & Certificate Exchange

1. Configure `/etc/hosts` or DNS so the agent resolves `puppet` (or the server's FQDN).
2. In `/etc/puppetlabs/puppet/puppet.conf` on the agent:
   ```ini
   [agent]
   server = puppetserver.lab.local
   environment = production
   ```
3. Run `sudo puppet agent --test` on the agent to generate a keypair and send a **Certificate Signing Request (CSR)**.
4. On Puppet Server, list and sign the pending CSR:
   ```bash
   sudo /opt/puppetlabs/bin/puppetserver ca list
   sudo /opt/puppetlabs/bin/puppetserver ca sign --certname agent1.lab.local
   ```
5. Re-run `sudo puppet agent --test` on the agent to fetch and apply its compiled catalog.

---

## 6. Load-Balanced Clusters & Scaling Puppet

- **Managing Web Clusters:** Use a common `webserver` profile class across backend nodes plus a `loadbalancer` class (e.g., HAProxy/Nginx upstream pool) populated via PuppetDB exported resources or Hiera node lists.
- **Scaling Puppet Server:**
  - Tune JRuby instances (`max-active-instances`) and JVM heap in `/etc/sysconfig/puppetserver` or `/etc/default/puppetserver`.
  - Offload compilation across multiple Puppet Server nodes behind a TCP load balancer (port `8140`) while keeping a single designated CA server.
  - Use **PuppetDB** to store catalogs, facts, and reports for fast node queries.
