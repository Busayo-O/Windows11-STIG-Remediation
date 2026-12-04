<#
.SYNOPSIS
Prevents the network selection User Interface from being displayed on the Windows logon screen, so users cannot change
    connections to available networks without signing into Windows first.
    
.NOTES
    Author          : Busayo O
    LinkedIn        : linkedin.com/in/busayo-o00/
    GitHub          : github.com/Busayo-O
    Date Created    : 2026-10-23
    Last Modified   : 2026-10-23
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A (Tenable compliance audit: DISA Microsoft Windows 11 STIG v2r9)
    STIG-ID         : WN11-CC-000120
   

.TESTED ON
    Date(s) Tested  : 2026-10-23
    Tested By       : Busayo O
    Systems Tested  : 5.1
    PowerShell Ver. : (vm-final-lab-Bu (Windows 11 Pro 25H2, Azure, Cyber Range 4)

.USAGE
    Run in an elevated (Administrator) PowerShell on the VM:
    PS C:\> .\WN11-00-000120.ps1
    Then rescan with Tenable ("vm-final-lab-Bu DISA STIG scan (Win 11)") and confirm WN11-00-000120 shows Passed.
#>

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System"
$ValueName = "DontDisplayNetworkSelectionUI"
$DesiredValue = 1

try {
    if (-not (Test-Path -LiteralPath $RegistryPath)) {
        New-Item -Path $RegistryPath -Force -ErrorAction Stop |
            Out-Null
    }

    if ($ActualValue -eq $DesiredValue) {
        Write-Host "COMPLIANT: WN11-CC-000120" 
   # Create the key if this VM doesn't have it yet.
if (-not (Test-Path $path)) { New-Item -Path $path -Force | Out-Null }
New-ItemProperty -Path $path -ValueName $RegistryPath -Force -ErrorAction Stop| Out-Null

# Show the result: expect DesiredValue = 1.
Get-ItemProperty -Path $path -ValueName  | Select-Object "DontDisplayNetworkSelectionUI"
