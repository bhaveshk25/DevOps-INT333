# Practicals 12–13: Ansible Playbooks, Roles & AWS Deployment

## Practical 12 — Write & Execute Ansible Playbooks

**Objective:** Automate package installation, Jinja2 template rendering, and service reloads using a structured role and playbook.

### Steps
1. Inspect [../examples/nginx-deploy.yml](../examples/nginx-deploy.yml) and the `webapp` role under [../examples/roles/webapp](../examples/roles/webapp/tasks/main.yml).
2. Validate syntax and preview changes:
   ```bash
   cd ../examples
   ansible-playbook --syntax-check nginx-deploy.yml
   ansible-playbook -i ../../05-ansible-basics/examples/inventory.ini --limit webservers --check --diff nginx-deploy.yml
   ```
3. Run the playbook against your target web VMs:
   ```bash
   ansible-playbook -i ../../05-ansible-basics/examples/inventory.ini --limit webservers nginx-deploy.yml
   ```
4. Re-run the same command and observe `changed=0` (idempotent execution).
5. Test selective execution with tags:
   ```bash
   ansible-playbook -i ../../05-ansible-basics/examples/inventory.ini --limit webservers nginx-deploy.yml --tags config
   ```

---

## Practical 13 — Deploy a Sample Web Application on AWS EC2

**Objective:** Provision an Ubuntu EC2 instance (using AWS Console or Terraform from Unit IV) and deploy the sample web app with Ansible.

### Steps
1. Launch an Ubuntu EC2 instance (`t3.micro`) with security group ports `22` (SSH from your IP) and `80` (HTTP) open.
2. Restrict SSH key permissions on your Mac:
   ```bash
   chmod 400 ~/.ssh/your-aws-key.pem
   ```
3. Create an `aws_hosts.ini` file (do not commit `.pem` paths or private IPs if sensitive):
   ```ini
   [aws_web]
   ec2-node ansible_host=<EC2_PUBLIC_IP> ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/your-aws-key.pem
   ```
4. Verify SSH + Python connectivity:
   ```bash
   ansible aws_web -i aws_hosts.ini -m ping
   ```
5. Deploy using `nginx-deploy.yml` overriding `target_hosts`:
   ```bash
   ansible-playbook -i aws_hosts.ini nginx-deploy.yml -e "target_hosts=aws_web app_env=aws-lab"
   ```
6. Open `http://<EC2_PUBLIC_IP>` in your browser (or `curl http://<EC2_PUBLIC_IP>`) to confirm the live deployment.
7. Terminate the EC2 instance when finished so you do not incur unexpected AWS charges.
