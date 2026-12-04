SYNOPSIS
    This PowerShell script ensures Solicited Remote Assistance is disabled on Windows 11 systems
.NOTES
    Author          : Busayo O
    LinkedIn        : www.linkedin.com/in/busayo-o00
    GitHub          : github.com/Busayo-O
    Date Created    : 2026-10-23
    Last Modified   : 2026-10-23
    CVEs            : N/A
    Plugin IDs      : N/A (Tenable compliance audit: DISA Microsoft Windows 11 STIG v2r9)
    STIG-ID         : WN11-CC-000155

.TESTED ON
    Date(s) Tested  : 2026-10-23
    Tested By       : Busayo O
    Systems Tested  : (vm-final-lab-Bu (Windows 11 Pro 25H2, Azure, Cyber Range 4)
    PowerShell Ver. : 5.1

.USAGE
    Run in an elevated (Administrator) PowerShell on the VM:
    PS C:\> .\WN11-CC-000155.ps1
    Then rescan with Tenable ("vm-final-lab Bu DISA STIG scan (Win 11)") and confirm WN11-CC-000155 shows Passed.
#>

$ValueName    = "fAllowToGetHelp"
$DesiredValue = 0

# Create the key if this VM doesn't have it yet.
if (-not (Test-Path $path)) { New-Item -Path $path -Force | Out-Null }
New-ItemProperty -Path $path -Name 'DisableSolicitedRemoteAssistance' -ValueName "fAllowToGtHelp" -Value 0 -PropertyType DWord -Force | Out-Null

# Show the result: expect NoLockScreenCamera = 1.
Get-ItemProperty -Path $path -Name 'DisableSolicitedRemoteAssistance' -ValueName"fAllowToGtHelp" | Select-Object fAllowToGtHelp



