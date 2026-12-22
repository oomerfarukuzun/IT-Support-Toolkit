# IT Support Toolkit
# Main Interactive Menu

$tools = @{
    "1"  = "Get-SystemInfo.ps1"
    "2"  = "Get-NetworkInfo.ps1"
    "3"  = "Get-PrinterStatus.ps1"
    "4"  = "Get-DiskHealth.ps1"
    "5"  = "Get-ServiceStatus.ps1"
    "6"  = "Get-EventLogs.ps1"
    "7"  = "Get-InstalledSoftware.ps1"
    "8"  = "Get-BatteryHealth.ps1"
    "9"  = "Get-WindowsUpdate.ps1"
    "10" = "Get-HardwareInfo.ps1"
}

while ($true) {
    Clear-Host

    Write-Host "======================================" -ForegroundColor Cyan
    Write-Host "       IT SUPPORT TOOLKIT v1.0" -ForegroundColor Cyan
    Write-Host "======================================" -ForegroundColor Cyan

    Write-Host "1.  System Information"
    Write-Host "2.  Network Diagnostics"
    Write-Host "3.  Printer Status"
    Write-Host "4.  Disk Health"
    Write-Host "5.  Windows Services"
    Write-Host "6.  Event Logs"
    Write-Host "7.  Installed Software"
    Write-Host "8.  Battery Health"
    Write-Host "9.  Windows Update"
    Write-Host "10. Hardware Inventory"
    Write-Host "0.  Exit"

    Write-Host "======================================" -ForegroundColor Cyan

    $choice = Read-Host "Select an option"

    if ($choice -eq "0") {
        break
    }

    if ($tools.ContainsKey($choice)) {
        $scriptPath = Join-Path $PSScriptRoot $tools[$choice]

        if (Test-Path $scriptPath) {
            try {
                & $scriptPath
            }
            catch {
                Write-Host "Error: $_" -ForegroundColor Red
            }
        }
        else {
            Write-Host "Script not found." -ForegroundColor Red
        }
    }
    else {
        Write-Host "Invalid selection." -ForegroundColor Yellow
    }

    Read-Host "`nPress Enter to return to the menu"
}
