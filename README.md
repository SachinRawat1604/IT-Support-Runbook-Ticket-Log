# IT-Support-Runbook-Ticket-Log

A practical **IT Operations & Technical Support** repository demonstrating day-to-day system administration, cross-platform health monitoring, automated backups, network diagnostics, end-user troubleshooting, and operational documentation across **Windows** and **Linux (Ubuntu)** environments.

---

## 🎯 Skills Demonstrated

This project simulates real-world Tier 1 / Tier 2 IT Support and Junior System Administrator workflows:
- **Operating Systems:** Windows 10/11 & Ubuntu Linux administration, OS updates, and service management.
- **Networking & Connectivity:** LAN diagnostics, IPv4 addressing, DHCP lease troubleshooting, and DNS resolution (`ipconfig`, `ip a`, `ping`, `nslookup`, `Resolve-DnsName`).
- **System Monitoring & Maintenance:** Automated CPU, RAM, and disk utilization checks, log cleanup, and scheduled compressed backups.
- **Hardware & User Support:** Shared network printer troubleshooting, new-hire workstation setup, and root-cause ticket documentation.

---
## 📸 Terminal Output Screenshots
### Windows PowerShell Execution (`net_check.ps1`, `health_check.ps1`, `daily_backup.ps1`)
![Windows PowerShell Toolkit Output](assets/windows_scripts_demo.png)

## 📂 Repository Structure

```text
IT-Support-Runbook-Ticket-Log/
├── README.md                        # Project overview, usage instructions, and skills covered
├── scripts/
│   ├── linux/
│   │   ├── health_check.sh          # Checks CPU load, RAM, disk space, and SSH service status
│   │   ├── daily_backup.sh          # Creates dated .tar.gz backups with execution logs
│   │   └── net_check.sh             # Tests local IP, gateway reachability, internet, and DNS
│   └── windows/
│       ├── health_check.ps1         # Checks CPU, RAM, C: drive space, and Print Spooler status
│       ├── daily_backup.ps1         # Creates dated .zip backups with execution logs
│       └── net_check.ps1            # Tests IPv4 config, gateway, external ping, and DNS
└── docs/
    ├── runbook.md                   # Standard Operating Procedures (SOPs) for common IT incidents
    └── support_tickets.csv          # Incident log detailing symptoms, root causes, and fixes