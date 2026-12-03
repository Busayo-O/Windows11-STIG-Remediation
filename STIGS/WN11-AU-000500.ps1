<#
.SYNOPSIS
    Sets the maximum size of the Windows Application event log to 32768 KB (32 MB) or greater, so events are not
    overwritten before they can be collected and reviewed. Windows 11 twin of the course sample WN10-AU-000500.


.NOTES
    Author          : Busayo O
    LinkedIn        : linkedin.com/in/busayo-o00
    GitHub          : github.com/Busayo-O
    Date Created    : 2026-10-21
    Last Modified   : 2024-10-21
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A (Tenable compliance audit: DISA Microsoft Windows 11 STIG v2r9)
    STIG-ID         : WN11-AU-000500
    

.TESTED ON
    Date(s) Tested  : 2026-10-21
    Tested By       : Busayo O
    Systems Tested  : (vm-final-lab-Bu)Windows 11 Pro 25H2, Azure, Cyber Range 4
    PowerShell Ver. : 5.1

.USAGE
    Run in an elevated (Administrator) PowerShell on the VM:
    PS C:\> .\WN10-AU-000500.ps1 
     Then rescan with Tenable ("vm-final-lab-Bu DISA STIG scan (Win 11)") and confirm WN11-AU-000500 shows Passed.
#>

# Define the registry path and value
$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\EventLog\Application"
$valueName = "MaxSize"
$valueData = 32768 # 0x00008000 in hexadecimal

# check if the registry path exists, if not create it
if (-not (Test-Path $RegistryPath)) {
    New-Item -Path $RegistryPath -Force
}

# Set the MaxSize value
Set-ItemProperty -Path $registryPath -Name $valueName -value $valueData -Type Dword
     `
# Output success message
Write-Output "Registry value '$valueName' set to $valueData' at '$registryPath'."
