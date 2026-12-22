# IT Support Toolkit
# Windows Event Log Diagnostics Utility

$startTime = (Get-Date).AddDays(-7)

Write-Host "`n=== SYSTEM ERRORS ===" -ForegroundColor Cyan

Get-WinEvent -FilterHashtable @{
    LogName = "System"
    Level = 1, 2
    StartTime = $startTime
} -MaxEvents 20 -ErrorAction SilentlyContinue |
    Format-Table TimeCreated, Id, ProviderName, LevelDisplayName -AutoSize

Write-Host "`n=== APPLICATION ERRORS ===" -ForegroundColor Cyan

Get-WinEvent -FilterHashtable @{
    LogName = "Application"
    Level = 1, 2
    StartTime = $startTime
} -MaxEvents 20 -ErrorAction SilentlyContinue |
    Format-Table TimeCreated, Id, ProviderName, LevelDisplayName -AutoSize

Write-Host "`n=== UNEXPECTED SHUTDOWNS ===" -ForegroundColor Cyan

Get-WinEvent -FilterHashtable @{
    LogName = "System"
    Id = 41, 6008
    StartTime = $startTime
} -MaxEvents 10 -ErrorAction SilentlyContinue |
    Format-Table TimeCreated, Id, Message -Wrap
