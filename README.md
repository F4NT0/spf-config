# My Superfile Windows Configuration

![Platform](https://img.shields.io/badge/platform-Windows-blue)
![License](https://img.shields.io/badge/license-MIT-green)
![Superfile](https://img.shields.io/badge/Superfile-Theme-orange)
![GitHub Dark](https://img.shields.io/badge/theme-GitHub%20Dark-darkgray)

This project contains custom configuration files for **Superfile** (terminal file manager) with a theme based on the colors of the **CLIDOCS** program. The theme follows the GitHub Dark color scheme, providing a consistent and modern appearance.

## 📋 About Superfile

Superfile is a modern and elegant terminal file manager with multiple panels, theme support, Vim-style keybindings, clipboard viewer, and process list. Available for Linux, macOS, and Windows.

## 🎨 CLIDOCS Theme

This theme was created to match the color scheme of the CLIDOCS program, which uses the GitHub Dark theme. The colors were carefully mapped to provide a consistent visual experience between both programs.

### 🎯 Theme Features

- **Color scheme**: GitHub Dark
- **Background**: Very dark gray to reduce eye strain
- **Text**: High contrast for better readability
- **Highlights**: Vibrant colors for important elements
- **Indicators**: Intuitive colors for different states (success, error, warning)

## 📁 Project Files

```
spf-config/
├── README.md                    # This documentation
├── install.bat                  # Quick installer wrapper
├── install-superfile.ps1        # PowerShell installer with TUI
├── clidocs-theme.toml           # Custom theme file
└── superfile-config.toml        # Main configuration file
```

## 🚀 Windows Installation

### Quick Installation (Recommended)

The easiest way to install superfile with this configuration is to use the automated installer:

1. **Download this repository** as a ZIP file or clone it:
   ```bash
   git clone https://github.com/your-username/spf-config.git
   cd spf-config
   ```

2. **Run the installer** - double-click `install.bat` or run:
   ```bash
   .\install.bat
   ```

The installer will:
- ✓ Check if superfile is installed
- ✓ Install superfile automatically (using winget, scoop, or chocolatey)
- ✓ Backup your existing configuration
- ✓ Install the CLIDOCS theme
- ✓ Apply the custom configuration
- ✓ Add superfile to your PowerShell profile
- ✓ Verify the installation

### Manual Installation

If you prefer manual installation or the automated installer doesn't work for your setup:

#### Prerequisites

1. **Superfile installed**: If you don't have Superfile installed yet, follow the official instructions at [superfile.dev](https://superfile.dev/getting-started/installation/)

2. **Verify installation**: Run the command to confirm it's installed:
   ```bash
   spf --version
   ```

#### Step 1: Locate Configuration Directory

On Windows, Superfile configuration files are located at:
```
%LOCALAPPDATA%\superfile\
```

To find the exact path on your system, run:
```bash
spf path-list
```

This will show something like:
```
[Configuration file path]     C:\Users\YOUR_USER\AppData\Local\superfile\config.toml
[Hotkeys file path]           C:\Users\YOUR_USER\AppData\Local\superfile\hotkeys.toml
[Log file path]               C:\Users\YOUR_USER\AppData\Local\superfile\superfile.log
[Configuration directory]    C:\Users\YOUR_USER\AppData\Local\superfile
[Theme directory]             C:\Users\YOUR_USER\AppData\Local\superfile\theme
```

#### Step 2: Backup Current Configuration

Before installing, it's recommended to backup your current configuration:

```bash
copy %LOCALAPPDATA%\superfile\config.toml %LOCALAPPDATA%\superfile\config.toml.backup
```

#### Step 3: Install the Theme

Copy the `clidocs-theme.toml` file to the theme directory:

```bash
copy clidocs-theme.toml %LOCALAPPDATA%\superfile\theme\clidocs-theme.toml
```

#### Step 4: Install the Configuration

Copy the `superfile-config.toml` file to the configuration directory:

```bash
copy superfile-config.toml %LOCALAPPDATA%\superfile\config.toml
```

#### Step 5: Verify Installation

Run Superfile to verify that the theme was loaded correctly:

```bash
spf
```

To test the colors, press `?` to open the help menu. You should see the CLIDOCS theme colors applied.

#### Step 6: Add to PowerShell Profile (Optional)

To make superfile easily accessible in PowerShell, you can add it to your PowerShell profile. The automated installer does this automatically, but for manual installation:

```powershell
# Edit your PowerShell profile
notepad $PROFILE

# Add the following line (if superfile is not already in your PATH):
# $env:Path += ";C:\Path\To\Superfile"
```

After saving, restart your terminal or run:
```powershell
. $PROFILE
```

## 🎨 Defined Color Details

### Base Colors (from CLIDOCS styles.go)

|| Color Name | Hex Code | Usage in CLIDOCS | Superfile Mapping |
||-------------|----------|----------------|---------------------|
|| Main Background | `#0d1117` | Main background | `full_screen_bg`, `file_panel_bg`, `modal_bg` |
|| Main Foreground | `#c9d1d9` | Main text | `full_screen_fg`, `file_panel_fg`, `modal_fg` |
|| Muted Foreground | `#6e7681` | Secondary text | `sidebar_divider` |
|| Accent Color | `#e6edf3` | Highlight color | `file_panel_item_selected_fg`, `sidebar_item_selected_fg` |
|| Accent Blue | `#58a6ff` | Blue for highlights | `file_panel_border_active`, `file_panel_top_path`, `help_menu_hotkey` |
|| Border Color | `#30363d` | Borders | `file_panel_border`, `footer_border` |
|| Orange | `#e8912d` | Indicators/arrows | `sidebar_border_active`, `help_menu_title` |
|| Green | `#3fb950` | Success/confirmation | `file_panel_top_directory_icon`, `footer_border_active`, `modal_confirm_bg`, `correct` |
|| Error | `#ff7b72` | Errors | `modal_cancel_bg`, `error`, `cancel` |

### Complete Color Mapping

#### Full Screen
```toml
full_screen_fg = "#c9d1d9"  # Main text
full_screen_bg = "#0d1117"  # Dark background
```

#### File Panel
```toml
file_panel_fg = "#c9d1d9"              # Item text
file_panel_bg = "#0d1117"              # Panel background
file_panel_border = "#30363d"           # Border color
file_panel_border_active = "#58a6ff"   # Border when active
file_panel_top_directory_icon = "#3fb950"  # Directory icon
file_panel_top_path = "#58a6ff"        # Directory path
file_panel_item_selected_fg = "#e6edf3" # Selected item (text)
file_panel_item_selected_bg = "#0d1117" # Selected item (background)
```

#### Footer
```toml
footer_fg = "#c9d1d9"           # Footer text
footer_bg = "#0d1117"           # Footer background
footer_border = "#30363d"       # Footer border
footer_border_active = "#3fb950"  # Border when active
```

#### Sidebar
```toml
sidebar_fg = "#c9d1d9"              # Sidebar text
sidebar_bg = "#0d1117"              # Sidebar background
sidebar_title = "#58a6ff"           # Sidebar title
sidebar_border = "#0d1117"          # Sidebar border
sidebar_border_active = "#e8912d"   # Border when active
sidebar_item_selected_fg = "#e6edf3"  # Selected item (text)
sidebar_item_selected_bg = "#0d1117"  # Selected item (background)
sidebar_divider = "#6e7681"         # Divider
```

#### Modals
```toml
modal_fg = "#c9d1d9"              # Modal text
modal_bg = "#0d1117"              # Modal background
modal_border_active = "#58a6ff"   # Border when active
modal_cancel_fg = "#0d1117"       # Cancel button text
modal_cancel_bg = "#ff7b72"       # Cancel button background
modal_confirm_fg = "#0d1117"     # Confirm button text
modal_confirm_bg = "#3fb950"      # Confirm button background
```

#### Help Menu
```toml
help_menu_hotkey = "#58a6ff"  # Hotkeys
help_menu_title = "#e8912d"    # Title
```

#### Special
```toml
cursor = "#e6edf3"     # Cursor
correct = "#3fb950"     # Correct/success
error = "#ff7b72"       # Error
hint = "#58a6ff"        # Hint
cancel = "#ff7b72"      # Cancel
```

#### Gradient
```toml
gradient_color = ["#58a6ff", "#e6edf3"]  # Blue to white gradient
```

### Visual Color Palette

```
Background:     #0d1117  █████████████████████████████████████████
Foreground:     #c9d1d9  █████████████████████████████████████████
Muted:          #6e7681  █████████████████████████████████████████
Accent:         #e6edf3  █████████████████████████████████████████
Accent Blue:    #58a6ff  █████████████████████████████████████████
Border:         #30363d  █████████████████████████████████████████
Orange:         #e8912d  █████████████████████████████████████████
Green:          #3fb950  █████████████████████████████████████████
Error:          #ff7b72  █████████████████████████████████████████
```

## ⚙️ Additional Configuration

The `superfile-config.toml` file includes additional settings beyond the theme:

### File Editor
```toml
editor = ""  # Uses $EDITOR or system default
```

### Directory Editor
```toml
dir_editor = ""  # Uses default: explorer (Windows)
```

### Features
```toml
auto_check_update = true           # Check for updates on exit
cd_on_quit = false                 # Change directory on quit
default_open_file_preview = true   # Open preview by default
show_panel_footer_info = true      # Show info in footer
file_size_use_si = false          # Use binary units (KiB, MiB)
transparent_background = false    # Transparent background (false for consistency)
```

## 🔧 Customization

### Modify Colors

To customize the colors, edit the `clidocs-theme.toml` file:

1. Open the file in a text editor
2. Modify the hex values of the desired colors
3. Save the file
4. Restart Superfile

### Add New Theme

If you want to create a new theme based on this one:

1. Copy `clidocs-theme.toml` with a new name
2. Modify the colors as desired
3. Copy to `%LOCALAPPDATA%\superfile\theme\`
4. Update `superfile-config.toml` to use the new theme name

### Revert to Original Theme

To go back to the original theme:

1. Restore the configuration backup:
   ```bash
   copy %LOCALAPPDATA%\superfile\config.toml.backup %LOCALAPPDATA%\superfile\config.toml
   ```

2. Or edit `config.toml` and change `theme = "clidocs-theme"` to the desired theme

## 🛠️ Installer Features

The PowerShell installer (`install-superfile.ps1`) includes:

- **Beautiful TUI**: Interactive terminal user interface with colors and menus
- **Package Manager Detection**: Automatically detects winget, scoop, or chocolatey
- **Flexible Installation**: Choose your preferred package manager
- **Backup Protection**: Automatically backs up existing configuration
- **Error Handling**: Comprehensive error checking and user-friendly messages
- **Verification**: Tests the installation after completion
- **PowerShell Integration**: Automatically adds superfile to your PowerShell profile

### Installer Requirements

- Windows PowerShell 5.1 or later
- One of the following package managers (optional, for automatic superfile installation):
  - winget (Windows Package Manager)
  - scoop
  - chocolatey
- Administrator privileges (may be required for some package managers)

### Running the Installer

**Option 1: Double-click**
- Simply double-click `install.bat` and follow the prompts

**Option 2: Command Line**
```powershell
.\install.bat
```

**Option 3: Direct PowerShell**
```powershell
powershell -ExecutionPolicy Bypass -File .\install-superfile.ps1
```

## 🐛 Troubleshooting

### Theme doesn't load

1. Check if the `clidocs-theme.toml` file is in the correct directory:
   ```
   %LOCALAPPDATA%\superfile\theme\clidocs-theme.toml
   ```

2. Check if the theme name in `config.toml` is correct:
   ```toml
   theme = "clidocs-theme"
   ```

3. Restart Superfile after making changes

### Colors don't appear correctly

1. Check if your terminal supports True Color
2. Try disabling transparency by setting `transparent_background = false`
3. Check for conflicts with other themes or configurations

### Locate configuration files

Use the command `spf path-list` to find all configuration paths on your system.

### Installer Issues

**PowerShell execution policy error**
```powershell
# Run this command to allow script execution for the current session
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
```

**Package manager not found**
- The installer will guide you through manual installation if no package manager is detected
- You can install winget from the Microsoft Store
- Install scoop from https://scoop.sh
- Install chocolatey from https://chocolatey.org

**Permission denied**
- Run PowerShell as Administrator
- Some package managers require elevated privileges

**Script won't run**
- Make sure you're in the correct directory containing the installer files
- Check that `install-superfile.ps1` and `install.bat` are in the same directory as the config files

## 📚 Additional Resources

- **Superfile Documentation**: [https://superfile.dev](https://superfile.dev)
- **Superfile GitHub**: [https://github.com/yorukot/superfile](https://github.com/yorukot/superfile)
- **Theme List**: [https://superfile.dev/list/theme-list](https://superfile.dev/list/theme-list)
- **Custom Theme Guide**: [https://superfile.dev/configure/custom-theme](https://superfile.dev/configure/custom-theme)

## 🤝 Contributing

If you find issues or have suggestions for improvements to this theme:

1. Fork this repository
2. Create a branch for your feature (`git checkout -b feature/new-feature`)
3. Commit your changes (`git commit -m 'Add new feature'`)
4. Push to the branch (`git push origin feature/new-feature`)
5. Open a Pull Request

## 📄 License

This project is provided as is, without warranties. The configuration files can be used and modified freely to configure Superfile.

## 🙏 Acknowledgments

- **Superfile**: For creating an excellent terminal file manager
- **CLIDOCS**: For inspiring the color scheme of this theme
- **GitHub**: For the Dark theme that served as the basis for this project

---

**Note**: This theme was created for personal use and may not be officially supported by the Superfile project. For official themes, consult the theme list on the Superfile website.
