# INT333 — DevOps Advanced Configuration Management Syllabus

- **Course Code:** INT333
- **Credits:** 3 (L: 2 | T: 0 | P: 2)
- **Session:** 2026–27

---

## Course Units

### Unit I — Puppet Basics
- **Configuration Management:** Motivation, configuration drift, push vs. pull architectures.
- **Puppet Overview:** Declarative DSL, idempotency, core components.
- **Architecture:** Puppet Server (Manifests, Templates, Files, Certificate Authority), Puppet Client (Agent, Facter), installation, and isolated local development.

### Unit II — Advanced Puppet
- Resource declarations and dependency metaparameters.
- Package, file, and service lifecycle management.
- Reusable modules, parameterized classes, and custom Ruby functions.
- Master–Agent TLS communication, load-balanced web clusters, scaling Puppet Server, dynamic templates, and CLI (`puppet apply`, `puppet agent`, `puppet resource`).

### Unit III — Nagios Monitoring
- **Continuous Monitoring:** Role in DevOps feedback loops, alerting vs. metrics.
- **Nagios Architecture:** Nagios Core engine, active/passive checks, plugins, soft vs. hard states, `max_check_attempts`.
- **Installation:** Package managers (`apt`/`yum`) and compiling from source with prerequisites, Apache CGI integration, and CLI verification (`nagios -v`).
- **Operations:** Monitoring HTTP servers, deploying sample web apps, managing hosts/services, comments, notifications, and scheduled downtimes via the web console.

### Unit IV — Infrastructure as Code with Terraform
- **IaC Concepts:** Declarative vs. imperative provisioning, immutable infrastructure.
- **Terraform Workflow:** Architecture, providers, Write → Init → Plan → Apply → Destroy.
- **HCL & Multi-Cloud:** Resources, variables, outputs, implicit/explicit dependencies (`depends_on`), targeting AWS, Azure, and GCP.
- **State & Scale:** Local vs. remote state, state locking, reusable modules, workspaces, pairing Terraform with Ansible, security & secrets hygiene.

### Unit V — Introduction to Ansible
- **Agentless Automation:** How SSH/WinRM push automation works, replacing brittle shell scripts, Ansible in Red Hat / enterprise ecosystems.
- **Setup & Inventory:** Installing Ansible, `ansible.cfg`, static INI/YAML inventories, host groups, ad-hoc commands, and Vagrant integration for local multi-VM testing.

### Unit VI — Advanced Ansible
- **Playbooks & Roles:** YAML structure, `ansible-playbook`, handlers (`notify`/`listen`), `environment`, `vars`, `facts`, `vars_prompt`, `tags`, `block`/`rescue`/`always`.
- **End-to-End Delivery:** Structuring roles (`ansible-galaxy init`) and deploying applications to AWS EC2 instances.

---

## Prescribed Practicals

1. Install Oracle VirtualBox and import Puppet/Ansible learning VMs.
2. Install Puppet on a Linux VM and verify basic CLI operations.
3. Author and apply Puppet manifests for system resources.
4. Build and test a custom Puppet module locally.
5. Configure Puppet Server and Agent with certificate signing.
6. Use Facter facts and templates for environment-aware Puppet configs.
7. Install Nagios Core on Ubuntu/CentOS and monitor local host metrics.
8. Develop and integrate custom Bash or Python Nagios plugins.
9. Monitor Apache/Nginx availability, ports, and logs in Nagios.
10. Manage alerts, comments, and scheduled downtimes in the Nagios web UI.
11. Install Ansible, write an inventory, and run ad-hoc modules.
12. Write Ansible playbooks for package management and service setup.
13. Deploy a sample web application to AWS EC2 using Ansible.
14. Install Terraform and provision infrastructure using HCL configs.
15. Combine Terraform (provisioning) and Ansible (configuration) in one workflow.

---

## Recommended References

1. Ryan Russell-Yates, *Mastering Puppet 5*, Packt Publishing.
2. Jeff Geerling, *Ansible for DevOps: Server and Configuration Management for Humans*.
3. Wojciech Kocjan, *Learning Nagios*, Packt Publishing.
