# IT Support Toolkit
# Network Diagnostics Utility
# Author: Omer Faruk Uzun

Write-Host "`n=== NETWORK CONFIGURATION ===" -ForegroundColor Cyan
Get-NetIPConfiguration

Write-Host "`n=== NETWORK ADAPTERS ===" -ForegroundColor Cyan
Get-NetAdapter |
    Format-Table Name, Status, MacAddress, LinkSpeed

Write-Host "`n=== DNS SERVERS ===" -ForegroundColor Cyan
Get-DnsClientServerAddress -AddressFamily IPv4

Write-Host "`n=== INTERNET CONNECTIVITY ===" -ForegroundColor Cyan
Test-Connection -ComputerName 1.1.1.1 -Count 4

Write-Host "`n=== DNS RESOLUTION ===" -ForegroundColor Cyan
Resolve-DnsName example.com -ErrorAction Continue
