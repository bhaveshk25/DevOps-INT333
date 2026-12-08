# Unit III — Nagios Continuous Monitoring

## 1. Continuous Monitoring Concepts

Configuration management ensures systems start in the right state; **continuous monitoring** detects runtime failures—service crashes, disk exhaustion, high CPU load, expired TLS certificates, or unreachable endpoints—before users report an outage.

Benefits:
- Early detection and automated alerting (email, Slack, webhooks).
- Historical uptime and SLA reporting.
- Rapid root-cause triage through host/service dependency mapping.

---

## 2. Nagios Core Architecture & Plugins

Nagios Core runs a central scheduling daemon that executes **plugins**—standalone scripts or compiled binaries (such as `check_http`, `check_ssh`, `check_ping`, `check_nrpe`) that inspect a target and return a numeric exit status:

| Exit Code | Status | Meaning |
|---|---|---|
| `0` | `OK` | Check succeeded within normal thresholds |
| `1` | `WARNING` | Threshold breached; attention needed soon |
| `2` | `CRITICAL` | Service down or critical threshold exceeded |
| `3` | `UNKNOWN` | Invalid arguments or plugin failure |

### Soft vs. Hard States

To reduce false-positive alert fatigue during brief network blips, Nagios uses retry logic:

- **Soft State:** A check fails for the first time (`attempt 1` of `max_check_attempts`). Nagios retries at `retry_interval` without sending notifications yet.
- **Hard State:** The check fails `max_check_attempts` times consecutively (e.g., 3/3). Nagios transitions to a **HARD** non-OK state and triggers contact notifications or event handlers.

---

## 3. Installing Nagios Core

### Option A: Package Manager (Quick Setup on Ubuntu/Debian)

```bash
sudo apt-get update
sudo apt-get install -y nagios4 nagios-plugins-contrib nagios-nrpe-plugin
sudo a2enmod authz_groupfile auth_digest cgi
sudo systemctl restart apache2 nagios4
```

### Option B: Compiling from Source (Latest Nagios Core)

1. Install build prerequisites:
   ```bash
   sudo apt-get install -y autoconf gcc libc6 make wget unzip apache2 php libapache2-mod-php libgd-dev openssl libssl-dev
   ```
2. Create the `nagios` user and `nagcmd` group (shared with Apache for external commands):
   ```bash
   sudo useradd nagios
   sudo groupadd nagcmd
   sudo usermod -a -G nagcmd nagios
   sudo usermod -a -G nagcmd www-data
   ```
3. Download, configure, compile, and install Nagios Core + Apache config:
   ```bash
   ./configure --with-httpd-conf=/etc/apache2/sites-enabled
   make all
   sudo make install-groups-users
   sudo make install
   sudo make install-daemoninit
   sudo make install-commandmode
   sudo make install-config
   sudo make install-webconf
   ```
4. Create the web UI login (`nagiosadmin`) and install `nagios-plugins`:
   ```bash
   sudo htpasswd -c /usr/local/nagios/etc/htpasswd.users nagiosadmin
   sudo a2enmod rewrite cgi
   sudo systemctl restart apache2
   ```

---

## 4. Configuration Verification & CLI Tools

Always validate Nagios object definitions before restarting the daemon:

```bash
# Pre-flight configuration check
sudo /usr/local/nagios/bin/nagios -v /usr/local/nagios/etc/nagios.cfg

# Run a plugin directly from CLI to test arguments
/usr/local/nagios/libexec/check_http -H localhost -p 80
```

---

## 5. Web Interface Operations

Access the console at `http://<server-ip>/nagios/` using the `nagiosadmin` account:

- **Hosts / Services Views:** Inspect current `OK`, `WARNING`, `CRITICAL`, and `PENDING` states.
- **Acknowledgements:** Mark an active incident as acknowledged so teammates know it is being investigated and repeated alerts pause.
- **Comments:** Attach operator notes to a host or service directly from the detail page.
- **Scheduled Downtime:** Suppress notifications during planned maintenance windows.
