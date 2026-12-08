# Unit IV — Infrastructure as Code with Terraform

## 1. Infrastructure as Code (IaC) Principles

Infrastructure as Code replaces click-ops console setup with declarative, version-controlled definitions. With IaC, compute, networking, DNS, and security policies are:
- **Reproducible:** Spin up identical dev, staging, and production environments.
- **Reviewable:** Infrastructure changes go through Git pull requests before applying.
- **Auditable:** Every resource change is tracked in version control and state history.

---

## 2. Terraform Architecture & Core Workflow

```text
  .tf Files (HCL) ──▶ [ terraform init ] ──▶ Downloads Providers & Modules
                               │
                               ▼
                      [ terraform plan ] ──▶ Compares HCL vs. State & Cloud API
                               │
                               ▼
                      [ terraform apply ] ──▶ Creates / Updates / Replaces Resources
                               │
                               ▼
                     [ terraform destroy ] ──▶ Tears Down Managed Resources
```

- **Terraform Core:** Parses HCL configs, builds the resource dependency graph, and diffs desired state against `terraform.tfstate`.
- **Providers:** Plugins communicating with cloud/service APIs (`hashicorp/aws`, `hashicorp/azurerm`, `hashicorp/google`, `hashicorp/local`).

### Multi-Cloud Provider Configuration

| Cloud | Provider Source | Authentication Mechanism |
|---|---|---|
| AWS | `hashicorp/aws` | AWS CLI profile, `AWS_ACCESS_KEY_ID` / `AWS_SECRET_ACCESS_KEY`, or IAM role |
| Azure | `hashicorp/azurerm` | `az login`, Service Principal, or Managed Identity |
| GCP | `hashicorp/google` | `gcloud auth application-default login` or service account credentials |

---

## 3. Essential Terraform CLI Commands

| Command | Description |
|---|---|
| `terraform version` | Print Terraform CLI and provider versions |
| `terraform init` | Initialize working directory and download provider plugins |
| `terraform fmt -recursive` | Format `.tf` files to canonical HCL style |
| `terraform validate` | Check syntax and internal variable/type consistency |
| `terraform plan -out=tfplan` | Preview changes and save an execution plan |
| `terraform apply tfplan` | Execute a saved plan cleanly |
| `terraform state list` | List resources currently tracked in state |
| `terraform output` | Print declared output values |
| `terraform destroy` | Remove all resources managed by the current state |

---

## 4. Resources, Dependencies, State, Modules & Workspaces

- **Implicit Dependencies:** Referencing `aws_security_group.web.id` inside `aws_instance` tells Terraform to create the security group before the instance.
- **Explicit Dependencies:** `depends_on = [...]` handles hidden ordering requirements not expressed via attribute references.
- **Terraform State (`terraform.tfstate`):** Maps HCL resource blocks to real cloud resource IDs. For teams, store state remotely (e.g., S3 + DynamoDB locking, GCS, or HCP Terraform) rather than in Git.
- **Modules:** Reusable directories of `.tf` files (`module "vpc" { source = "./modules/vpc" }`) that encapsulate standard architecture patterns.
- **Workspaces:** Maintain separate state files for the same configuration (`terraform workspace new staging`, `terraform workspace select prod`).

---

## 5. Combining Terraform with Ansible

Terraform excels at **day-0 provisioning** (VPCs, subnets, security groups, EC2 instances); Ansible excels at **day-1/day-2 configuration** (OS hardening, packages, deploying app releases).

Common integration pattern:
1. Terraform provisions VMs and outputs their public IPs (or generates an `inventory.ini` via `local_file`).
2. Ansible targets those newly created IPs to install software and deploy the application.

---

## 6. Security & Best Practices

- Never hardcode cloud access keys or passwords in `.tf` files; use environment variables, IAM roles, or secret managers.
- Pin provider version constraints (`~> 5.0`) in `required_providers`.
- Always inspect `terraform plan` carefully for unexpected `destroy` / `replace` (`-/+`) actions.
- Exclude `*.tfstate*` and `.terraform/` in `.gitignore`.
