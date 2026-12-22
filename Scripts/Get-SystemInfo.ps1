# IT Support Toolkit
# System Information Utility
# Author: Omer Faruk Uzun

$computer = Get-CimInstance Win32_ComputerSystem
$bios = Get-CimInstance Win32_BIOS
$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor

[PSCustomObject]@{
    ComputerName = $env:COMPUTERNAME
    Manufacturer = $computer.Manufacturer
    Model        = $computer.Model
    SerialNumber = $bios.SerialNumber
    OS           = $os.Caption
    Architecture = $os.OSArchitecture
    Processor    = $cpu.Name
    RAM_GB       = [math]::Round($computer.TotalPhysicalMemory / 1GB, 2)
    LastBootTime = $os.LastBootUpTime
} | Format-List
