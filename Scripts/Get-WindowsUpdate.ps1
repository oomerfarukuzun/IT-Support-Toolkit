# IT Support Toolkit
# Windows Update Diagnostics Utility

Write-Host "`n=== RECENT WINDOWS UPDATES ===" -ForegroundColor Cyan

Get-HotFix |
    Sort-Object InstalledOn -Descending |
    Select-Object -First 15 HotFixID, Description, InstalledOn |
    Format-Table -AutoSize

Write-Host "`n=== UPDATE SERVICES ===" -ForegroundColor Cyan

Get-Service -Name wuauserv, BITS, UsoSvc, CryptSvc -ErrorAction SilentlyContinue |
    Format-Table Name, DisplayName, Status, StartType -AutoSize

Write-Host "`n=== PENDING REBOOT STATUS ===" -ForegroundColor Cyan

$rebootPaths = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending",
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired"
)

$pendingReboot = $false

foreach ($path in $rebootPaths) {
    if (Test-Path $path) {
        $pendingReboot = $true
    }
}

if ($pendingReboot) {
    Write-Host "Pending reboot detected." -ForegroundColor Yellow
} else {
    Write-Host "No pending reboot detected in checked locations." -ForegroundColor Green
}
