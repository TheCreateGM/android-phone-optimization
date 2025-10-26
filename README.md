# Android Phone Optimization Scripts

## Overview

This repository contains a collection of Android phone optimization and privacy enhancement scripts designed for various smartphone manufacturers. Each script is tailored to work with specific manufacturer interfaces and Android versions, using ADB (Android Debug Bridge) to modify system settings and remove bloatware.

## Supported Devices

The following manufacturers and their respective UI systems are supported:

- **Asus** - ROG/Zenfone (ZenUI / ROG UI) - `asus.sh`
- **Honor** - Magic UI / Android 12+ - `honor.sh`
- **Huawei** - EMUI / HarmonyOS - `huawei.sh`
- **Motorola/Lenovo** - Android 10+ - `motorola.sh`
- **Nokia** - Stock Android 12+ - `nokia.sh`
- **OnePlus** - OxygenOS 16 / Android 16+ - `oneplus.sh`
- **Oppo** - ColorOS 14 / Android 14+ - `oppo.sh`
- **Google Pixel** - Stock Android 12+ - `pixel.sh`
- **Realme** - Realme UI 5.0 / Android 14+ - `realme.sh`
- **Samsung** - One UI 8.0 / Android 16+ - `samsung.sh`
- **Sony** - Xperia devices - `sony.sh`
- **Vivo** - Funtouch OS / OriginOS - `vivo.sh`
- **Xiaomi** - MIUI / HyperOS - `xiaomi.sh`

## Features

All scripts provide the following optimizations:

### Debloating
- Removes manufacturer bloatware and pre-installed applications
- Disables unnecessary system services
- Removes redundant apps (games, marketing tools, duplicate browsers, etc.)
- Disables telemetry and analytics services

### Privacy Enhancement
- Installs RethinkDNS for ad and tracker blocking
- Configures private DNS settings
- Revokes unnecessary permissions from system apps
- Reduces data collection by system services

### Performance Optimization
- Reduces animation scales for faster UI response
- Optimizes background process limits
- Trims filesystem for faster storage I/O
- Clears system and application caches
- Adjusts CPU and GPU settings for better performance

### Battery Life Improvement
- Implements aggressive battery saving measures
- Disables unnecessary background services
- Optimizes WiFi scanning behavior
- Reduces location service usage

### User Interface
- Installs KISS Launcher as a minimal, fast alternative launcher
- Enables dark mode system-wide
- Reduces visual effects for cleaner interface

## Prerequisites

### Required Software
1. **ADB (Android Debug Bridge)** - Part of Android SDK Platform Tools
2. **curl** - For downloading necessary APK files

### Device Requirements
1. Android phone with USB debugging enabled
2. USB cable for connecting phone to computer
3. Authorized USB debugging connection

## Installation

### Step 1: Install ADB
Download and install Android SDK Platform Tools from the official Android developer website. Ensure ADB is added to your system PATH.

### Step 2: Enable USB Debugging
On your Android phone:
1. Go to Settings > About Phone
2. Tap "Build Number" 7 times to enable Developer Options
3. Go to Settings > Developer Options
4. Enable "USB Debugging"

### Step 3: Connect Your Device
1. Connect your phone to your computer via USB cable
2. Authorize the USB debugging connection on your phone when prompted

### Step 4: Verify Connection
```bash
adb devices
```
You should see your device listed with "device" status.

## Usage

### Running the Optimization Script

Execute the script corresponding to your phone manufacturer:

```bash
bash xiaomi.sh
```

The script will:
1. Verify ADB and curl are installed
2. Check device connection
3. Proceed with optimization steps
4. Display progress and completion status

### Restoring Original Settings

To revert changes and restore original settings:

```bash
bash xiaomi.sh restore
```

This will:
- Re-enable commonly used system applications
- Restore default performance settings
- Reset animation scales to normal
- Restore network and location settings

Note: KISS Launcher and RethinkDNS must be uninstalled manually if desired.

## What Gets Modified

### Disabled Applications
Each script disables manufacturer-specific bloatware, which typically includes:
- Pre-installed games and gaming services
- Manufacturer app stores and services
- Voice assistants (Bixby, Google Assistant, etc.)
- Marketing and promotional apps
- Duplicate browsers and communication apps
- Cloud services and synchronization tools

### Installed Applications
The scripts install two key applications:
- **KISS Launcher** - Minimal, fast launcher alternative
- **RethinkDNS** - Privacy-focused DNS and firewall application

### System Settings Modified
- Animation scales reduced to 0.5x
- Private DNS configured
- Battery saver constants adjusted
- Background process limits set
- Location services optimized
- Auto-sync settings modified
- WiFi scanning behavior adjusted

## Post-Optimization Recommendations

After running the script:

1. **Reboot your phone** to apply all changes
2. **Set KISS Launcher** as your default home application
3. **Configure RethinkDNS** and start its firewall service
4. **Re-enable location services** from quick settings when needed
5. **Review disabled apps** and re-enable any you need

## Important Notes

### Backup Considerations
- Consider creating a backup before running these scripts
- Take note of any important data in apps that will be disabled
- Save any authentication tokens or login credentials

### Compatibility
- Scripts are version-specific to manufacturer UI versions
- Older or newer versions may have different package names
- Some features may not work on all device models

### Reversibility
- Most changes can be reversed using the restore function
- Manually installed apps (KISS Launcher, RethinkDNS) must be uninstalled separately
- System settings are restored to default values, not your previous custom settings

### Safety
- Scripts use safe disable methods (pm disable-user) rather than uninstall
- Changes apply to current user only (user 0)
- System integrity is maintained

## Troubleshooting

### Device Not Detected
- Ensure USB debugging is enabled
- Try different USB ports or cables
- Revoke and re-authorize USB debugging on the phone

### ADB Not Found
- Verify ADB is installed correctly
- Check that ADB is in your system PATH
- Restart terminal after installation

### Permission Denied Errors
- Ensure USB debugging authorization is granted on the phone
- Try running with elevated permissions if required by your system
- Verify the ADB daemon is running properly

### Apps Not Installing
- Check internet connection for downloading APKs
- Verify sufficient storage space on device
- Ensure "Install from Unknown Sources" is enabled if prompted

## Contributing

When contributing improvements or adding support for new devices:
- Test thoroughly on actual hardware
- Document any device-specific quirks
- Maintain the existing script structure
- Include version information for targeted UI versions

## Disclaimer

These scripts modify system settings and disable system applications. While designed to be safe and reversible, use them at your own risk. The authors are not responsible for any issues that may arise from using these scripts. Always ensure you have backups of important data before proceeding.

## License

These scripts are provided as-is for educational and optimization purposes. Users are responsible for compliance with their device manufacturer's terms of service and warranty conditions.
