# IT Support Toolkit
# Windows Service Diagnostics Utility

Write-Host "`n=== CRITICAL SERVICES ===" -ForegroundColor Cyan

$services = @(
    "Spooler",
    "wuauserv",
    "BITS",
    "Dnscache",
    "Dhcp",
    "EventLog",
    "Winmgmt",
    "LanmanWorkstation",
    "LanmanServer",
    "W32Time"
)

Get-Service -Name $services -ErrorAction SilentlyContinue |
    Format-Table Name, DisplayName, Status, StartType -AutoSize

Write-Host "`n=== STOPPED AUTOMATIC SERVICES ===" -ForegroundColor Cyan

Get-Service |
    Where-Object {
        $_.StartType -eq "Automatic" -and
        $_.Status -eq "Stopped"
    } |
    Format-Table Name, DisplayName, Status -AutoSize

Write-Host "`n=== SERVICE SUMMARY ===" -ForegroundColor Cyan

Get-Service |
    Group-Object Status |
    Select-Object Name, Count |
    Format-Table -AutoSize
