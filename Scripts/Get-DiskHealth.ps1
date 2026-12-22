# IT Support Toolkit
# Disk Health Diagnostics Utility

Write-Host "`n=== PHYSICAL DISKS ===" -ForegroundColor Cyan

Get-PhysicalDisk |
    Format-Table FriendlyName, MediaType, HealthStatus,
    OperationalStatus, Size

Write-Host "`n=== DISK SPACE ===" -ForegroundColor Cyan

Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID, VolumeName,
    @{N="TotalGB";E={[math]::Round($_.Size / 1GB, 2)}},
    @{N="FreeGB";E={[math]::Round($_.FreeSpace / 1GB, 2)}},
    @{N="FreePercent";E={
        if ($_.Size -gt 0) {
            [math]::Round(($_.FreeSpace / $_.Size) * 100, 2)
        }
    }} | Format-Table -AutoSize

Write-Host "`n=== VOLUME HEALTH ===" -ForegroundColor Cyan

Get-Volume |
    Format-Table DriveLetter, FileSystemLabel,
    FileSystem, HealthStatus, OperationalStatus
