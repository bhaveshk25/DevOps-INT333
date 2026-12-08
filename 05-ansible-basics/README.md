# Unit V — Introduction to Ansible

## 1. What Is Ansible?

Ansible is an **agentless**, open-source automation tool (maintained by Red Hat) for configuration management, application deployment, and task orchestration. Unlike Puppet or Chef, Ansible does not install a persistent daemon on managed servers; instead, a **control node** connects over standard **SSH** (Linux/macOS) or **WinRM** (Windows), executes Python/PowerShell modules, and cleans up temporary scripts when finished.

---

## 2. Moving from Shell Scripts to Ansible

| Aspect | Ad-hoc Bash Scripts | Ansible Automation |
|---|---|---|
| Idempotency | Must be coded manually (`if [ ! -f ... ]`) | Built into modules (`apt`, `copy`, `service`) |
| Cross-OS portability | Fragile (`apt` vs `dnf` conditionals) | Abstracted via modules & facts (`ansible_os_family`) |
| Multi-host execution | Loops / manual `ssh` fan-out | Built-in parallel inventory targeting (`-f` forks) |
| Readability & auditing | Imperative commands | Structured, human-readable YAML |

---

## 3. Architecture & Core Components

- **Control Node:** Any Linux/macOS machine with Python and Ansible installed. (Windows hosts cannot act as native control nodes without WSL2.)
- **Managed Nodes:** Target servers listed in the inventory (only need Python and SSH/WinRM).
- **Inventory (`inventory.ini` / `hosts.yml`):** Defines target hosts, connection settings, and logical groups (`[webservers]`, `[databases]`).
- **Modules:** Reusable units of work (`ping`, `apt`, `dnf`, `copy`, `template`, `service`, `user`).
- **Plugins & `ansible.cfg`:** Customize connection behavior, privilege escalation (`become`), inventory sources, and output callbacks.

---

## 4. Installing Ansible

### macOS (Homebrew)
```bash
brew install ansible
ansible --version
```

### Ubuntu / Debian
```bash
sudo apt-get update
sudo apt-get install -y software-properties-common
sudo add-apt-repository --yes --update ppa:ansible/ansible
sudo apt-get install -y ansible
```

### Python `pipx` (Cross-Platform)
```bash
pipx install --include-deps ansible
```

---

## 5. Inventory & Ad-Hoc Commands

An INI inventory groups hosts and sets shared variables:

```ini
[webservers]
web1.lab.local ansible_host=192.168.56.11
web2.lab.local ansible_host=192.168.56.12

[webservers:vars]
ansible_user=vagrant
```

Common ad-hoc commands:

```bash
# Test SSH & Python availability across all hosts
ansible all -i inventory.ini -m ping

# Gather OS & hardware facts for one group
ansible webservers -i inventory.ini -m setup -a "filter=ansible_distribution*"

# Check uptime across all managed nodes
ansible all -i inventory.ini -a "uptime"

# Install curl with privilege escalation (-b / --become)
ansible webservers -i inventory.ini -b -m apt -a "name=curl state=present update_cache=yes"
```

---

## 6. Using Ansible with Vagrant

**Vagrant** automates spinning up local VirtualBox/VMware/Libvirt VMs from a single `Vagrantfile`, making it ideal for practicing multi-node Ansible topologies on one laptop:

```bash
vagrant up          # Boot VMs defined in Vagrantfile
vagrant status      # Check VM state
vagrant provision   # Re-run configured Ansible provisioner
vagrant destroy -f  # Tear down lab VMs
```
