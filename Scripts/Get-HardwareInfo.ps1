# IT Support Toolkit
# Hardware Inventory Diagnostics Utility

Write-Host "`n=== COMPUTER INFORMATION ===" -ForegroundColor Cyan

Get-CimInstance Win32_ComputerSystem |
    Format-List Manufacturer, Model, SystemType

Write-Host "`n=== BIOS INFORMATION ===" -ForegroundColor Cyan

Get-CimInstance Win32_BIOS |
    Format-List Manufacturer, SerialNumber, SMBIOSBIOSVersion

Write-Host "`n=== PROCESSOR ===" -ForegroundColor Cyan

Get-CimInstance Win32_Processor |
    Format-Table Name, NumberOfCores,
    NumberOfLogicalProcessors, MaxClockSpeed -AutoSize

Write-Host "`n=== MEMORY MODULES ===" -ForegroundColor Cyan

Get-CimInstance Win32_PhysicalMemory |
    Select-Object Manufacturer, PartNumber, Speed,
    @{N="CapacityGB";E={[math]::Round($_.Capacity / 1GB, 2)}} |
    Format-Table -AutoSize

Write-Host "`n=== STORAGE DEVICES ===" -ForegroundColor Cyan

Get-CimInstance Win32_DiskDrive |
    Select-Object Model, SerialNumber, InterfaceType,
    @{N="CapacityGB";E={[math]::Round($_.Size / 1GB, 2)}} |
    Format-Table -AutoSize

Write-Host "`n=== GRAPHICS ADAPTERS ===" -ForegroundColor Cyan

Get-CimInstance Win32_VideoController |
    Format-Table Name, DriverVersion, VideoProcessor -AutoSize

Write-Host "`n=== MOTHERBOARD ===" -ForegroundColor Cyan

Get-CimInstance Win32_BaseBoard |
    Format-List Manufacturer, Product, SerialNumber
