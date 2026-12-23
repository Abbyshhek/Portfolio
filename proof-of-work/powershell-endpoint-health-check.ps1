# Endpoint Health Check (portfolio demonstration)
# Read-only local checks. Review output before sharing; it may contain device details.

$ErrorActionPreference = "SilentlyContinue"

$os = Get-CimInstance Win32_OperatingSystem
$computer = Get-CimInstance Win32_ComputerSystem
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{Name="FreeGB";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}},
        @{Name="SizeGB";Expression={[math]::Round($_.Size / 1GB, 2)}}

$pendingReboot = $false
$rebootKeys = @(
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending",
    "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired"
)
foreach ($key in $rebootKeys) {
    if (Test-Path $key) { $pendingReboot = $true }
}

[pscustomobject]@{
    ComputerName       = $computer.Name
    OperatingSystem    = $os.Caption
    LastBoot           = $os.LastBootUpTime
    PendingReboot      = $pendingReboot
    DiskSummary        = ($disk | ForEach-Object { "$($_.DeviceID) $($_.FreeGB)GB free of $($_.SizeGB)GB" }) -join "; "
    CheckedAt          = Get-Date
} | Format-List

# Optional: export a local report after reviewing it for sensitive information.
