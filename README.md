# Local Windows Security Auditing Tool

## 📌 Project Overview
As an IT Business Analyst and Security professional, I designed this lightweight PowerShell script to solve a common operational challenge: quickly auditing endpoint configuration baselines against corporate security policies. 

This automation tool bridges daily IT Support operations with Information Security governance by verifying key technical baselines tied directly to risk management frameworks.

## 🛡️ Security Framework Alignment
This script evaluates compliance across three core areas of the **CompTIA Security+** and **ISC2 Certified in Cybersecurity (CC)** blueprints:
*   **Identity & Access Management (IAM):** Inventories the local `Administrators` group to detect account sprawl and enforce the **Principle of Least Privilege**.
*   **Host Security:** Assesses active Windows Firewall profiles (Domain, Public, Private) to ensure network perimeter defenses are active.
*   **Patch Management & Vulnerability Mitigation:** Checks the local hotfix ledger to ensure recent security patches have been successfully applied to mitigate software vulnerabilities.

## 🚀 How It Works
The script utilizes native PowerShell cmdlets to securely query the operating system without requiring third-party software dependencies.

## 🛠️ Prerequisites & Execution
To execute this audit baseline tool, open a PowerShell terminal with administrative privileges and run:

```powershell
Set-ExecutionPolicy Bypass -Scope Process
.\security_audit.ps1

### Output Example:
```text
==============================================
  STARTING LOCAL WINDOWS SECURITY AUDIT     
==============================================
Timestamp: 07/02/2026 16:30:00

[*] Auditing Windows Firewall Profiles...
  [+] Domain Profile: ENABLED
  [+] Private Profile: ENABLED
  [+] Public Profile: ENABLED

[*] Auditing Local Administrator Accounts (Least Privilege Verify)...
  [-] Admin Account Found: COMPUTERNAME\Administrator (Local)
  [-] Admin Account Found: COMPUTERNAME\KSharma (Local)

[*] Checking Recent System Update History...
  [+] Patch KB5034122 was installed on 6/15/2026 00:00:00

==============================================
  AUDIT COMPLETED OBTAINING LOCAL BASELINES   
==============================================
