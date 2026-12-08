# Practical 11: Install Ansible, Configure Inventory & Run Ad-Hoc Commands

**Objective:** Install Ansible on the control node, organize managed hosts in an inventory file, and verify remote execution with ad-hoc modules.

### Steps

1. Install Ansible on your control machine (macOS via `brew install ansible`, or Ubuntu via `apt`) and verify:
   ```bash
   ansible --version
   ```
2. If practicing locally with VirtualBox VMs, launch the 2-node topology using [../examples/Vagrantfile](../examples/Vagrantfile):
   ```bash
   cd ../examples
   vagrant up
   ```
   *(Or replace the IP addresses in [../examples/inventory.ini](../examples/inventory.ini) with your existing lab VMs / localhost.)*
3. Inspect the inventory graph:
   ```bash
   ansible-inventory -i inventory.ini --graph
   ```
4. Run connectivity and system-inspection ad-hoc commands:
   ```bash
   ansible all -i inventory.ini -m ping
   ansible all -i inventory.ini -a "uname -a"
   ansible webservers -i inventory.ini -b -m service -a "name=ssh state=started"
   ```
5. Verify localhost execution without needing remote VMs:
   ```bash
   ansible local -i inventory.ini -m ping
   ansible local -i inventory.ini -m setup -a "filter=ansible_os_family"
   ```
