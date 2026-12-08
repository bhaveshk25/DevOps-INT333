# Unit I — Puppet Fundamentals

## 1. Why Configuration Management?

Manual server setup does not scale: engineers forget flags, packages diverge over time (**configuration drift**), and rebuilding a failed node becomes guesswork. Configuration management (CM) treats server configuration as versioned, repeatable code so every node converges toward a known **desired state**.

### Push vs. Pull Models

| Dimension | Pull Model (e.g., Puppet Agent, Chef) | Push Model (e.g., Ansible) |
|---|---|---|
| Initiator | Managed node polls the central server | Control node pushes over SSH/WinRM |
| Agent required? | Yes (runs periodically, e.g., every 30 min) | No (agentless) |
| Drift remediation | Automatic on next scheduled agent check-in | Requires scheduled runner or manual trigger |
| Network setup | Nodes only need outbound access to Server (port 8140) | Control node needs inbound SSH/WinRM access to targets |

---

## 2. What Is Puppet?

Puppet is a declarative configuration management platform using a Ruby-inspired Domain Specific Language (DSL). Rather than scripting *how* to change a server step by step, you declare *what* state resources should be in, and Puppet's Resource Abstraction Layer (RAL) enforces **idempotency**—applying the same manifest multiple times produces the exact same end state without unintended side effects.

---

## 3. Puppet Architecture & Core Components

```text
+--------------------------------------------------+
|                  Puppet Server                   |
|  - Manifests (.pp) & Modules                     |
|  - Templates (.epp / .erb) & Static Files        |
|  - Built-in Certificate Authority (CA)           |
+------------------------+-------------------------+
                         ^
        TLS (8140):      |  1. Facts + Catalog Request
        Mutual Cert Auth |  2. Compiled Catalog
                         v
+--------------------------------------------------+
|              Managed Node (Agent)                |
|  - Facter (gathers OS, IP, CPU, memory facts)    |
|  - Puppet Agent (applies catalog via RAL)        |
|  - Report generation back to Puppet Server       |
+--------------------------------------------------+
```

- **Puppet Server (Master):** Compiles node-specific catalogs from manifests, Hiera data, and node facts.
- **Puppet Agent:** Background daemon on managed nodes that periodically checks in, sends facts, fetches its compiled catalog, and applies changes locally.
- **Manifests (`.pp`):** Source files written in Puppet DSL describing desired resources (`package`, `file`, `service`, `user`, `exec`).
- **Catalog:** A JSON/graph representation of all resources and dependency relationships compiled specifically for one host.
- **Facter:** System-profiling tool that exposes node attributes (`os.family`, `networking.ip`, `memory.system.total`) as variables inside manifests.
- **Certificate Authority (CA):** Issues and signs X.509 certificates so agents and servers verify identity before exchanging catalogs.
- **Templates & Files:** Static configuration files (`puppet:///modules/...`) or parameterized templates rendered dynamically per node.

---

## 4. Installing Puppet (Ubuntu / Debian & RHEL / CentOS)

### Ubuntu 22.04 / 24.04 (Puppet 8 Platform Repo)

```bash
wget https://apt.puppet.com/puppet8-release-jammy.deb
sudo dpkg -i puppet8-release-jammy.deb
sudo apt-get update
sudo apt-get install -y puppet-agent
```

Add Puppet binaries to your shell `PATH`:

```bash
export PATH=/opt/puppetlabs/bin:$PATH
puppet --version
facter --version
```

### RHEL / Rocky / CentOS

```bash
sudo rpm -Uvh https://yum.puppet.com/puppet8-release-el-9.noarch.rpm
sudo dnf install -y puppet-agent
/opt/puppetlabs/bin/puppet --version
```

---

## 5. Essential CLI Commands & Isolated Testing

| Command | Purpose |
|---|---|
| `puppet --version` | Print installed Puppet version |
| `facter os` | Inspect OS facts collected by Facter |
| `puppet resource user` | Query current local users in Puppet DSL format |
| `puppet parser validate site.pp` | Check manifest syntax without changing anything |
| `puppet apply --noop site.pp` | Dry-run a manifest locally (`--noop` = no changes) |
| `sudo puppet apply site.pp` | Apply a standalone manifest locally (masterless mode) |
| `sudo puppet agent --test` | Trigger an immediate catalog run against Puppet Server |

Developing in **masterless / isolated mode** (`puppet apply` inside a VM or container) lets you validate syntax and resource behavior locally before committing to a central Puppet Server.

---

## Review Questions

1. How does idempotency prevent errors when a manifest runs repeatedly?
2. Compare pull-based configuration management with push-based tools.
3. What role does Facter play before catalog compilation?
4. Why is `puppet apply --noop` useful before running changes on a server?
