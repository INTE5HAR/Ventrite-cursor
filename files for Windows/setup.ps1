# Installs or removes the Ventrite cursors for the current user. No admin rights needed.
# People run this through "Install.cmd" and "Uninstall.cmd".
param(
    [switch]$Uninstall,
    # the next three are only used for testing
    [string]$Key = 'Control Panel\Cursors',
    [string]$Dest = "$env:LOCALAPPDATA\Ventrite Cursors",
    [switch]$NoRefresh
)
$ErrorActionPreference = 'Stop'
$name = 'Ventrite'
$roles = [ordered]@{
    Arrow = 'arrow.cur'; Help = 'help.cur'; AppStarting = 'working.ani'; Wait = 'busy.ani'; Crosshair = 'precision.cur'
    IBeam = 'text.cur'; NWPen = 'pen.cur'; No = 'unavailable.cur'; SizeNS = 'size-ns.cur'; SizeWE = 'size-we.cur'
    SizeNWSE = 'size-nwse.cur'; SizeNESW = 'size-nesw.cur'; SizeAll = 'move.cur'; UpArrow = 'alternate.cur'
    Hand = 'link.cur'; Pin = 'location.cur'; Person = 'person.cur'
}
$backup = Join-Path $Dest 'previous-cursors.json'
$saved = @('') + @($roles.Keys) + 'Scheme Source'      # '' is the name of the active scheme

function Update-Cursors {
    if ($NoRefresh) { return }
    Add-Type -Namespace Ventrite -Name Native -MemberDefinition '[DllImport("user32.dll", SetLastError = true)] public static extern bool SystemParametersInfo(uint action, uint param, IntPtr data, uint flags);'
    if (-not [Ventrite.Native]::SystemParametersInfo(0x57, 0, [IntPtr]::Zero, 2)) {
        Write-Host 'Sign out and back in to see the change.'
    }
}

# the standard Windows cursors, in the same form as the saved ones
function Get-WindowsCursors {
    $aero = [Microsoft.Win32.Registry]::LocalMachine.OpenSubKey('SOFTWARE\Microsoft\Windows\CurrentVersion\Control Panel\Cursors\Schemes')
    $list = if ($aero) { ([string]$aero.GetValue('Windows Aero', '', 'DoNotExpandEnvironmentNames')) -split ',' } else { @() }
    $i = 0
    foreach ($n in $roles.Keys) {
        $file = if ($i -lt $list.Count -and $list[$i] -match '\.(cur|ani)$') { $list[$i] } else { '' }
        [pscustomobject]@{ name = $n; kind = 'ExpandString'; data = $file }
        $i++
    }
    [pscustomobject]@{ name = ''; kind = 'String'; data = 'Windows Aero' }
    [pscustomobject]@{ name = 'Scheme Source'; kind = 'DWord'; data = 2 }
}

# what was in use before; the Windows cursors if nothing was saved or it can't be read
function Get-PreviousCursors {
    if (Test-Path -LiteralPath $backup) {
        try {
            $text = Get-Content -LiteralPath $backup -Raw -Encoding UTF8
            if ([string]::IsNullOrWhiteSpace($text)) { throw 'empty file' }
            $list = ConvertFrom-Json $text      # stored first, so the entries come back one by one
            return $list
        }
        catch { Write-Host 'The saved cursor settings could not be read.' }
    }
    $script:standard = $true
    Get-WindowsCursors
}

$reg = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey($Key)
$schemes = [Microsoft.Win32.Registry]::CurrentUser.CreateSubKey("$Key\Schemes")
try {
    # the settings that are ours right now; people can change single cursors, so check each one
    $ours = @($roles.Keys | Where-Object {
        [Environment]::ExpandEnvironmentVariables([string]$reg.GetValue($_, '')).StartsWith("$Dest\", [StringComparison]::OrdinalIgnoreCase)
    })
    if ($ours -and [string]$reg.GetValue('', '') -eq $name) { $ours += '', 'Scheme Source' }

    if ($Uninstall) {
        if ($ours) {
            $standard = $false
            $old = @(Get-PreviousCursors)
            foreach ($n in $ours) {
                $v = $old | Where-Object { $_.name -eq $n }
                if ($v) {
                    $data = if ($v.kind -eq 'DWord') { [int]$v.data } else { [string]$v.data }
                    $reg.SetValue($n, $data, [Microsoft.Win32.RegistryValueKind]$v.kind)
                }
                else { $reg.DeleteValue($n, $false) }
            }
            if ($standard) { Write-Host 'The standard Windows cursors are back.' }
            else { Write-Host 'Your previous cursors are back.' }
            Update-Cursors
        }
        $schemes.DeleteValue($name, $false)
        # remove only our own files, then the folder if nothing else is in it
        foreach ($f in @($roles.Values) + 'previous-cursors.json') { Remove-Item -LiteralPath (Join-Path $Dest $f) -Force -ErrorAction SilentlyContinue }
        if ((Test-Path -LiteralPath $Dest) -and -not (Get-ChildItem -LiteralPath $Dest -Force)) { Remove-Item -LiteralPath $Dest -Force }
        Write-Host "$name cursors were removed."
        return
    }

    $from = Join-Path $PSScriptRoot 'cursors'
    foreach ($f in $roles.Values) {
        if (-not (Test-Path -LiteralPath (Join-Path $from $f))) { Write-Host 'Some files are missing. Extract the whole zip first, then run Install again.'; exit 1 }
    }
    New-Item -ItemType Directory -Force -Path $Dest | Out-Null
    # remember what is in use now, so uninstalling can bring it back;
    # for cursors that are already ours, keep what was remembered before
    $old = if ($ours) { @(Get-PreviousCursors) } else { @() }
    $have = $reg.GetValueNames()
    $keep = foreach ($n in $saved) {
        if ($ours -contains $n) { $old | Where-Object { $_.name -eq $n } }
        elseif ($have -contains $n) {
            [pscustomobject]@{ name = $n; kind = [string]$reg.GetValueKind($n); data = $reg.GetValue($n, $null, 'DoNotExpandEnvironmentNames') }
        }
    }
    ConvertTo-Json @($keep) | Set-Content -LiteralPath $backup -Encoding UTF8
    foreach ($f in $roles.Values) { Copy-Item -LiteralPath (Join-Path $from $f) -Destination $Dest -Force }
    $schemes.SetValue($name, (($roles.Values | ForEach-Object { Join-Path $Dest $_ }) -join ','), [Microsoft.Win32.RegistryValueKind]::String)
    foreach ($n in $roles.Keys) { $reg.SetValue($n, (Join-Path $Dest $roles[$n]), [Microsoft.Win32.RegistryValueKind]::String) }
    $reg.SetValue('', $name, [Microsoft.Win32.RegistryValueKind]::String)
    $reg.SetValue('Scheme Source', 1, [Microsoft.Win32.RegistryValueKind]::DWord)
    Update-Cursors
    Write-Host "Done. Enjoy your $name cursors!"
}
finally { $schemes.Close(); $reg.Close() }
