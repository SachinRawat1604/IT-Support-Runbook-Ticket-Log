# IT Operations & Support Runbook

Standard Operating Procedures (SOPs) for day-to-day system administration, network troubleshooting, hardware/printer support, and routine maintenance across Windows and Linux environments.

---

## SOP-01: User Reports "No Internet" or Slow Network
**Scope:** Windows & Linux workstations, LAN, DHCP, DNS  
**Steps:**
1. **Check Physical/Wi-Fi Link:** Verify Ethernet cable link lights or Wi-Fi connection status.
2. **Verify IP Configuration:**
   - **Windows:** Run `ipconfig /all`
   - **Linux:** Run `ip a`
   - Confirm the device has a valid LAN IP (e.g., `192.168.1.x`) and not an APIPA address (`169.254.x.x`), which indicates a DHCP failure.
3. **Renew DHCP Lease (if needed):**
   - **Windows:** `ipconfig /release && ipconfig /renew`
   - **Linux:** `sudo dhclient -r && sudo dhclient`
4. **Test Connectivity & DNS:**
   - Ping default gateway (router): `ping 192.168.1.1`
   - Ping external IP: `ping 8.8.8.8` (If this works, internet routing is active.)
   - Test DNS resolution: `nslookup google.com` (If this fails, flush DNS via `ipconfig /flushdns` on Windows or `sudo resolvectl flush-caches` on Linux.)
5. **Escalate:** If gateway ping fails for multiple users, inspect switch port status and router uptime.

---

## SOP-02: Network Printer Not Printing / Stuck Print Queue
**Scope:** Shared office printers, Windows print spooler  
**Steps:**
1. **Check Hardware:** Confirm printer power, paper tray, toner levels, and error lights on the printer panel.
2. **Check Network Reachability:** Ping the printer's static IP address (`ping 192.168.1.50`).
3. **Restart Print Spooler (Windows):**
   - Open Command Prompt as Administrator and run:
     ```cmd
     net stop spooler
     del /Q /F /S "%systemroot%\System32\Spool\Printers\*.*"
     net start spooler
     ```
4. **Test Print:** Send a test page from **Control Panel > Devices and Printers** and confirm output with the user.

---

## SOP-03: Server / Workstation High Disk Usage Alert (>85%)
**Scope:** Ubuntu Linux & Windows systems  
**Steps:**
1. **Identify Disk Usage:**
   - **Linux:** Run `df -h` to check partition usage and `du -sh /var/log/* | sort -hr | head -n 10` to find large log directories.
   - **Windows:** Run Disk Cleanup (`cleanmgr`) or inspect `C:\Temp` and `C:\Windows\Temp`.
2. **Safe Cleanup:**
   - Rotate or compress old system logs (`sudo journalctl --vacuum-time=7d` on Linux).
   - Clear package cache (`sudo apt clean` on Ubuntu).
3. **Verify & Document:** Confirm disk usage drops below 75% and log the root cause in `support_tickets.csv`.

---

## SOP-04: New Employee Workstation & Access Onboarding
**Scope:** OS setup, standard software installation, network & printer access  
**Checklist:**
1. Install and update OS (Windows 11 or Ubuntu LTS) with latest security patches.
2. Create standard user account (non-admin for daily work) and enforce password policy.
3. Configure hostname, static/reserved DHCP IP, and verify LAN/Wi-Fi connectivity.
4. Install standard office suite, browser, VPN client, and endpoint antivirus.
5. Map shared network drives and default office printer.
6. Record asset tag, serial number, and assigned IP in the IT asset register.

---

## SOP-05: Routine Weekly Maintenance & Backup Verification
**Scope:** Linux servers and shared operational files  
**Steps:**
1. Run system updates (`sudo apt update && sudo apt upgrade -y` on Ubuntu; Windows Update check on Windows).
2. Verify automated backup script (`daily_backup.sh`) completed without errors in `/var/log/backup.log`.
3. Perform a test file restore once per month to verify backup integrity.
4. Review CPU, RAM, and service uptime (`systemctl status ssh`, `top` / `htop`).