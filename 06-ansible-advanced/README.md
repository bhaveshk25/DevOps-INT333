# Unit VI — Advanced Ansible & Cloud Deployment

## 1. Playbooks & Structure

An **Ansible Playbook** is a YAML document containing one or more **plays**. Each play maps a target host group (`hosts`) to an ordered list of `tasks`, optional `vars`, and `handlers`.

```bash
# Syntax check & dry-run before applying
ansible-playbook --syntax-check nginx-deploy.yml
ansible-playbook -i inventory.ini --check --diff nginx-deploy.yml

# Execute playbook
ansible-playbook -i inventory.ini nginx-deploy.yml
```

---

## 2. Handlers, Variables, Facts & Prompts

- **Handlers:** Special tasks triggered only when a task reports `changed` and references them via `notify:`. Handlers run once at the end of a play (ideal for `systemctl reload nginx`).
- **Variables (`vars` / `group_vars` / `host_vars`):** Parameterize ports, packages, and environment names.
- **Facts (`ansible_facts`):** Automatically discovered host metadata (`ansible_facts['distribution']`, `ansible_facts['default_ipv4']['address']`). Disable with `gather_facts: false` for speed when unused.
- **`vars_prompt`:** Interactively prompt an operator for non-persisted inputs (e.g., deployment tag or confirmation) at playbook launch.
- **`environment:`** Inject environment variables (`HTTP_PROXY`, `APP_ENV`, `PATH`) on a play, block, or individual task.

---

## 3. Tags & Blocks (`block` / `rescue` / `always`)

- **Tags:** Run or skip specific slices of a large playbook:
  ```bash
  ansible-playbook nginx-deploy.yml --tags "deploy,config"
  ansible-playbook nginx-deploy.yml --skip-tags "packages"
  ```
- **Blocks:** Group related tasks to share `become`/`when`/`tags` attributes and provide structured error handling:
  - `block:` — Primary tasks to attempt.
  - `rescue:` — Fallback/rollback tasks executed if any task in `block` fails.
  - `always:` — Cleanup or notification tasks guaranteed to run regardless of success or failure.

---

## 4. Reusable Roles (`ansible-galaxy init`)

Roles split large playbooks into standardized, shareable directory trees:

```text
roles/webapp/
├── defaults/main.yml   # Lowest-precedence overridable defaults
├── vars/main.yml       # Higher-precedence role variables
├── tasks/main.yml      # Main task sequence
├── handlers/main.yml   # Service reload/restart handlers
├── templates/          # Jinja2 (.j2) templates
├── files/              # Static files
└── meta/main.yml       # Author & role dependencies
```

---

## 5. Application Deployment on AWS EC2

Typical Ansible workflow for deploying to AWS EC2:
1. Ensure SSH key permissions are strict (`chmod 400 my-key.pem`).
2. Target EC2 public IP(s) in a static inventory or dynamic AWS EC2 plugin (`amazon.aws.aws_ec2`).
3. Use `ansible.builtin.apt` / `dnf` to install Nginx/runtime dependencies, `ansible.builtin.template` to render application configs/HTML, and handlers to reload the web server cleanly.
4. Verify HTTP `200 OK` from the control node with `ansible.builtin.uri`.
