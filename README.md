# IT Support Toolkit

![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?logo=powershell&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Windows-0078D6)
![Status](https://img.shields.io/badge/Status-Early%20Development-yellow)
![Open Source](https://img.shields.io/badge/Open%20Source-Yes-brightgreen)

## Overview

IT Support Toolkit is an open-source PowerShell toolkit designed
for IT support specialists, help desk technicians, system
administrators, and IT professionals.

It brings common Windows diagnostic and troubleshooting tasks
together in a single, lightweight toolkit.

## Features

- System information and diagnostics
- Network diagnostics
- Printer and print spooler monitoring
- Disk health and storage analysis
- Windows service monitoring
- Windows event log analysis
- Installed software inventory
- Laptop battery health reports
- Windows Update diagnostics
- Hardware inventory
- Interactive command-line menu

## Available Tools

| Script | Description |
|---|---|
| Get-SystemInfo.ps1 | System information |
| Get-NetworkInfo.ps1 | Network diagnostics |
| Get-PrinterStatus.ps1 | Printer troubleshooting |
| Get-DiskHealth.ps1 | Disk health and storage |
| Get-ServiceStatus.ps1 | Windows service monitoring |
| Get-EventLogs.ps1 | System and application errors |
| Get-InstalledSoftware.ps1 | Software inventory |
| Get-BatteryHealth.ps1 | Battery health reports |
| Get-WindowsUpdate.ps1 | Windows Update diagnostics |
| Get-HardwareInfo.ps1 | Hardware inventory |
| Start-Toolkit.ps1 | Interactive toolkit launcher |

## Requirements

- Windows 10 or Windows 11
- Windows PowerShell 5.1
- Administrator privileges for certain diagnostics

No additional third-party modules are intended to be required.

## Installation

Clone the repository:

```powershell
git clone https://github.com/oomerfarukuzun/IT-Support-Toolkit.git
cd IT-Support-Toolkit
```

Alternatively, download the repository using the GitHub
Code > Download ZIP option.

## Usage

Launch the interactive menu:

```powershell
.\Scripts\Start-Toolkit.ps1
```

Individual tools can also be executed independently:

```powershell
.\Scripts\Get-SystemInfo.ps1
.\Scripts\Get-NetworkInfo.ps1
.\Scripts\Get-PrinterStatus.ps1
```

Follow your organization's PowerShell execution policies.

## Interactive Menu

```text
======================================
       IT SUPPORT TOOLKIT v1.0
======================================
1.  System Information
2.  Network Diagnostics
3.  Printer Status
4.  Disk Health
5.  Windows Services
6.  Event Logs
7.  Installed Software
8.  Battery Health
9.  Windows Update
10. Hardware Inventory
0.  Exit
======================================
```

## Project Goals

- Simplify everyday IT support operations.
- Reduce repetitive troubleshooting tasks.
- Improve diagnostic consistency.
- Provide accessible tools for IT professionals.
- Encourage open-source collaboration.

## Roadmap

- [x] Core diagnostic scripts
- [x] Interactive toolkit launcher
- [ ] Windows compatibility testing
- [ ] Automated code quality checks
- [ ] CSV and HTML report export
- [ ] Centralized diagnostic logging
- [ ] Remote computer diagnostics
- [ ] Graphical user interface
- [ ] Expanded documentation

## Security and Privacy

The current tools are intended primarily for local diagnostics.
Some tools may generate local reports.

Diagnostic output may contain IP addresses, serial numbers,
device names, or other sensitive system information.

Review and sanitize all output before sharing it publicly.

## Contributing

Contributions, bug reports, feature requests, and improvements
are welcome.

Feel free to open an issue or submit a pull request.

## Project Status

This project is in early development.
Scripts have not yet been fully validated across Windows
environments. Review and test them before production use.

## License

See the [LICENSE](LICENSE) file for licensing information.

## Author

**Ömer Faruk Uzun**

IT Support | System Administration | Automation

[GitHub Profile](https://github.com/oomerfarukuzun)

---

If you find this project useful, consider giving it a star!
