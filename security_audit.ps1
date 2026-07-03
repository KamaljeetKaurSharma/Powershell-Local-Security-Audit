<#
.SYNOPSIS
    Local Windows Security Configuration Audit Script.
.DESCRIPTION
    This script audits a local Windows system for key security baselines, 
    including firewall status, Windows Update status, and an inventory of Local Administrators 
    to verify compliance with the Principle of Least Privilege.
.AUTHOR
    Kamaljeet Sharma, MS in Information Security
#>

Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "  STARTING LOCAL WINDOWS SECURITY AUDIT     " -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "Timestamp: $(Get-Date)" -ForegroundColor Gray
Write-Host ""

# 1. Audit Firewall Status
Write-Host "[*] Auditing Windows Firewall Profiles..." -ForegroundColor Yellow
$FirewallProfiles = Get-NetFirewallProfile | Select-Object Name, Enabled
foreach ($Profile in $FirewallProfiles) {
    if ($Profile.Enabled -eq $true) {
        Write-Host "  [+] $($Profile.Name) Profile: ENABLED" -ForegroundColor Green
    } else {
        Write-Host "  [-] $($Profile.Name) Profile: DISABLED (Risk Identified)" -ForegroundColor Red
    }
}
Write-Host ""

# 2. Audit Local Administrators (Identity & Access Management Baseline)
Write-Host "[*] Auditing Local Administrator Accounts (Least Privilege Verify)..." -ForegroundColor Yellow
try {
    $AdminGroup = Get-LocalGroupMember -Group "Administrators"
    foreach ($Member in $AdminGroup) {
        Write-Host "  [-] Admin Account Found: $($Member.Name) ($($Member.PrincipalSource))" -ForegroundColor DarkYellow
    }
} catch {
    Write-Host "  [!] Error retrieving local administrators. Please run script as Administrator." -ForegroundColor Red
}
Write-Host ""

# 3. Check Windows Update Status (Patch Management)
Write-Host "[*] Checking Recent System Update History..." -ForegroundColor Yellow
$RecentUpdates = Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 3
if ($RecentUpdates) {
    foreach ($Update in $RecentUpdates) {
        Write-Host "  [+] Patch $($Update.HotFixID) was installed on $($Update.InstalledOn)" -ForegroundColor Green
    }
} else {
    Write-Host "  [-] No recent patch history found via hotfix query." -ForegroundColor Red
}

Write-Host ""
Write-Host "==============================================" -ForegroundColor Cyan
Write-Host "  AUDIT COMPLETED OBTAINING LOCAL BASELINES   " -ForegroundColor Cyan
Write-Host "==============================================" -ForegroundColor Cyan
