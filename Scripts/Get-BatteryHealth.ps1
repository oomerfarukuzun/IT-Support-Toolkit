# IT Support Toolkit
# Battery Health Diagnostics Utility

Write-Host "`n=== BATTERY INFORMATION ===" -ForegroundColor Cyan

$battery = Get-CimInstance Win32_Battery

if (-not $battery) {
    Write-Host "No battery detected." -ForegroundColor Yellow
    return
}

$battery | Format-Table Name, Status,
    EstimatedChargeRemaining, BatteryStatus -AutoSize

Write-Host "`n=== BATTERY HEALTH REPORT ===" -ForegroundColor Cyan

$reportPath = Join-Path $env:TEMP "battery-report.html"

powercfg /batteryreport /output "$reportPath"

if ($LASTEXITCODE -eq 0 -and (Test-Path $reportPath)) {
    Write-Host "Battery report generated successfully." -ForegroundColor Green
    Write-Host "Report location: $reportPath"

    Start-Process $reportPath
} else {
    Write-Host "Battery report could not be generated." -ForegroundColor Red
}
