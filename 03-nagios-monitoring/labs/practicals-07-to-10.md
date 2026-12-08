# Practicals 7–10: Nagios Core, Custom Plugins & Web Monitoring

## Practical 7 — Install & Configure Nagios Core

**Objective:** Install Nagios Core on Ubuntu/CentOS and verify localhost monitoring.

### Steps
1. Install Nagios Core and Nagios Plugins (via package manager or source build as documented in [../README.md](../README.md)).
2. Create the `nagiosadmin` web password with `htpasswd`.
3. Validate configuration:
   ```bash
   sudo /usr/local/nagios/bin/nagios -v /usr/local/nagios/etc/nagios.cfg
   ```
4. Start and enable `nagios` and `apache2`/`httpd`, then log in at `http://<vm-ip>/nagios/`.
5. Confirm default `localhost` checks (CPU Load, Current Users, Disk Space, SSH) transition to `OK`.

---

## Practical 8 — Create & Integrate a Custom Nagios Plugin

**Objective:** Write a custom Bash plugin returning proper Nagios status codes and performance data, and wire it into a Nagios command and service definition.

### Steps
1. Inspect [../examples/check_disk_custom.sh](../examples/check_disk_custom.sh).
2. Copy the script into Nagios's plugin directory and make it executable:
   ```bash
   sudo cp ../examples/check_disk_custom.sh /usr/local/nagios/libexec/check_disk_custom.sh
   sudo chmod 755 /usr/local/nagios/libexec/check_disk_custom.sh
   ```
3. Test the plugin manually from the shell:
   ```bash
   /usr/local/nagios/libexec/check_disk_custom.sh -p / -w 75 -c 90
   echo "Exit code: $?"
   ```
4. Register a `command` object in `commands.cfg` pointing to `$USER1$/check_disk_custom.sh -p $ARG1$ -w $ARG2$ -c $ARG3$` and reference it in a `service` block.
5. Run `nagios -v` and reload Nagios.

---

## Practical 9 — Monitor a Web Server & Sample Web Application

**Objective:** Deploy a sample web application on Apache or Nginx and monitor HTTP status, ports, and logs via Nagios.

### Steps
1. Start a local Nginx/Apache web server serving a sample health page on port `80`.
2. Copy [../examples/webserver.cfg](../examples/webserver.cfg) into `/usr/local/nagios/etc/objects/webserver.cfg` (adjusting `address` to your web server IP) and include it in `nagios.cfg` via `cfg_file=`.
3. Validate (`nagios -v`) and restart Nagios.
4. Simulate an outage by stopping Nginx (`sudo systemctl stop nginx`) and observe the service move from **SOFT** retries into a **HARD CRITICAL** state.
5. Restart Nginx and verify automatic recovery back to `OK`.

---

## Practical 10 — Manage Hosts & Services via the Nagios Web UI

**Objective:** Practice operational workflows in the Nagios web console.

### Steps
1. Open **Services** in the left navigation pane and select the monitored web server HTTP check.
2. Add an operator **Comment** documenting the test window.
3. Schedule a 15-minute **Downtime** window (`Schedule downtime for this service`) and verify the downtime icon appears.
4. During a simulated alert, test **Acknowledge this service problem** and inspect **Event Log** / **Notifications** history.
