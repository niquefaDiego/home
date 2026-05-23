$ErrorActionPreference = 'Stop'

function Print-Success {
    " " + [char]::ConvertFromUtf32(0x2705) + " " + $args[0]
}

function Panic {
    Write-Error $args[0]
    exit 0
}

function Ensure-Installed {
    param (
        [Parameter(Mandatory=$true)] [string]$Executable,
        [Parameter(Mandatory=$true)] [scriptblock]$InstallScript
    )
    $Command = Get-Command $Executable -ErrorAction SilentlyContinue
    if (!$Command) {
        Write-Host "Installing $Executable..."
        & $InstallScript
        $Command = Get-Command $Executable -ErrorAction SilentlyContinue
    }

    # Reload environment variables
    $env:PATH = [System.Environment]::GetEnvironmentVariable("PATH","Machine") + ";" +
                [System.Environment]::GetEnvironmentVariable("PATH","User")

    if (!$Command) {
        Panic "$Executable not found after installing"
    }

    $ExecutablePath = $Command.Source
    $SpacesCount = 30 - $Executable.Length
    $Spaces = New-Object String(' ', $SpacesCount)
    Print-Success "$Executable $Spaces$ExecutablePath"
}

function Install-Scoop {
    Ensure-Installed -Executable "scoop" -InstallScript {
        Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
        Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
    }
}

function Install-Ripgrep {
    Ensure-Installed "rg" { scoop install ripgrep }
}

function Install-Bat {
    Ensure-Installed "bat" { scoop install bat }
}

function Install-Tree-Sitter-CLI {
    Ensure-Installed -Executable "tree-sitter" -InstallScript { scoop install tree-sitter }
}

function Install-Python {
    # Remove the Python app execution aliases that takes you to the Microsoft Store.
    Remove-Item "$env:LOCALAPPDATA\Microsoft\WindowsApps\python*.exe" -Force
    Ensure-Installed -Executable "python" -InstallScript { winget install Python.Python.3.9 }

}

function Sync-Neovim-Config {
    $sourcePath = Join-Path $PSScriptRoot "../.config/nvim"
    $destinationPath = Join-Path $PSScriptRoot "../AppData/Local/nvim"

    if (Test-Path $destinationPath) {
        Remove-Item -Path $destinationPath -Recurse -Force
    }

    New-Item -ItemType Directory -Force -Path $destinationPath | Out-Null
    Copy-Item -Path "$sourcePath\*" -Destination $destinationPath -Recurse -Force
    Print-Success "Synced nvim config"
}

Install-Scoop
Install-Ripgrep
Install-Bat
Install-Tree-Sitter-CLI
Install-Python
Sync-Neovim-Config
