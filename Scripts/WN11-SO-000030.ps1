<#
.SYNOPSIS
    This PowerShell script ensures that Audit policy using subcategories must be enabled (i.e the security option "Audit: Force audit policy subcategory settings (Windows Vista or later) to override audit policy category settings" to be set to "Enabled")

.NOTES
    Author          : Busayo O
    LinkedIn        : linkedin.com/in/busayo-o00/

    GitHub          : github.com/Busayo-O/
    Date Created    : 2026-10-21
    Last Modified   : 2026-10-21
    Version         : 1.0
    CVEs            : N/A
    Plugin IDs      : N/A (Tenable compliance audit: DISA Microsoft Windows 11 STIG v2r9)
    STIG-ID         : WN11-SO-000030
    

.TESTED ON
    Date(s) Tested  : 2026-10-21
    Tested By       : Busayo 0
    Systems Tested  : (vm-final-lab-Bu (Windows 11 Pro 25H2, Azure, Cyber Range 4)
    PowerShell Ver. : 5.1

.USAGE
    Run in an elevated (Administrator) PowerShell on the VM:
    PS C:\> .\WN11-CC-000030.ps1
    Then rescan with Tenable ("vm-final-lab-Bu win11 DISA STIG scan (Win 11)") and confirm WN11-CC-000030 shows Passed.
#>


$BasePath = 'HKLM:\SYSTEM\CurrentControlSet\Control\Lsa'
$BackupFile = Join-Path $env:SystemDrive (
    'LSA-Backup-{0}.reg' -f (Get-Date -Format 'yyyyMMdd-HHmmss')
)

# Back up the existing registry key before making changes.
& reg.exe export `
    'HKLM\SYSTEM\CurrentControlSet\Control\Lsa' `
    $BackupFile /y

# Create the key if this VM doesn't have it yet.
if (-not (Test-Path $path)) { New-Item -Path $path -Force | Out-Null }
New-ItemProperty -Path $path -Name 'SCENoApplyLegacyAuditPolicy' -Value 1 -PropertyType DWord -Force | Out-Null

# Show the result: expect SCENoApplyLegacyAuditPolicy = 1.
Get-ItemProperty -Path $path -Name 'SCENoApplyLegacyAuditPolicy' | Select-Object SCENoApplyLegacyAuditPolicy

# Apply selected DWORD settings from the supplied export.
$DwordSettings = [ordered]@{
    auditbasedirectories       = 0
    auditbaseobjects           = 0
    crashonauditfail           = 0
    LimitBlankPasswordUse      = 1
    NoLmHash                   = 1
    disabledomaincreds         = 0
    everyoneincludesanonymous  = 0
    forceguest                 = 0
    restrictanonymous          = 0
    restrictanonymoussam       = 1
    SCENoApplyLegacyAuditPolicy = 1
}

foreach ($Entry in $DwordSettings.GetEnumerator()) {
    New-ItemProperty `
        -LiteralPath $BasePath `
        -Name $Entry.Key `
        -PropertyType DWord `
        -Value ([int]$Entry.Value) `
        -Force | Out-Null
}

# Apply the FIPS setting from the supplied export.
$FipsPath = Join-Path $BasePath 'FipsAlgorithmPolicy'

if (-not (Test-Path -LiteralPath $FipsPath)) {
    New-Item -Path $FipsPath -Force | Out-Null
}

New-ItemProperty `
    -LiteralPath $FipsPath `
    -Name 'Enabled' `
    -PropertyType DWord `
    -Value 0 `
    -Force | Out-Null

Write-Host "`nSelected LSA settings have been applied."
Write-Host "Registry backup: $BackupFile"

# Display the resulting DWORD values.
Get-ItemProperty -LiteralPath $BasePath |
    Select-Object auditbasedirectories,
                  auditbaseobjects,
                  crashonauditfail,
                  LimitBlankPasswordUse,
                  NoLmHash,
                  disabledomaincreds,
                  everyoneincludesanonymous,
                  forceguest,
                  restrictanonymous,
                  restrictanonymoussam,
                  SCENoApplyLegacyAuditPolicy |
    Format-List

Get-ItemProperty -LiteralPath $FipsPath -Name Enabled
