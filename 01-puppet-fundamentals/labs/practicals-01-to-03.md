# Practicals 1–3: Virtualization, Puppet Setup & Basic Manifests

## Practical 1 — Install Virtualization Platform & Import Lab VMs

**Objective:** Prepare an isolated virtualized environment using Oracle VirtualBox for Puppet and Ansible labs.

### Steps
1. Download and install **Oracle VirtualBox** (and VirtualBox Extension Pack if needed) for your host OS.
2. Verify hardware virtualization (`VT-x` / `AMD-V`) is enabled in system firmware if running x86_64 VMs (on Apple Silicon Macs, use ARM64 Linux images via UTM/Lima/Multipass or compatible builds).
3. Import the provided `.ova` / `.ovf` Puppet and Ansible lab appliances via **File → Import Appliance**, or create two clean Ubuntu Server VMs (`puppet-server` and `puppet-agent`).
4. Configure networking with a **Host-Only** or **Internal Network** adapter (plus NAT for package downloads) so VMs can reach each other by static IP.
5. Take a clean **Snapshot** (`fresh-install`) before modifying system files.

---

## Practical 2 — Install Puppet and Perform Initial Tasks

**Objective:** Install `puppet-agent` on a Linux VM and inspect resources using Puppet CLI.

### Steps
1. Update packages and add the Puppet apt/yum repository for your Linux distribution.
2. Install `puppet-agent` and export `/opt/puppetlabs/bin` to `PATH`.
3. Verify installation:
   ```bash
   puppet --version
   facter os.name os.release.full networking.ip
   ```
4. Inspect existing system resources with `puppet resource`:
   ```bash
   puppet resource package openssh-server
   puppet resource service ssh
   ```

---

## Practical 3 — Create and Apply Basic Puppet Manifests

**Objective:** Write and execute a standalone manifest managing a group, user, directory, file, and web package.

### Steps
1. Review [../examples/site_basics.pp](../examples/site_basics.pp).
2. Validate syntax before execution:
   ```bash
   puppet parser validate ../examples/site_basics.pp
   ```
3. Run a dry-run preview:
   ```bash
   sudo puppet apply --noop ../examples/site_basics.pp
   ```
4. Apply the manifest:
   ```bash
   sudo puppet apply ../examples/site_basics.pp
   ```
5. Re-run `sudo puppet apply ../examples/site_basics.pp` a second time to verify **idempotency** (zero resource changes on the second run).
6. Confirm the created file and user:
   ```bash
   id devops_lab
   cat /opt/int333-lab/welcome.txt
   ```
