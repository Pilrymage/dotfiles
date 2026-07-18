# Shared profile for Windows PowerShell and PowerShell 7.

$xdgDefaults = @{
    XDG_CONFIG_HOME = '.config'
    XDG_DATA_HOME   = '.local\share'
    XDG_CACHE_HOME  = '.cache'
    XDG_STATE_HOME  = '.local\state'
}
foreach ($name in $xdgDefaults.Keys) {
    $currentValue = [Environment]::GetEnvironmentVariable($name, 'Process')
    if ([string]::IsNullOrWhiteSpace($currentValue)) {
        $value = Join-Path $HOME $xdgDefaults[$name]
        [Environment]::SetEnvironmentVariable($name, $value, 'Process')
    }
}
Remove-Variable name, currentValue, value -ErrorAction SilentlyContinue

$localBin = Join-Path $HOME '.local\bin'
$pathItems = @($env:Path -split [IO.Path]::PathSeparator)
if ((Test-Path -LiteralPath $localBin) -and ($pathItems -notcontains $localBin)) {
    $env:Path = $localBin + [IO.Path]::PathSeparator + $env:Path
}
Remove-Variable localBin, pathItems -ErrorAction SilentlyContinue

$nvimCommand = Get-Command -Name nvim -ErrorAction SilentlyContinue
if ($null -ne $nvimCommand) {
    $env:EDITOR = 'nvim'
    $env:VISUAL = 'nvim'
    Set-Alias -Name vim -Value nvim
}
Remove-Variable nvimCommand -ErrorAction SilentlyContinue

if (Get-Module -ListAvailable -Name PSReadLine) {
    Import-Module -Name PSReadLine -ErrorAction SilentlyContinue
    if (Get-Command -Name Set-PSReadLineOption -ErrorAction SilentlyContinue) {
        try {
            Set-PSReadLineOption -EditMode Emacs -ErrorAction Stop
        } catch {
            # Some redirected or non-console hosts cannot configure PSReadLine.
        }
    }
}

if (Get-Module -ListAvailable -Name PSFzf) {
    Import-Module -Name PSFzf -ErrorAction SilentlyContinue
    if (Get-Command -Name Set-PsFzfOption -ErrorAction SilentlyContinue) {
        Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r' -TabExpansion
    }
}

$scoopCurl = Join-Path $HOME 'scoop\shims\curl.exe'
if (Test-Path -LiteralPath $scoopCurl) {
    Set-Alias -Name scurl -Value $scoopCurl
}
Remove-Variable scoopCurl -ErrorAction SilentlyContinue

function Enable-LocalProxy {
    [CmdletBinding()]
    param([string]$Uri = $env:LOCAL_PROXY_URL)

    if ([string]::IsNullOrWhiteSpace($Uri)) {
        throw 'Usage: proxy_on <url> (or set LOCAL_PROXY_URL)'
    }

    foreach ($name in @('http_proxy', 'https_proxy', 'all_proxy',
            'HTTP_PROXY', 'HTTPS_PROXY', 'ALL_PROXY')) {
        Set-Item -Path "Env:$name" -Value $Uri
    }
}

function Disable-LocalProxy {
    [CmdletBinding()]
    param()

    foreach ($name in @('http_proxy', 'https_proxy', 'all_proxy',
            'HTTP_PROXY', 'HTTPS_PROXY', 'ALL_PROXY')) {
        Remove-Item -Path "Env:$name" -ErrorAction SilentlyContinue
    }
}

Set-Alias -Name proxy_on -Value Enable-LocalProxy
Set-Alias -Name proxy_off -Value Disable-LocalProxy

$localProfile = Join-Path $PSScriptRoot 'Local.ps1'
if (Test-Path -LiteralPath $localProfile) {
    . $localProfile
}
Remove-Variable localProfile -ErrorAction SilentlyContinue
