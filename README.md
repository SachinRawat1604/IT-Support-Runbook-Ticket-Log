# IT-Support-Runbook-Ticket-Log

A practical, beginner-friendly **IT Operations & System Administration** toolkit demonstrating day-to-day server monitoring, automated backups, network diagnostics, end-user troubleshooting, and technical documentation across **Windows** and **Linux (Ubuntu)** environments.

---

## 🎯 Project Objectives
This repository simulates real-world Tier 1 / Tier 2 IT Support and Junior System Administrator workflows:
- **Operating Systems:** Windows 10/11 & Ubuntu Linux administration, package updates, and service management.
- **Networking & Connectivity:** LAN troubleshooting, IP addressing, DHCP lease renewal, DNS resolution (`nslookup`, `ipconfig`, `ip a`, `ping`).
- **System Monitoring & Maintenance:** Automated CPU, RAM, and disk usage checks, log rotation, and scheduled backups.
- **Hardware & User Support:** Shared network printer troubleshooting, new-hire workstation provisioning, and structured incident logging.
- **Operational Documentation:** Standardized runbooks (SOPs) and root-cause incident tracking.

---

## 📂 Repository Structure

```text
it-operations-toolkit/
├── README.md                  # Project overview, setup instructions, and skills summary
├── scripts/
│   ├── health_check.sh        # Monitors CPU, memory, disk utilization, and core services
│   ├── daily_backup.sh        # Automates compressed backups with timestamped logs
│   └── net_check.sh           # Verifies LAN IP, gateway reachability, DNS, and open ports
└── docs/
    ├── runbook.md             # Standard Operating Procedures (SOPs) for common IT issues
    └── support_tickets.csv    # Sample incident log documenting symptoms, root causes, and fixes