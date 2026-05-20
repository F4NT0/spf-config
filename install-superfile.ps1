# Superfile Installer with Beautiful TUI
# Installs superfile and applies custom configuration

# Initialize console
$Host.UI.RawUI.WindowTitle = "Superfile Installer"
[Console]::CursorVisible = $false

# Color scheme
$colors = @{
    Background = [ConsoleColor]::Black
    Foreground = [ConsoleColor]::White
    Title = [ConsoleColor]::Cyan
    Success = [ConsoleColor]::Green
    Warning = [ConsoleColor]::Yellow
    Error = [ConsoleColor]::Red
    Info = [ConsoleColor]::Blue
    Accent = [ConsoleColor]::Magenta
    Muted = [ConsoleColor]::DarkGray
}

# Helper functions
function Clear-Console {
    Clear-Host
}

function Write-ColorText {
    param(
        [string]$Text,
        [ConsoleColor]$Color = $colors.Foreground
    )
    Write-Host $Text -ForegroundColor $Color -NoNewline
}

function Write-ColorLine {
    param(
        [string]$Text,
        [ConsoleColor]$Color = $colors.Foreground
    )
    Write-Host $Text -ForegroundColor $Color
}

function Write-Header {
    param([string]$Title)
    Clear-Console
    $width = [Console]::WindowWidth
    $padding = [math]::Max(0, ($width - $Title.Length - 4) / 2)
    
    Write-ColorLine ("=" * $width) $colors.Title
    Write-ColorLine (" " * [math]::Floor($padding) + "  $Title  " + " " * [math]::Ceiling($padding)) $colors.Title
    Write-ColorLine ("=" * $width) $colors.Title
    Write-Host ""
}

function Write-Separator {
    $width = [Console]::WindowWidth
    Write-ColorLine ("-" * $width) $colors.Muted
}

function Show-Menu {
    param(
        [string]$Title,
        [array]$Options,
        [int]$DefaultSelection = 0
    )
    
    $selectedIndex = $DefaultSelection
    
    # Save original console mode
    $originalMode = [Console]::TreatControlCAsInput
    
    do {
        Write-Header $Title
        Write-ColorLine "Use arrow keys to navigate, Enter to select" $colors.Info
        Write-Host ""
        
        for ($i = 0; $i -lt $Options.Count; $i++) {
            if ($i -eq $selectedIndex) {
                Write-ColorText "> " $colors.Accent
                Write-ColorLine $Options[$i] $colors.Accent
            } else {
                Write-ColorText "  " $colors.Muted
                Write-ColorLine $Options[$i] $colors.Foreground
            }
        }
        
        $key = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown,AllowCtrlC")
        
        switch ($key.VirtualKeyCode) {
            38 { # Up arrow
                if ($selectedIndex -gt 0) { $selectedIndex-- }
            }
            40 { # Down arrow
                if ($selectedIndex -lt $Options.Count - 1) { $selectedIndex++ }
            }
            13 { # Enter
                [Console]::TreatControlCAsInput = $originalMode
                return $selectedIndex
            }
            27 { # Escape
                [Console]::TreatControlCAsInput = $originalMode
                return -1
            }
        }
    } while ($true)
}

function Show-Progress {
    param(
        [string]$Activity,
        [string]$Status,
        [int]$PercentComplete
    )
    
    Write-Progress -Activity $Activity -Status $Status -PercentComplete $PercentComplete
}

function Test-Command {
    param([string]$Command)
    try {
        $null = Get-Command $Command -ErrorAction Stop
        return $true
    } catch {
        return $false
    }
}

function Test-SuperfileInstalled {
    return Test-Command "spf"
}

function Install-Superfile {
    Write-Header "Install Superfile"
    Write-ColorLine "Checking available package managers..." $colors.Info
    Write-Host ""
    
    $packageManagers = @()
    
    if (Test-Command "winget") {
        $packageManagers += "winget"
        Write-ColorLine "OK: winget is available" $colors.Success
    } else {
        Write-ColorLine "FAIL: winget is not available" $colors.Error
    }
    
    if (Test-Command "scoop") {
        $packageManagers += "scoop"
        Write-ColorLine "OK: scoop is available" $colors.Success
    } else {
        Write-ColorLine "FAIL: scoop is not available" $colors.Error
    }
    
    if (Test-Command "choco") {
        $packageManagers += "choco"
        Write-ColorLine "OK: chocolatey is available" $colors.Success
    } else {
        Write-ColorLine "FAIL: chocolatey is not available" $colors.Error
    }
    
    Write-Host ""
    
    if ($packageManagers.Count -eq 0) {
        Write-ColorLine "ERROR: No package manager found!" $colors.Error
        Write-ColorLine "Please install one of the following:" $colors.Warning
        Write-ColorLine "  - winget (Windows Package Manager)" $colors.Info
        Write-ColorLine "  - scoop (https://scoop.sh)" $colors.Info
        Write-ColorLine "  - chocolatey (https://chocolatey.org)" $colors.Info
        Write-Host ""
        Write-ColorLine "Press any key to exit..." $colors.Muted
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 1
    }
    
    # Let user choose package manager
    $options = $packageManagers + "Manual installation"
    $selection = Show-Menu "Select Installation Method" $options 0
    
    if ($selection -eq $packageManagers.Count) {
        Write-Header "Manual Installation"
        Write-ColorLine "Please install superfile manually:" $colors.Info
        Write-Host ""
        Write-ColorLine "1. Visit https://superfile.dev/getting-started/installation/" $colors.Info
        Write-ColorLine "2. Download the Windows installer" $colors.Info
        Write-ColorLine "3. Run the installer" $colors.Info
        Write-ColorLine "4. Run this script again" $colors.Info
        Write-Host ""
        Write-ColorLine "Press any key to exit..." $colors.Muted
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 0
    }
    
    $pm = $packageManagers[$selection]
    Write-Host ""
    Write-ColorLine "Installing superfile using $pm..." $colors.Info
    
    try {
        switch ($pm) {
            "winget" {
                $process = Start-Process -FilePath "winget" -ArgumentList "install", "yorukot.superfile", "--accept-package-agreements", "--accept-source-agreements" -PassThru -Wait
                if ($process.ExitCode -ne 0) {
                    throw "winget installation failed with exit code $($process.ExitCode)"
                }
            }
            "scoop" {
                $process = Start-Process -FilePath "scoop" -ArgumentList "install", "superfile" -PassThru -Wait
                if ($process.ExitCode -ne 0) {
                    throw "scoop installation failed with exit code $($process.ExitCode)"
                }
            }
            "choco" {
                $process = Start-Process -FilePath "choco" -ArgumentList "install", "superfile", "-y" -PassThru -Wait
                if ($process.ExitCode -ne 0) {
                    throw "chocolatey installation failed with exit code $($process.ExitCode)"
                }
            }
        }
        
        Write-ColorLine "SUCCESS: Superfile installed successfully!" $colors.Success
        Write-Host ""
        
        # Refresh environment variables
        $env:Path = [System.Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [System.Environment]::GetEnvironmentVariable('Path', 'User')
        
        return $true
    } catch {
        Write-ColorLine "ERROR: Installation failed: $_" $colors.Error
        Write-Host ""
        Write-ColorLine "Press any key to continue..." $colors.Muted
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        return $false
    }
}

function Get-SuperfilePath {
    try {
        $pathOutput = & spf path-list 2>&1
        if ($LASTEXITCODE -eq 0) {
            # Parse the config directory path
            foreach ($line in $pathOutput) {
                if ($line -match "\[Configuration directory\]\s+(.+)") {
                    return $matches[1].Trim()
                }
            }
        }
    } catch {
        # Fallback to default path
    }
    
    # Default Windows path
    return "$env:LOCALAPPDATA\superfile"
}

function Backup-ExistingConfig {
    param([string]$ConfigPath)
    
    $configFile = "$ConfigPath\config.toml"
    
    if (Test-Path $configFile) {
        Write-ColorLine "Backing up existing configuration..." $colors.Info
        $backupPath = "$configFile.backup"
        
        try {
            Copy-Item $configFile $backupPath -Force
            Write-ColorLine "SUCCESS: Backup created at: $backupPath" $colors.Success
            return $true
        } catch {
            Write-ColorLine "WARNING: Could not create backup: $_" $colors.Warning
            return $false
        }
    } else {
        Write-ColorLine "No existing configuration found (fresh installation)" $colors.Info
        return $true
    }
}

function Install-Theme {
    param(
        [string]$ConfigPath,
        [string]$ThemeFile
    )
    
    Write-ColorLine "Installing custom theme..." $colors.Info
    
    $themeDir = "$ConfigPath\theme"
    
    # Create theme directory if it doesn't exist
    if (-not (Test-Path $themeDir)) {
        try {
            New-Item -ItemType Directory -Path $themeDir -Force | Out-Null
            Write-ColorLine "SUCCESS: Created theme directory" $colors.Success
        } catch {
            Write-ColorLine "ERROR: Could not create theme directory: $_" $colors.Error
            return $false
        }
    }
    
    # Copy theme file
    $themeDest = "$themeDir\clidocs-theme.toml"
    
    try {
        Copy-Item $ThemeFile $themeDest -Force
        Write-ColorLine "SUCCESS: Theme installed to: $themeDest" $colors.Success
        return $true
    } catch {
        Write-ColorLine "ERROR: Could not install theme: $_" $colors.Error
        return $false
    }
}

function Install-Config {
    param(
        [string]$ConfigPath,
        [string]$ConfigFile
    )
    
    Write-ColorLine "Installing custom configuration..." $colors.Info
    
    $configDest = "$ConfigPath\config.toml"
    
    try {
        Copy-Item $ConfigFile $configDest -Force
        Write-ColorLine "SUCCESS: Configuration installed to: $configDest" $colors.Success
        return $true
    } catch {
        Write-ColorLine "ERROR: Could not install configuration: $_" $colors.Error
        return $false
    }
}

function Add-ToPowerShellProfile {
    Write-ColorLine "Adding superfile to PowerShell profile..." $colors.Info
    
    # Determine profile location
    $profilePath = $PROFILE.CurrentUserCurrentHost
    
    # Create profile if it doesn't exist
    if (-not (Test-Path $profilePath)) {
        try {
            New-Item -ItemType File -Path $profilePath -Force | Out-Null
            Write-ColorLine "SUCCESS: Created PowerShell profile" $colors.Success
        } catch {
            Write-ColorLine "WARNING: Could not create profile: $_" $colors.Warning
        }
    }
    
    # Check if alias already exists
    $profileContent = Get-Content $profilePath -ErrorAction SilentlyContinue
    
    if ($profileContent -match "Set-Alias\s+-Name\s+spf\s+") {
        Write-ColorLine "INFO: Alias already exists in profile" $colors.Info
        return $true
    }
    
    # Add alias and function
    $aliasScript = @"

# Superfile configuration
if (Get-Command spf -ErrorAction SilentlyContinue) {
    # Superfile is already in PATH
} else {
    # Try to add common installation paths
    $possiblePaths = @(
        "$env:LOCALAPPDATA\Programs\superfile",
        "$env:PROGRAMFILES\superfile",
        "$env:USERPROFILE\scoop\apps\superfile\current"
    )
    
    foreach ($path in $possiblePaths) {
        if (Test-Path $path) {
            $env:Path += ";$path"
            break
        }
    }
}
"@
    
    try {
        Add-Content -Path $profilePath -Value $aliasScript
        Write-ColorLine "SUCCESS: Added to PowerShell profile: $profilePath" $colors.Success
        return $true
    } catch {
        Write-ColorLine "WARNING: Could not add to profile: $_" $colors.Warning
        return $false
    }
}

function Test-Installation {
    Write-ColorLine "Verifying installation..." $colors.Info
    Write-Host ""
    
    # Test if superfile command works
    try {
        $versionOutput = & spf --version 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-ColorLine "OK: Superfile command works" $colors.Success
            Write-ColorLine "    Version: $versionOutput" $colors.Muted
        } else {
            Write-ColorLine "FAIL: Superfile command failed" $colors.Error
            return $false
        }
    } catch {
        Write-ColorLine "FAIL: Superfile command not found" $colors.Error
        return $false
    }
    
    # Test configuration files
    $configPath = Get-SuperfilePath
    $configFile = "$configPath\config.toml"
    $themeFile = "$configPath\theme\clidocs-theme.toml"
    
    if (Test-Path $configFile) {
        Write-ColorLine "OK: Configuration file exists" $colors.Success
    } else {
        Write-ColorLine "FAIL: Configuration file missing" $colors.Error
    }
    
    if (Test-Path $themeFile) {
        Write-ColorLine "OK: Theme file exists" $colors.Success
    } else {
        Write-ColorLine "FAIL: Theme file missing" $colors.Error
    }
    
    return $true
}

function Show-Summary {
    Write-Header "Installation Complete!"
    Write-Host ""
    
    Write-ColorLine "Superfile has been successfully installed and configured!" $colors.Success
    Write-Host ""
    
    Write-ColorLine "Configuration files:" $colors.Info
    $configPath = Get-SuperfilePath
    Write-ColorLine "  Config: $configPath\config.toml" $colors.Muted
    Write-ColorLine "  Theme:  $configPath\theme\clidocs-theme.toml" $colors.Muted
    Write-Host ""
    
    Write-ColorLine "To use superfile:" $colors.Info
    Write-ColorLine "  1. Restart your terminal or run: . `$PROFILE" $colors.Muted
    Write-ColorLine "  2. Run: spf" $colors.Muted
    Write-Host ""
    
    Write-ColorLine "For help and documentation:" $colors.Info
    Write-ColorLine "  - Press '?' inside superfile for keybindings" $colors.Muted
    Write-ColorLine "  - Visit https://superfile.dev for documentation" $colors.Muted
    Write-Host ""
    
    Write-ColorLine "Press any key to exit..." $colors.Muted
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
}

function Show-Welcome {
    Write-Header "Superfile Installer"
    
    Write-ColorLine "This script will:" $colors.Info
    Write-ColorLine "  1. Check if superfile is installed" $colors.Muted
    Write-ColorLine "  2. Install superfile if needed" $colors.Muted
    Write-ColorLine "  3. Backup existing configuration" $colors.Muted
    Write-ColorLine "  4. Install custom CLIDOCS theme" $colors.Muted
    Write-ColorLine "  5. Apply custom configuration" $colors.Muted
    Write-ColorLine "  6. Add to PowerShell profile" $colors.Muted
    Write-Host ""
    
    Write-ColorLine "Theme: CLIDOCS (GitHub Dark color scheme)" $colors.Accent
    Write-Host ""
    
    $options = @("Continue", "Exit")
    $selection = Show-Menu "Ready to Install?" $options 0
    
    if ($selection -eq 1) {
        Clear-Console
        [Console]::CursorVisible = $true
        exit 0
    }
}

# Main execution
try {
    # Set up console for TUI
    $Host.UI.RawUI.BackgroundColor = $colors.Background
    $Host.UI.RawUI.ForegroundColor = $colors.Foreground
    Clear-Console
    
    # Show welcome screen
    Show-Welcome
    
    # Get script directory
    $scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
    $themeFile = "$scriptDir\clidocs-theme.toml"
    $configFile = "$scriptDir\superfile-config.toml"
    
    # Check if required files exist
    if (-not (Test-Path $themeFile)) {
        Write-Header "Error"
        Write-ColorLine "ERROR: Theme file not found: $themeFile" $colors.Error
        Write-ColorLine "Please ensure clidocs-theme.toml is in the same directory as this script." $colors.Warning
        Write-Host ""
        Write-ColorLine "Press any key to exit..." $colors.Muted
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 1
    }
    
    if (-not (Test-Path $configFile)) {
        Write-Header "Error"
        Write-ColorLine "ERROR: Configuration file not found: $configFile" $colors.Error
        Write-ColorLine "Please ensure superfile-config.toml is in the same directory as this script." $colors.Warning
        Write-Host ""
        Write-ColorLine "Press any key to exit..." $colors.Muted
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        exit 1
    }
    
    # Check if superfile is installed
    Write-Header "Checking Installation"
    
    if (Test-SuperfileInstalled) {
        Write-ColorLine "SUCCESS: Superfile is already installed" $colors.Success
        Write-Host ""
        Write-ColorLine "Press any key to continue with configuration..." $colors.Muted
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    } else {
        Write-ColorLine "INFO: Superfile is not installed" $colors.Info
        Write-Host ""
        Write-ColorLine "Press any key to start installation..." $colors.Muted
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
        
        # Install superfile
        if (-not (Install-Superfile)) {
            Write-Header "Installation Failed"
            Write-ColorLine "Could not install superfile. Please install manually and run this script again." $colors.Error
            Write-Host ""
            Write-ColorLine "Press any key to exit..." $colors.Muted
            $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
            exit 1
        }
        
        Write-Host ""
        Write-ColorLine "Press any key to continue with configuration..." $colors.Muted
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    }
    
    # Get superfile configuration path
    $configPath = Get-SuperfilePath
    
    # Create config directory if it doesn't exist
    if (-not (Test-Path $configPath)) {
        try {
            New-Item -ItemType Directory -Path $configPath -Force | Out-Null
            Write-ColorLine "SUCCESS: Created configuration directory" $colors.Success
        } catch {
            Write-Header "Error"
            Write-ColorLine "ERROR: Could not create configuration directory: $_" $colors.Error
            Write-Host ""
            Write-ColorLine "Press any key to exit..." $colors.Muted
            $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
            exit 1
        }
    }
    
    Write-Header "Configuring Superfile"
    Write-ColorLine "Configuration path: $configPath" $colors.Info
    Write-Host ""
    
    # Backup existing configuration
    Backup-ExistingConfig $configPath
    Write-Host ""
    
    # Install theme
    if (-not (Install-Theme $configPath $themeFile)) {
        Write-Host ""
        Write-ColorLine "Press any key to continue..." $colors.Muted
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    }
    Write-Host ""
    
    # Install configuration
    if (-not (Install-Config $configPath $configFile)) {
        Write-Host ""
        Write-ColorLine "Press any key to continue..." $colors.Muted
        $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    }
    Write-Host ""
    
    # Add to PowerShell profile
    Add-ToPowerShellProfile
    Write-Host ""
    
    # Test installation
    Write-Header "Verification"
    Test-Installation
    Write-Host ""
    
    # Show summary
    Show-Summary
    
} catch {
    Write-Header "Unexpected Error"
    Write-ColorLine "ERROR: An unexpected error occurred: $_" $colors.Error
    Write-ColorLine "Stack trace: $($_.ScriptStackTrace)" $colors.Muted
    Write-Host ""
    Write-ColorLine "Press any key to exit..." $colors.Muted
    $null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    exit 1
} finally {
    [Console]::CursorVisible = $true
}
