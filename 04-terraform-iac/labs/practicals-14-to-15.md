# Practicals 14–15: Terraform Provisioning & End-to-End Automation

## Practical 14 — Install & Configure Terraform

**Objective:** Install Terraform, practice the core workflow safely with the `local` provider, and review an AWS EC2 starter configuration.

### Part A: Installation & Local Verification
1. Install Terraform using Homebrew (`brew tap hashicorp/tap && brew install hashicorp/tap/terraform` on macOS) or the official package repository on Linux.
2. Check the version:
   ```bash
   terraform version
   ```
3. Navigate to [../examples/local-demo](../examples/local-demo/main.tf) and run the full lifecycle without needing cloud credentials:
   ```bash
   cd ../examples/local-demo
   terraform init
   terraform fmt -check
   terraform validate
   terraform plan
   terraform apply -auto-approve
   terraform output
   cat generated-inventory.txt
   terraform destroy -auto-approve
   ```

### Part B: AWS EC2 Starter Review
1. Inspect [../examples/aws-ec2-starter/main.tf](../examples/aws-ec2-starter/main.tf), [variables.tf](../examples/aws-ec2-starter/variables.tf), and [outputs.tf](../examples/aws-ec2-starter/outputs.tf).
2. Configure AWS credentials in your shell (`aws configure` or `AWS_PROFILE`) and supply an existing EC2 key pair name via `-var="key_name=my-key"`.
3. Run `terraform init && terraform plan`, verify only a single `t3.micro` (or `t2.micro`) instance and security group are planned, apply, and **run `terraform destroy` immediately after verification**.

---

## Practical 15 — Terraform + Ansible End-to-End Automation

**Objective:** Provision cloud infrastructure with Terraform and configure the running server with Ansible.

### Workflow Steps
1. **Provision:** Run `terraform apply` inside `examples/aws-ec2-starter` (passing your EC2 key pair name).
2. **Export Target IP:** Read the generated public IP:
   ```bash
   terraform output -raw instance_public_ip
   ```
3. **Update Ansible Inventory:** Place the output IP into an Ansible inventory under `[webservers]` with `ansible_user=ubuntu` and `ansible_ssh_private_key_file=~/.ssh/your-key.pem`.
4. **Verify Connectivity:**
   ```bash
   ansible webservers -i inventory.ini -m ping
   ```
5. **Configure & Deploy:** Run your Nginx/webapp playbook (see [../../06-ansible-advanced/examples/nginx-deploy.yml](../../06-ansible-advanced/examples/nginx-deploy.yml)).
6. **Verify HTTP Response:** `curl http://<instance_public_ip>`.
7. **Clean Up:** Run `terraform destroy` to avoid ongoing AWS charges.
