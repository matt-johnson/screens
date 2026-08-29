<#
    dump-display-config.ps1

    WHAT IT DOES
        Dumps display-, GPU- and rendering-related configuration to a text file so that two
        machines can be diffed. Part of the config-diff intervention:
        interventions/proposed/config-diff-work-vs-desktop.md

    WHAT IT CHANGES
        NOTHING. This script is strictly read-only. It performs no writes to the registry,
        to devices, or to the filesystem other than its own output file. It is safe to run
        on an IT-managed work machine.

    HOW TO UNDO IT
        Not applicable - nothing is changed. Delete the output file if unwanted.

    ADMIN REQUIRED
        No, but PREFER ELEVATED. Verified on 2026-08-29: unelevated, the
        "GRAPHICS DRIVER DISPLAY CONFIGURATION" section fails with "Requested registry
        access is not allowed". That section carries the HDR / advanced-colour state, which
        is one of the things we most want, so run this from an Administrator PowerShell
        where policy allows. Everything else works unelevated.

    WHAT IT CANNOT DO
        It does NOT reliably capture the negotiated colour format, quantisation range, or
        bit depth of the link. Windows does not expose these through a stable scriptable
        interface. Read those from the GUI and the monitor OSD instead - see
        protocols/reading-link-parameters.md.

    USAGE
        powershell -ExecutionPolicy Bypass -File dump-display-config.ps1
        powershell -ExecutionPolicy Bypass -File dump-display-config.ps1 -OutFile C:\path\out.txt

    STATUS
        Written and verified 2026-08-29 on Matt's personal laptop (Windows, WSL host).
        Parses clean and all sections return data. Not yet run on the desktop or the work
        laptop. Please record any errors rather than working around them silently.

        DO NOT RUN THIS ON THE WORK LAPTOP without checking corporate policy first. There
        is a script-free, GUI-only path for that machine - see
        protocols/worksheets/display-settings-worksheet.md.
#>

[CmdletBinding()]
param(
    [string]$OutFile = ".\display-config-$env:COMPUTERNAME-$(Get-Date -Format yyyy-MM-dd-HHmm).txt"
)

$ErrorActionPreference = 'Continue'
$out = New-Object System.Collections.Generic.List[string]

function Add-Section([string]$Name) {
    $out.Add("")
    $out.Add("=" * 78)
    $out.Add("== $Name")
    $out.Add("=" * 78)
}

# Registry values contain raw binary, which puts NUL and other control bytes into the output.
# That makes the file count as "binary" to grep and diff - which defeats the entire purpose,
# since diffing two machines is the only reason this script exists. Strip control characters
# so the result stays a plain text file. (Found by running it, 2026-08-29.)
function Remove-ControlChars([string]$Text) {
    if ($null -eq $Text) { return "" }
    return [regex]::Replace($Text, '[^\P{C}\r\n\t]', '.')
}

function Add-Value($Value) {
    if ($null -eq $Value) { $out.Add("  (no data)"); return }
    $text = ($Value | Format-List * | Out-String).Trim()
    if ([string]::IsNullOrWhiteSpace($text)) { $text = ($Value | Out-String).Trim() }
    if ([string]::IsNullOrWhiteSpace($text)) { $text = "  (empty)" }
    $out.Add((Remove-ControlChars $text))
}

function Add-Probe([string]$Name, [scriptblock]$Body) {
    Add-Section $Name
    try { Add-Value (& $Body) }
    catch { $out.Add("  ERROR: $($_.Exception.Message)") }
}

# ------------------------------------------------------------------ machine identity
$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()
           ).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

Add-Section "MACHINE"
$out.Add("Computer name  : $env:COMPUTERNAME")
$out.Add("Dumped at      : $(Get-Date -Format o)")
$out.Add("Script version : 2026-08-29")
$out.Add("Elevated       : $isAdmin")
if (-not $isAdmin) {
    $out.Add("")
    $out.Add("  WARNING: not running as Administrator. The HDR / advanced-colour section")
    $out.Add("  will fail. Re-run from an elevated PowerShell to capture it.")
}

Add-Probe "OS VERSION" {
    Get-CimInstance Win32_OperatingSystem |
        Select-Object Caption, Version, BuildNumber, OSArchitecture
}

Add-Probe "OS BUILD DETAIL" {
    Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' |
        Select-Object ProductName, DisplayVersion, ReleaseId, CurrentBuild, UBR, EditionID
}

Add-Probe "CPU" {
    Get-CimInstance Win32_Processor | Select-Object Name, Description, MaxClockSpeed
}

# ------------------------------------------------------------------ gpu and driver
Add-Probe "VIDEO CONTROLLER / GPU DRIVER" {
    Get-CimInstance Win32_VideoController |
        Select-Object Name, VideoProcessor, DriverVersion, DriverDate, InstalledDisplayDrivers,
                      VideoModeDescription, CurrentBitsPerPixel, CurrentRefreshRate,
                      MinRefreshRate, MaxRefreshRate,
                      CurrentHorizontalResolution, CurrentVerticalResolution,
                      PNPDeviceID, Status
}

# ------------------------------------------------------------------ monitor identity
Add-Probe "MONITOR ID (WmiMonitorID)" {
    Get-CimInstance -Namespace root\wmi -ClassName WmiMonitorID | ForEach-Object {
        [PSCustomObject]@{
            InstanceName      = $_.InstanceName
            Manufacturer      = -join ($_.ManufacturerName | Where-Object { $_ -ne 0 } | ForEach-Object { [char]$_ })
            ProductCodeID     = -join ($_.ProductCodeID    | Where-Object { $_ -ne 0 } | ForEach-Object { [char]$_ })
            UserFriendlyName  = -join ($_.UserFriendlyName | Where-Object { $_ -ne 0 } | ForEach-Object { [char]$_ })
            SerialNumberID    = -join ($_.SerialNumberID   | Where-Object { $_ -ne 0 } | ForEach-Object { [char]$_ })
            YearOfManufacture = $_.YearOfManufacture
        }
    }
}

Add-Probe "MONITOR BASIC PARAMS (incl. video input type)" {
    Get-CimInstance -Namespace root\wmi -ClassName WmiMonitorBasicDisplayParams |
        Select-Object InstanceName, VideoInputType, MaxHorizontalImageSize, MaxVerticalImageSize
}

Add-Probe "MONITOR CONNECTION PARAMS (video output technology)" {
    Get-CimInstance -Namespace root\wmi -ClassName WmiMonitorConnectionParams |
        Select-Object InstanceName, VideoOutputTechnology
}

# ------------------------------------------------------------------ EDID
# The monitor's declared capabilities. Decode later with `edid-decode` (available in WSL or
# any Linux box) or an online decoder. This says what the display SUPPORTS - not what is
# currently negotiated. Both machines should read the SAME EDID from the same monitor; if
# they do not, that is itself a significant finding.
Add-Section "RAW EDID (hex, per display)"
try {
    Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Enum\DISPLAY' -ErrorAction Stop | ForEach-Object {
        $model = $_.PSChildName
        Get-ChildItem $_.PSPath -ErrorAction SilentlyContinue | ForEach-Object {
            $params = Join-Path $_.PSPath 'Device Parameters'
            $edid = (Get-ItemProperty $params -Name EDID -ErrorAction SilentlyContinue).EDID
            if ($edid) {
                $out.Add("")
                $out.Add("  Display : $model\$($_.PSChildName)")
                $out.Add("  EDID    : " + (($edid | ForEach-Object { $_.ToString('x2') }) -join ''))
            }
        }
    }
} catch { $out.Add("  ERROR: $($_.Exception.Message)") }

# ------------------------------------------------------------------ HDR / colour management
# AdvancedColorEnabled is the closest scriptable signal for HDR state. Confirm in the GUI.
# NOTE: this section needs elevation. Unelevated it fails with "Requested registry access is
# not allowed" - verified 2026-08-29. Re-run as Administrator to capture HDR state.
Add-Probe "GRAPHICS DRIVER DISPLAY CONFIGURATION (HDR / advanced colour) [NEEDS ADMIN]" {
    Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Control\GraphicsDrivers\Configuration' -Recurse -ErrorAction SilentlyContinue |
        ForEach-Object {
            $p = Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue
            if ($null -ne $p -and ($null -ne $p.AdvancedColorEnabled -or $null -ne $p.SDRWhiteLevel)) {
                [PSCustomObject]@{
                    Key                  = ($_.PSPath -replace '.*Configuration\\', '')
                    AdvancedColorEnabled = $p.AdvancedColorEnabled
                    SDRWhiteLevel        = $p.SDRWhiteLevel
                    RefreshNumerator     = $p.VSyncFreq_Numerator
                    RefreshDenominator   = $p.VSyncFreq_Denominator
                }
            }
        }
}

Add-Probe "COLOUR PROFILE ASSOCIATIONS" {
    Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ICM\ProfileAssociations\Display\*' -ErrorAction SilentlyContinue
}

Add-Probe "INSTALLED COLOUR PROFILES" {
    Get-ChildItem "$env:SystemRoot\System32\spool\drivers\color" -ErrorAction SilentlyContinue |
        Where-Object { $_.Extension -match '^\.ic[cm]$' } |
        Select-Object Name, Length, LastWriteTime
}

# ------------------------------------------------------------------ text rendering
# ClearType / subpixel antialiasing - a direct candidate for "the Start menu text looks bad".
Add-Probe "FONT SMOOTHING / CLEARTYPE" {
    Get-ItemProperty 'HKCU:\Control Panel\Desktop' -ErrorAction SilentlyContinue |
        Select-Object FontSmoothing, FontSmoothingType, FontSmoothingGamma,
                      FontSmoothingOrientation, LogPixels, Win8DpiScaling
}

Add-Probe "DPI / SCALING" {
    Get-ItemProperty 'HKCU:\Control Panel\Desktop\WindowMetrics' -ErrorAction SilentlyContinue |
        Select-Object AppliedDPI
}

Add-Probe "VISUAL EFFECTS / ANIMATION" {
    Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects' -ErrorAction SilentlyContinue
}

# ------------------------------------------------------------------ intel driver settings
# Version-dependent and messy, but diffing the whole key between two machines is a useful
# blunt instrument: it surfaces differences we would not have known to look for.
Add-Probe "DISPLAY ADAPTER CLASS REGISTRY KEY (Intel driver settings)" {
    Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}' -ErrorAction SilentlyContinue |
        Where-Object { $_.PSChildName -match '^\d{4}$' } |
        ForEach-Object { Get-ItemProperty $_.PSPath -ErrorAction SilentlyContinue }
}

# ------------------------------------------------------------------ power
# Display power saving can modulate backlight and content. Should be off on both machines.
Add-Probe "ACTIVE POWER SCHEME" {
    powercfg /getactivescheme 2>&1
}

Add-Probe "DISPLAY POWER SETTINGS (incl. adaptive brightness)" {
    powercfg /query SCHEME_CURRENT SUB_VIDEO 2>&1
}

# ------------------------------------------------------------------ write out
try {
    $out | Set-Content -Path $OutFile -Encoding UTF8
    Write-Host ""
    Write-Host "Wrote display config dump to: $OutFile"
    Write-Host ""
    Write-Host "NEXT: this dump does NOT contain the negotiated colour format, quantisation"
    Write-Host "range, or bit depth. Capture those from the GUI and the monitor OSD - see"
    Write-Host "protocols/reading-link-parameters.md - then commit everything under"
    Write-Host "data/measurements/ and diff against the other machine."
} catch {
    Write-Error "Failed to write ${OutFile}: $($_.Exception.Message)"
}
