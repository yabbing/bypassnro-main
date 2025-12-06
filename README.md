# Windows OOBE Bypass - USB Version

**No internet required!** Uses local `unattend.xml` file (curl command removed).

## Quick Start (During Windows Setup)

**From the OOBE Screen:**
1. Press `Shift + F10` to open Command Prompt
2. Type: `D:\bypass.cmd` (replace D: with your USB drive letter)
3. Press Enter
4. Done! The script will copy `unattend.xml` and run sysprep automatically
5. Your computer will reboot and skip the OOBE process

**That's it!** No complex commands needed - just run the script.

## USB Setup

1. Copy these 2 files to the root of your USB drive:
   - `bypass.cmd` (the script)
   - `unattend.xml` (your configuration file)

## What This Does

- Skips the entire OOBE process including Microsoft account requirement
- Bypasses ALL questions during setup
- Still allows you to select language, region, and keyboard layout
- Uses local `unattend.xml` file (no internet required)
- Automatically configures Windows with your custom settings

## Important Notes

- ✅ **Curl command removed** - uses local `unattend.xml` file (no internet needed)
- ✅ **Simple to run** - just type the drive letter and `\bypass.cmd` in command prompt
- ✅ **Auto-detects USB drive** - script finds the unattend.xml file automatically
- Make sure both `bypass.cmd` and `unattend.xml` are in the root of the USB drive
- You can customize `unattend.xml` to change user accounts, remove Windows features, etc.

## Customization

Edit `unattend.xml` to customize:
- User account names and passwords
- Windows features to remove
- System settings and preferences
- And much more!



