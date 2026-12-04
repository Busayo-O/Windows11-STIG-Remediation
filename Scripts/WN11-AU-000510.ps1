<#
.SYNOPSIS
    This PowerShell script ensures the System Event Log is configured to a maximum size of at least 32768 KB (32 MB).

.NOTES
    Author          : Busayo O
    LinkedIn        : linkedin.com/in/busayo-o00/
    GitHub          : github.com/Busayo-O
    Date Created    : 2026-10-25
    Last Modified   : 2026-10-25    
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A (Tenable compliance audit: DISA Microsoft Windows 11 STIG v2r9)
    STIG-ID         : WN11-AU-000510

.TESTED ON
    Date(s) Tested  : 2026-10-25
    Tested By       : Busayo O
    Systems Tested  : vm-final-lab-Bu (Windows 11 Pro 25H2, Azure, Cyber Range 4)
    PowerShell Ver. : 5.1

.USAGE
    Run in an elevated (Administrator) PowerShell on the VM:
    PS C:\> .\WN11-AU-000510.ps1
    Then rescan with Tenable ("vm-final-lab-Bu DISA STIG scan (Win 11)") and confirm WN11-AU-000510 shows Passed.
#>

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\System"
$ValueName = "MaxSize"
$ValueData = 32768

# The policy key does not exist on a fresh VM, so create it first.
if (-not (Test-Path $path)) { New-Item -Path $path -Force | Out-Null }
New-ItemProperty -Path $path -Name 'MaxSize' -Value 32768 -PropertyType DWord -Force | Out-Null

# Show the result: expect MaxSize = 32768.
Get-ItemProperty -Path $path -Name 'MaxSize' | Select-Object MaxSize
