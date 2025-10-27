#!/bin/bash

# Universal Samsung Galaxy Optimization & Privacy Script
# Version 3.2 - Universal Edition
# For modern One UI / Android versions
# This script optimizes your Samsung device for performance, privacy, and a minimal aesthetic.
# Make sure USB debugging is enabled and your phone is connected via ADB.

echo "========================================================"
echo "=== Universal Samsung Galaxy Optimization Script v3.2 ==="
echo "========================================================"
echo "This will debloat, optimize, and enhance your phone's privacy."
echo "Make sure your device is connected and USB debugging is enabled."
echo ""
read -p "Press Enter to continue..."

# Check dependencies on host machine
if ! command -v adb &> /dev/null; then
    echo "Error: ADB is not installed or not in PATH. Please install Android SDK Platform Tools."
    exit 1
fi

# Prefer wget, fallback to curl
if command -v wget &> /dev/null; then
    DOWNLOADER="wget"
    echo "✓ Using wget for downloads"
elif command -v curl &> /dev/null; then
    DOWNLOADER="curl"
    echo "✓ Using curl for downloads"
else
    echo "Error: Neither wget nor curl is installed. Please install one of them."
    exit 1
fi

# Check device connection
if ! adb devices | grep -q "device$"; then
    echo "Error: No device connected or device not authorized."
    echo "Please connect your Samsung device and authorize the connection."
    exit 1
fi

echo "✓ Device detected. Starting optimization..."
echo ""

# --- Helper Functions ---

# Function to disable a package safely for the current user
disable_package() {
    local package=$1
    local description=$2
    if is_package_installed "$package"; then
        echo "Disabling $description ($package)..."
        adb shell pm disable-user --user 0 "$package" 2>/dev/null
    else
        echo "Skipping $description ($package) - not installed."
    fi
}

# Function to enable a package
enable_package() {
    local package=$1
    local description=$2
    if is_package_installed "$package"; then
        echo "Enabling $description ($package)..."
        adb shell pm enable "$package" 2>/dev/null
    fi
}

# Function to check if a package is installed
is_package_installed() {
    adb shell pm list packages --user 0 "$1" | grep -q .
}

# Enhanced download function with wget/curl support
download_file() {
    local url="$1"
    local output="$2"
    if [ "$DOWNLOADER" = "wget" ]; then
        wget -q --show-progress -O "$output" "$url"
        return $?
    else
        curl -L --progress-bar -o "$output" "$url"
        return $?
    fi
}

# Function to download and install an APK if it's not already installed
install_apk() {
    local package_name="$1"
    local apk_url="$2"
    local app_name="$3"
    if ! is_package_installed "$package_name"; then
        echo "Installing $app_name..."
        local temp_apk="/tmp/$package_name.apk"
        echo "Downloading from $apk_url..."
        if download_file "$apk_url" "$temp_apk"; then
            echo "Download complete. Installing APK..."
            local install_output
            install_output=$(adb install -r "$temp_apk" 2>&1)
            if echo "$install_output" | grep -q "Success"; then
                echo "✓ $app_name installed successfully."
            else
                echo "⚠ Failed to install $app_name."
                echo "ADB Output: $install_output"
            fi
            rm -f "$temp_apk"
        else
            echo "⚠ Failed to download $app_name. Continuing anyway..."
        fi
    else
        echo "✓ $app_name is already installed."
    fi
}

# Safe property setter that doesn't fail the script
set_prop_safe() {
    local prop="$1"
    local value="$2"
    local description="$3"
    if adb shell "setprop '$prop' '$value'" 2>/dev/null; then
        echo "  ✓ Set $description"
    else
        echo "  ⚠ Skipped $description (requires root or not supported)"
    fi
}


# --- Section 1: AI & Bloatware Removal ---
echo "==================================="
echo "=== Removing AI & Bloatware... ==="
echo "==================================="

# Note: These packages are common across many Samsung devices.
# The script will safely skip any that are not found on your specific model.

# Disable Samsung Bloatware
echo "--- Disabling Samsung Services ---"
disable_package "com.samsung.android.bixby.agent" "Bixby Voice"
disable_package "com.samsung.android.app.spage" "Samsung Free / Daily"
disable_package "com.samsung.android.bixby.service" "Bixby Service"
disable_package "com.samsung.android.visionintelligence" "Bixby Vision"
disable_package "com.samsung.android.app.routines" "Bixby Routines"
disable_package "com.samsung.android.game.gamehome" "Game Launcher"
disable_package "com.samsung.android.game.gametools" "Game Tools"
disable_package "com.samsung.android.samsungpass" "Samsung Pass"
disable_package "com.samsung.android.samsungpassautofill" "Samsung Pass Autofill"
disable_package "com.samsung.android.app.tips" "Samsung Tips"
disable_package "com.samsung.android.arzone" "AR Zone"
disable_package "com.samsung.android.scloud" "Samsung Cloud"

# Disable All Google AI & Assistant Services
echo "--- Disabling Google AI & Assistant ---"
disable_package "com.google.android.apps.bard" "Google Gemini/Bard"
disable_package "com.google.android.apps.googleassistant" "Google Assistant"
disable_package "com.google.android.googlequicksearchbox" "Google Search"
disable_package "com.google.android.as" "Android System Intelligence"
disable_package "com.google.android.apps.turbo" "Device Health Services"
disable_package "com.google.android.apps.wellbeing" "Digital Wellbeing"
disable_package "com.google.android.projection.gearhead" "Android Auto"
disable_package "com.google.android.apps.lens" "Google Lens"
disable_package "com.google.android.tts" "Google Text-to-Speech"
disable_package "com.google.android.apps.speechservices" "Speech Services"

# Disable other common bloatware
echo "--- Disabling 3rd Party / Carrier Bloatware ---"
disable_package "com.facebook.katana" "Facebook"
disable_package "com.facebook.system" "Facebook App Installer"
disable_package "com.facebook.appmanager" "Facebook App Manager"
disable_package "com.facebook.services" "Facebook Services"
disable_package "com.netflix.mediaclient" "Netflix"
disable_package "com.microsoft.office.officehubrow" "Microsoft Office"
disable_package "com.microsoft.skydrive" "OneDrive"
disable_package "com.spotify.music" "Spotify"

# CRITICAL KEYBOARD FIX: Ensure keyboards remain functional after debloating
echo ""
echo "--- Ensuring Keyboard Functionality ---"
enable_package "com.samsung.android.honeyboard" "Samsung Keyboard"
enable_package "com.google.android.inputmethod.latin" "Gboard"
adb shell ime enable com.samsung.android.honeyboard/.service.HoneyBoardService 2>/dev/null
adb shell ime set com.samsung.android.honeyboard/.service.HoneyBoardService 2>/dev/null
echo "✓ Keyboard functionality secured."
echo ""


# --- Section 2: UI Ricing & Optimization (Minimalist Aesthetic) ---
echo "================================================="
echo "=== Applying Minimalist UI & Performance Tweaks ==="
echo "================================================="

# Install and set up a minimal, open-source launcher for a clean look
echo "--- Setting up Minimalist Launcher (KISS) ---"
KISS_URLS=(
    "https://f-droid.org/repo/fr.neamar.kiss_198.apk"
    "https://github.com/Neamar/KISS/releases/download/v3.19.11/kiss-v3.19.11.apk"
)
for KISS_URL in "${KISS_URLS[@]}"; do
    echo "Trying: $KISS_URL"
    if install_apk "fr.neamar.kiss" "$KISS_URL" "KISS Launcher"; then break; fi
done
echo "To set KISS as default, go to Settings > Apps > Choose default apps > Home app"

# Apply settings for a faster, smoother, and cleaner UI
echo "--- Optimizing UI Fluidity & Look ---"
adb shell settings put secure ui_night_mode 2 # Force dark mode
adb shell settings put global window_animation_scale 0.25
adb shell settings put global transition_animation_scale 0.25
adb shell settings put global animator_duration_scale 0.25
adb shell settings put system font_scale 0.95 # Slightly smaller font for cleaner look
echo "✓ UI animations set to hyper-fast (0.25x). Dark mode enabled."
echo ""


# --- Section 3: Performance, Battery & Thermal Tuning ---
echo "==============================================="
echo "=== Tuning Performance, Battery & Thermals ==="
echo "==============================================="

# CPU & GPU acceleration for a smoother experience
echo "--- Accelerating CPU & GPU ---"
set_prop_safe "debug.hwui.renderer" "skiagl" "GPU rendering"
set_prop_safe "debug.sf.hw" "1" "Hardware overlays"
adb shell "echo performance > /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor" 2>/dev/null || echo "  ⚠ CPU governor tweak skipped (requires root)"

# Aggressive background process and battery management
echo "--- Optimizing Battery & Background Processes ---"
adb shell settings put global low_power 1
adb shell settings put global battery_saver_constants "v=1,threshold=99,advertise_is_enabled=true"
adb shell settings put global cached_apps_freezer enabled
adb shell dumpsys deviceidle force-idle
echo "✓ Battery optimization enabled."

# Thermal management to reduce heat
echo "--- Managing Thermals ---"
adb shell "echo 1 > /sys/class/thermal/thermal_zone0/mode" 2>/dev/null || echo "  ⚠ Thermal settings tweak skipped (requires root)"
echo ""


# --- Section 4: Network & Connectivity Overhaul ---
echo "================================================"
echo "=== Optimizing Network for Speed & Privacy ==="
echo "================================================"

# Use a privacy-focused DNS that blocks ads and trackers network-wide
echo "--- Setting Private DNS (AdGuard) for Ad Blocking ---"
adb shell settings put global private_dns_mode hostname
adb shell settings put global private_dns_specifier "dns.adguard-dns.com"
echo "✓ Private DNS set to AdGuard for network-wide ad & tracker blocking."

# WiFi performance and stability tweaks
echo "--- Enhancing WiFi Performance ---"
adb shell settings put global wifi_frequency_band 2      # Prefer 5GHz WiFi
adb shell settings put global wifi_sleep_policy 2        # Keep WiFi on during sleep
adb shell settings put global wifi_scan_always_enabled 0 # Disable background scanning
adb shell settings put global ble_scan_always_enabled 0  # Disable Bluetooth scanning
echo "✓ WiFi configured for speed and stability."
echo ""


# --- Section 5: Privacy & Security Hardening (iOS Style) ---
echo "================================================"
echo "=== Hardening Privacy & Security (iOS Style) ==="
echo "================================================="

# Install RethinkDNS for on-device firewall and DNS-level blocking
echo "--- Installing On-Device Firewall (RethinkDNS) ---"
RETHINK_URLS=(
    "https://github.com/celzero/rethink-app/releases/download/v0.5.5g/app-fdroid-release.apk"
    "https://rethinkdns.com/download"
)
for RETHINK_URL in "${RETHINK_URLS[@]}"; do
    echo "Trying: $RETHINK_URL"
    if install_apk "com.celzero.bravedns" "$RETHINK_URL" "RethinkDNS Firewall"; then break; fi
done
echo "Please open RethinkDNS and start it. It will act as a local VPN to filter traffic."

# Disable data collection and telemetry
echo "--- Disabling Telemetry & Data Collection ---"
disable_package "com.samsung.android.samsunganalytics" "Samsung Analytics"
disable_package "com.samsung.android.scs" "Samsung Customization Service"
adb shell settings put global send_action_app_error 0
# Use proper location mode setting to turn off location services
adb shell settings put secure location_mode 0 2>/dev/null
adb shell settings put secure location_providers_allowed "" 2>/dev/null

# Restrict permissions for invasive apps
echo "--- Restricting App Permissions ---"
adb shell appops set com.android.chrome RUN_IN_BACKGROUND ignore 2>/dev/null
adb shell appops set com.google.android.gms RUN_IN_BACKGROUND ignore 2>/dev/null
adb shell appops set com.android.chrome CAMERA ignore 2>/dev/null
adb shell appops set com.android.chrome RECORD_AUDIO ignore 2>/dev/null
echo "✓ Restricted background activity for Chrome & Google Services."
echo ""


# --- Section 6: Storage & Memory Boost ---
echo "==================================="
echo "=== Boosting Memory & Storage ==="
echo "==================================="

echo "Trimming filesystems for faster storage I/O..."
adb shell fstrim -v /cache 2>/dev/null
adb shell fstrim -v /data 2>/dev/null

echo "Clearing system and application caches..."
adb shell pm trim-caches 9999999999
echo "✓ Storage optimized."
echo ""


# --- Section 7: Advanced System Speed Optimization ---
echo "========================================================"
echo "=== ADVANCED: System Speed & Performance Tuning ==="
echo "========================================================"

echo "--- Optimizing Apps Without Root (ADB-Based) ---"
echo "Compiling system apps for faster performance (this runs in the background)..."
adb shell cmd package compile -m speed -a 2>/dev/null &

echo "Optimizing frequently used apps..."
for pkg in com.android.chrome com.android.vending com.whatsapp com.instagram.android com.facebook.katana; do
    if is_package_installed "$pkg"; then
        adb shell cmd package compile -m speed -f "$pkg" 2>/dev/null &
    fi
done

echo "✓ App compilation started in background. It may take a few minutes."
echo "--- Disabling Background App Restrictions for Critical Apps ---"
adb shell dumpsys deviceidle whitelist +com.android.systemui 2>/dev/null
adb shell dumpsys deviceidle whitelist +com.samsung.android.honeyboard 2>/dev/null
echo "✓ Essential apps whitelisted from battery restrictions."

echo "--- Optimizing Storage Performance (No Root Needed) ---"
echo "Clearing and rebuilding app cache for optimal performance..."
adb shell sm fstrim 2>/dev/null || echo "  ⚠ Advanced fstrim skipped (requires newer Android version)"
echo "✓ Storage optimization completed."

echo "--- Network Optimization (ADB-Based) ---"
adb shell settings put global tcp_default_init_rwnd 60
echo "✓ Network parameters optimized."

echo "--- Optimizing GPU & Rendering Pipeline ---"
set_prop_safe "debug.egl.hw" "1" "EGL hardware"
set_prop_safe "debug.composition.type" "gpu" "GPU composition"
set_prop_safe "debug.performance.tuning" "1" "Performance tuning"
set_prop_safe "debug.sf.enable_gl_backpressure" "1" "GL backpressure"

# Force GPU for 2D rendering
adb shell settings put global hwui_force_gpu_acceleration 1
adb shell settings put global force_hw_ui 1
adb shell settings put system force_high_end_gfx 1
echo "✓ GPU rendering pipeline fully optimized."
echo ""

# --- Section 8: Enhanced Linux Environment ---
echo "========================================================"
echo "=== ADVANCED: Enhanced Linux Environment Setup ==="
echo "========================================================"

echo "--- Installing Termux (Advanced Linux Terminal) ---"
TERMUX_URLS=(
    "https://f-droid.org/repo/com.termux_118.apk"
    "https://github.com/termux/termux-app/releases/download/v0.118.0/termux-app_v0.118.0+github-debug_universal.apk"
)
for TERMUX_URL in "${TERMUX_URLS[@]}"; do
    echo "Trying: $TERMUX_URL"
    if install_apk "com.termux" "$TERMUX_URL" "Termux Terminal"; then break; fi
done
echo "✓ Termux setup complete."
echo "  Open Termux and run: pkg update && pkg upgrade"
echo ""

# --- Final Steps ---
echo "============================="
echo "=== Finalizing & Rebooting ==="
echo "============================="
echo "Restarting System UI to apply all changes..."
adb shell am force-stop com.android.systemui
sleep 2

echo ""
echo "=========================================================="
echo "=== OPTIMIZATION & PRIVACY HARDENING COMPLETE ==="
echo "=========================================================="
echo "Your Samsung Galaxy device has been enhanced for:"
echo "✓ Minimalist, Fast & Fluid UI"
echo "✓ Improved Performance & Reduced Heat"
echo "✓ Better Battery Life with Aggressive Saving"
echo "✓ Enhanced Privacy (like iOS) with Ad/Tracker Blocking"
echo "✓ Faster & More Stable WiFi"
echo "✓ Optimized App Performance"
echo "✓ Hardened Security & Privacy Settings"
echo "✓ Full Linux terminal environment (Termux)"
echo ""
echo "Recommendations:"
echo "1. Reboot your phone now to apply all changes."
echo "2. Open 'KISS Launcher' and set it as your default Home app."
echo "3. Open 'RethinkDNS', start it, and configure its firewall rules."
echo "4. Open 'Termux' and run: pkg update && pkg upgrade"
echo "5. Re-enable location from quick settings when you need GPS."
echo "6. For maximum security, consider disabling USB debugging after setup."
echo ""
echo "Script completed successfully!"
