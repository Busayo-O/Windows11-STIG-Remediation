<#
.SYNOPSIS
    This PowerShell script ensures that users are prompted for a password when the computer resumes from a sleep state while running on battery power

.NOTES
    Author          : Busayo O
    LinkedIn        : linkedin.com/in/busayo-o00/
    GitHub          : github.com/Busayo-O
    Date Created    : 2026-10-23
    Last Modified   : 2026-10-23
    CVEs            : N/A
    Plugin IDs      : N/A (Tenable compliance audit: DISA Microsoft Windows 11 STIG v2r9)
    STIG-ID         : WN11-CC-000145
    
.TESTED ON
    Date(s) Tested  : 2026-10-23
    Tested By       : Busayo O
    Systems Tested  : (vm-final-lab-Bu (Windows 11 Pro 25H2, Azure, Cyber Range 4)
    PowerShell Ver. : 5.1

.USAGE
    Run in an elevated (Administrator) PowerShell on the VM:
    PS C:\> .\WN11-CC-000145.ps1
    Then rescan with Tenable ("vm-final-lab-Bu DISA STIG scan (Win 11)") and confirm WN11-CC-000145 shows Passed.
#>

$RegistryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Power\PowerSettings\0e796bdb-100d-47d6-a2d5-f7d2daa51f51"
$ValueName = "DCSettingIndex"
$DesiredValue = 1


# Create the key if this VM doesn't have it yet.
if (-not (Test-Path $path)) { New-Item -Path $path -Force | Out-Null }
New-ItemProperty -Path $path -Name 'Password Propmt' -Value 1 -Force -ErrorAction Stop | Out-Null

# Show the result: expect PasswordPrompt = 1.
Get-ItemProperty -Path $path -Name 'Password Prompt' | Select-Object PasswordPrompt


    

   
