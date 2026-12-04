<#
.SYNOPSIS
    This PowerShell script ensures that unauthenticated Remote Procedure Call (RPC) clients are restricted from connecting to the RPC server

.NOTES
    Author          : Busayo O
    LinkedIn        : www.linkedin.com/in/busayo-o00
    GitHub          : github.com/Busayo-O
    Date Created    : 2026-10-22
    Last Modified   : 2026-10-22
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A (Tenable compliance audit: DISA Microsoft Windows 11 STIG v2r9)
    STIG-ID         : WN11-CC-000165
    

.TESTED ON
    Date(s) Tested  : 2026-10-22
    Tested By       : Busayo O
    Systems Tested  : (vm-final-lab-Bu (Windows 11 Pro 25H2, Azure, Cyber Range 4)
    PowerShell Ver. : 5.1

.USAGE
    Run in an elevated (Administrator) PowerShell on the VM:
    PS C:\> .\WN11-CC-000165.ps1
    Then rescan with Tenable ("vm-final-lab-Bu win11 DISA STIG scan (Win 11)") and confirm WN11-CC-000165 shows Passed.
#>

$Path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\RPC"

# Create the key if this VM doesn't have it yet.
if (-not (Test-Path $path)) { New-Item -Path $path -Force | Out-Null }
New-ItemProperty -Path $path -Name 'RestrictRemoteClients' -Value 1 -PropertyType DWord -Force | Out-Null

# Show the result: expect RestrictRemoteClients = 1.
Get-ItemProperty -Path $path -Name 'RestrictRemoteClients' | Select-Object UseLogonCredential
