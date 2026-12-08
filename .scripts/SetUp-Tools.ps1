# Requires Windows Package Manager (App Installer).

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false

function Update-SessionPath {
    $paths = @(
        [Environment]::GetEnvironmentVariable('Path', 'Machine')
        [Environment]::GetEnvironmentVariable('Path', 'User')
        $env:Path
    )

    # Keep session-only entries while picking up installer changes.
    $env:Path = (($paths -join ';') -split ';' |
        Where-Object { -not [string]::IsNullOrWhiteSpace($_) } |
        Select-Object -Unique) -join ';'
}

function Get-InstalledApplication {
    param (
        [Parameter(Mandatory = $true)]
        [string]$Executable
    )

    $command = Get-Command $Executable -CommandType Application `
        -ErrorAction SilentlyContinue | Select-Object -First 1

    if ($command -and $Executable -eq 'python.exe') {
        $storeAlias = Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\python.exe'
        if ($command.Path -eq $storeAlias) {
            # Do not mistake the App Installer shortcut for an interpreter.
            return
        }
    }

    return $command
}

function Ensure-Installed {
    param (
        [Parameter(Mandatory = $true)]
        [string]$Executable,

        [Parameter(Mandatory = $true)]
        [string]$PackageId
    )

    $command = Get-InstalledApplication -Executable $Executable
    if (-not $command) {
        Write-Host "Installing $PackageId..."
        & $script:WingetPath install --id $PackageId --exact --source winget --no-upgrade |
            Out-Host
        $installExitCode = $LASTEXITCODE

        if ($installExitCode -ne 0) {
            throw "WinGet failed to install $PackageId (exit code $installExitCode). See its output above."
        }

        Update-SessionPath
        $command = Get-InstalledApplication -Executable $Executable
    }

    if (-not $command) {
        $message = "$Executable is not available on PATH after installing $PackageId."
        if ($Executable -eq 'python.exe') {
            $message += ' Check PATH and disable the App Installer Python shortcuts in Settings > Apps > Advanced app settings > App execution aliases.'
        }
        throw $message
    }

    Write-Host ('[OK] {0,-30} {1}' -f $Executable, $command.Path)
}

function Copy-NeovimConfig {
    param (
        [Parameter(Mandatory = $true)] [string]$Source,
        [Parameter(Mandatory = $true)] [string]$Destination
    )

    if (-not (Test-Path -LiteralPath $Source -PathType Container)) {
        throw "Neovim config directory does not exist: $Source"
    }

    $sourceDirectory = Get-Item -LiteralPath $Source
    $destinationFullPath = [IO.Path]::GetFullPath($Destination).TrimEnd('\')
    $sourceFullPath = $sourceDirectory.FullName.TrimEnd('\')
    if ($destinationFullPath -eq $sourceFullPath -or
        $destinationFullPath.StartsWith($sourceFullPath + '\', [StringComparison]::OrdinalIgnoreCase)) {
        throw 'The Neovim destination must not be the source directory or one of its descendants.'
    }

    New-Item -ItemType Directory -Path $Destination -Force | Out-Null
    # Overlay existing files; do not delete unrelated configuration.
    Get-ChildItem -LiteralPath $Source -Force | Copy-Item -Destination $Destination -Recurse -Force
    Write-Host "[OK] Copied Neovim config to $Destination"
}

Update-SessionPath
$wingetCommand = Get-Command winget.exe -CommandType Application -ErrorAction SilentlyContinue
if (-not $wingetCommand) {
    throw 'WinGet is required. Install or update App Installer from the Microsoft Store, then reopen PowerShell.'
}
$script:WingetPath = $wingetCommand.Path

$packages = @(
    @{ Executable = 'rg.exe'; PackageId = 'BurntSushi.ripgrep.MSVC' }
    @{ Executable = 'bat.exe'; PackageId = 'sharkdp.bat' }
    @{ Executable = 'glow.exe'; PackageId = 'charmbracelet.glow' }
    @{ Executable = 'tree-sitter.exe'; PackageId = 'tree-sitter.tree-sitter-cli' }
    # Preserves the original version choice; Python 3.9 is end-of-life.
    @{ Executable = 'python.exe'; PackageId = 'Python.Python.3.9' }
)

foreach ($package in $packages) {
    Ensure-Installed @package
}

$neovimConfigSource = (Join-Path $PSScriptRoot '..\.config\nvim')
Copy-NeovimConfig -Source $neovimConfigSource -Destination (Join-Path $env:LOCALAPPDATA 'nvim')

