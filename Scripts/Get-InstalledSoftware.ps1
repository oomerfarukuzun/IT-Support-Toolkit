# IT Support Toolkit
# Installed Software Inventory Utility

Write-Host "`n=== INSTALLED SOFTWARE ===" -ForegroundColor Cyan

$registryPaths = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*",
    "HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*",
    "HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*"
)

$software = Get-ItemProperty -Path $registryPaths -ErrorAction SilentlyContinue |
    Where-Object { $_.DisplayName } |
    Select-Object DisplayName, DisplayVersion, Publisher, InstallDate |
    Sort-Object DisplayName -Unique

$software | Format-Table -AutoSize

Write-Host "`n=== SOFTWARE SUMMARY ===" -ForegroundColor Cyan

Write-Host "Total installed applications: $($software.Count)"
