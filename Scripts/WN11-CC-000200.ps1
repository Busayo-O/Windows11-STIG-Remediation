<#
.SYNOPSIS
    This PowerShell script ensures administrator accounts are not displayed or listed during User Account Control (UAC) elevation prompts.

.NOTES
    Author          : Busayo O
    LinkedIn        : linkedin.com/in/busayo-o00/
    GitHub          : github.com/Busayo-O
    Date Created    : 2026-10-24
    Last Modified   : 2026-10-24
    CVEs            : N/A
    Plugin IDs      : N/A (Tenable compliance audit: DISA Microsoft Windows 11 STIG v2r9)
    STIG-ID         : WN11-CC-000200

.TESTED ON
    Date(s) Tested  : 2026-10-24
    Tested By       : Busayo O
    Systems Tested  : (vm-final-lab-Bu (Windows 11 Pro 25H2, Azure, Cyber Range 4)
    PowerShell Ver. : 5.1

.USAGE
    Run in an elevated (Administrator) PowerShell on the VM:
    PS C:\> .\WN11-CC-000200.ps1
    Then rescan with Tenable ("kk-mde-win11 DISA STIG scan (Win 11)") and confirm WN11-CC-000200 shows Passed.
#>


$RegistryPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\CredUI"

# Create the key if this VM doesn't have it yet.
if (-not (Test-Path $path)) { New-Item -Path $path -Force | Out-Null }
New-ItemProperty -Path $path -Name 'EnumerateAdministrators' -Value 0 -PropertyType DWord -Force | Out-Null

# Show the result: expect EnumerateAdministrators = 0.
Get-ItemProperty -Path $path -Name 'EnumerateAdministrators' | Select-Object UseLogonCredential
