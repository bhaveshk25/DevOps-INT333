# DevOps — INT333 (Advanced Configuration Management)

Hands-on study notes, configuration examples, and practical lab guides for **INT333: DevOps Advanced Configuration Management**.

This repository covers infrastructure automation, continuous monitoring, declarative provisioning, and agentless deployment across **Puppet**, **Nagios**, **Terraform**, and **Ansible**.

---

## Learning Objectives (Course Outcomes)

| Code | Outcome |
|---|---|
| CO1 | Explain configuration management models and Puppet core architecture. |
| CO2 | Author manifests, modules, templates, and dynamic Puppet configurations. |
| CO3 | Install, configure, and extend Nagios Core for host and service monitoring. |
| CO4 | Provision and manage infrastructure declaratively with Terraform. |
| CO5 | Configure Ansible control nodes, inventories, and ad-hoc automation. |
| CO6 | Build structured Ansible playbooks and roles for multi-tier and cloud deployments. |

---

## Repository Map

```text
DevOps-INT333/
├── README.md
├── .gitignore
├── docs/
│   └── syllabus.md
├── 01-puppet-fundamentals/
│   ├── README.md
│   ├── labs/practicals-01-to-03.md
│   └── examples/site_basics.pp
├── 02-puppet-advanced/
│   ├── README.md
│   ├── labs/practicals-04-to-06.md
│   └── examples/webserver_module/
├── 03-nagios-monitoring/
│   ├── README.md
│   ├── labs/practicals-07-to-10.md
│   └── examples/
├── 04-terraform-iac/
│   ├── README.md
│   ├── labs/practicals-14-to-15.md
│   └── examples/
├── 05-ansible-basics/
│   ├── README.md
│   ├── labs/practical-11.md
│   └── examples/
└── 06-ansible-advanced/
    ├── README.md
    ├── labs/practicals-12-to-13.md
    └── examples/
```

---

## Module Guide

| Unit | Topic | Guide | Practicals |
|---|---|---|---|
| I | Puppet Fundamentals | [01-puppet-fundamentals](01-puppet-fundamentals/README.md) | [Practicals 1–3](01-puppet-fundamentals/labs/practicals-01-to-03.md) |
| II | Advanced Puppet | [02-puppet-advanced](02-puppet-advanced/README.md) | [Practicals 4–6](02-puppet-advanced/labs/practicals-04-to-06.md) |
| III | Nagios Continuous Monitoring | [03-nagios-monitoring](03-nagios-monitoring/README.md) | [Practicals 7–10](03-nagios-monitoring/labs/practicals-07-to-10.md) |
| IV | Infrastructure as Code with Terraform | [04-terraform-iac](04-terraform-iac/README.md) | [Practicals 14–15](04-terraform-iac/labs/practicals-14-to-15.md) |
| V | Ansible Basics & Inventories | [05-ansible-basics](05-ansible-basics/README.md) | [Practical 11](05-ansible-basics/labs/practical-11.md) |
| VI | Advanced Ansible & AWS Deployment | [06-ansible-advanced](06-ansible-advanced/README.md) | [Practicals 12–13](06-ansible-advanced/labs/practicals-12-to-13.md) |

Full curriculum details and reference texts are in [docs/syllabus.md](docs/syllabus.md).

---

## Practical Experiments Index

1. **Virtualization & Lab VMs** — Set up VirtualBox and import Puppet/Ansible learning VMs.
2. **Puppet Setup** — Install Puppet and verify agent/apply workflows.
3. **Puppet Manifests** — Manage files, packages, users, and services declaratively.
4. **Puppet Modules** — Build and deploy reusable custom modules.
5. **Puppet Server & Agent** — Configure TLS certificate signing and catalog runs.
6. **Dynamic Puppet Configs** — Combine Facter facts and EPP/ERB templates.
7. **Nagios Core Setup** — Install Nagios on Linux and configure initial host/service checks.
8. **Custom Nagios Plugins** — Write Bash/Python monitoring checks with standard exit codes.
9. **Web Server Monitoring** — Monitor Nginx/Apache processes, HTTP endpoints, and logs.
10. **Nagios Web UI Operations** — Manage acknowledgements, comments, and scheduled downtimes.
11. **Ansible Setup & Ad-Hoc Runs** — Build inventories and execute parallel ad-hoc modules.
12. **Ansible Playbooks** — Automate package installation and daemon configuration.
13. **AWS EC2 App Deployment** — Provision and deploy a web application via Ansible.
14. **Terraform Provisioning** — Write HCL configurations and inspect plan/state workflows.
15. **Terraform + Ansible Pipeline** — Provision cloud nodes with Terraform and configure them with Ansible.

---

## Lab & Security Practices

- Run destructive system-configuration labs inside VMs, containers, or isolated sandboxes.
- Always preview changes (`puppet apply --noop`, `terraform plan`, `ansible-playbook --check`) before applying.
- Never commit `.pem` keys, AWS access keys, `.tfstate` files, or plaintext passwords.
- Tear down cloud infrastructure (`terraform destroy`) immediately after completing lab verification.
