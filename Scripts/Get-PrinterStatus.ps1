# IT Support Toolkit
# Printer Diagnostics Utility
# Author: Omer Faruk Uzun

Write-Host "`n=== INSTALLED PRINTERS ===" -ForegroundColor Cyan

Get-Printer |
    Format-Table Name, DriverName, PortName, PrinterStatus

Write-Host "`n=== PRINT SPOOLER SERVICE ===" -ForegroundColor Cyan

Get-Service -Name Spooler |
    Format-Table Name, Status, StartType

Write-Host "`n=== PRINT QUEUE ===" -ForegroundColor Cyan

foreach ($printer in Get-Printer) {
    Write-Host "`nPrinter: $($printer.Name)" -ForegroundColor Yellow

    Get-PrintJob -PrinterName $printer.Name |
        Format-Table ID, DocumentName, JobStatus, SubmittedTime
}

Write-Host "`n=== PRINTER PORTS ===" -ForegroundColor Cyan

Get-PrinterPort |
    Format-Table Name, PrinterHostAddress, PortNumber

Write-Host "`nDiagnostics completed." -ForegroundColor Green
