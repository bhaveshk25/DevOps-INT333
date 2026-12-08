# Practicals 4–6: Puppet Modules, Master–Agent CA & Dynamic Templates

## Practical 4 — Custom Puppet Module Creation & Deployment

**Objective:** Package a web server configuration inside a reusable Puppet module and apply it locally.

### Steps
1. Inspect the module layout in [../examples/webserver_module](../examples/webserver_module/manifests/init.pp).
2. Copy or symlink `webserver_module` as `webserver` inside Puppet's module path (`/etc/puppetlabs/code/environments/production/modules/webserver`) or test directly with `--modulepath`:
   ```bash
   # Place module under a modules/ folder named 'webserver'
   mkdir -p /tmp/puppet-modules
   cp -r ../examples/webserver_module /tmp/puppet-modules/webserver
   sudo puppet apply --modulepath=/tmp/puppet-modules -e "class { 'webserver': app_env => 'staging' }"
   ```
3. Verify the web service is running and serving the rendered page:
   ```bash
   curl -s http://localhost
   ```

---

## Practical 5 — Puppet Server & Agent Certificate Exchange

**Objective:** Establish trusted TLS communication between a Puppet Server VM and a Puppet Agent VM.

### Steps
1. Ensure both VMs have matching `/etc/hosts` entries for `puppetserver.lab.local` and `puppetagent.lab.local`.
2. On the **Server VM**, install `puppetserver`, configure JVM memory (e.g., `-Xms1g -Xmx1g` for lab VMs), and start the service:
   ```bash
   sudo systemctl enable --now puppetserver
   ```
3. On the **Agent VM**, set `server = puppetserver.lab.local` in `/etc/puppetlabs/puppet/puppet.conf` under `[agent]`.
4. Request a certificate from the agent:
   ```bash
   sudo /opt/puppetlabs/bin/puppet agent --test
   ```
5. Approve the CSR on the server:
   ```bash
   sudo /opt/puppetlabs/bin/puppetserver ca list
   sudo /opt/puppetlabs/bin/puppetserver ca sign --certname puppetagent.lab.local
   ```
6. Re-run `sudo /opt/puppetlabs/bin/puppet agent --test` on the agent and confirm a clean catalog run (`Applied catalog in ... seconds`).

---

## Practical 6 — Dynamic Resource Management with Facter & EPP Templates

**Objective:** Adapt configuration output dynamically per host OS, IP address, and CPU count.

### Steps
1. Review [../examples/webserver_module/templates/index.html.epp](../examples/webserver_module/templates/index.html.epp).
2. Note how the template reads `$facts['networking']['hostname']`, `$facts['os']['name']`, and `$facts['networking']['ip']` alongside the `$app_env` class parameter.
3. Apply the module with different parameter overrides (`app_env => 'production'` vs `'development'`) and verify the rendered HTML updates and notifies the web service if needed.
