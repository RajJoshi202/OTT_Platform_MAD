# 📖 Setup Guide - StreamFlix OTT App

Complete step-by-step guide to set up and run the OTT streaming application.

## 📋 Table of Contents

1. [System Requirements](#system-requirements)
2. [Installing Flutter](#installing-flutter)
3. [Setting Up VS Code](#setting-up-vs-code)
4. [Getting TMDB API Key](#getting-tmdb-api-key)
5. [Running the App](#running-the-app)
6. [Troubleshooting](#troubleshooting)

---

## 1. System Requirements

### Minimum Requirements

- **OS**: Windows 10/11, macOS 10.14+, or Linux
- **RAM**: 4GB (8GB recommended)
- **Storage**: 2GB free space
- **Internet**: Required for API calls

---

## 2. Installing Flutter

### Windows

1. **Download Flutter SDK**
   - Go to: https://flutter.dev/docs/get-started/install/windows
   - Download the latest stable release (ZIP file)

2. **Extract Flutter**
   ```
   Extract to: C:\flutter
   (Avoid spaces in path)
   ```

3. **Add to PATH**
   - Search "Environment Variables" in Windows
   - Edit "Path" under System Variables
   - Add: `C:\flutter\bin`
   - Click OK

4. **Verify Installation**
   ```bash
   flutter doctor
   ```

### macOS

1. **Download Flutter SDK**
   - Go to: https://flutter.dev/docs/get-started/install/macos
   - Download the latest stable release

2. **Extract Flutter**
   ```bash
   cd ~/development
   unzip ~/Downloads/flutter_macos_*.zip
   ```

3. **Add to PATH**
   ```bash
   echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.zshrc
   source ~/.zshrc
   ```

4. **Verify Installation**
   ```bash
   flutter doctor
   ```

### Linux

1. **Download Flutter SDK**
   ```bash
   cd ~/development
   wget https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_*.tar.xz
   tar xf flutter_linux_*.tar.xz
   ```

2. **Add to PATH**
   ```bash
   echo 'export PATH="$PATH:$HOME/development/flutter/bin"' >> ~/.bashrc
   source ~/.bashrc
   ```

3. **Verify Installation**
   ```bash
   flutter doctor
   ```

---

## 3. Setting Up VS Code

### Install VS Code

1. Download from: https://code.visualstudio.com/
2. Run installer
3. Follow installation wizard

### Install Flutter Extensions

1. **Open VS Code**
2. **Open Extensions** (Ctrl+Shift+X)
3. **Search and Install**:
   - "Flutter" (by Dart Code)
   - "Dart" (by Dart Code)

### Verify Setup

1. Press `Ctrl+Shift+P`
2. Type "Flutter: Run Flutter Doctor"
3. Check for any issues

---

## 4. Getting TMDB API Key

### Step-by-Step Process

1. **Create TMDB Account**
   - Go to: https://www.themoviedb.org/
   - Click "Join TMDB" (top right)
   - Fill in registration form
   - Verify email

2. **Request API Key**
   - Log in to TMDB
   - Click on your profile icon
   - Go to "Settings"
   - Click "API" in left sidebar
   - Click "Request an API Key"

3. **Choose API Type**
   - Select "Developer"
   - Accept terms and conditions

4. **Fill Application Form**
   - **Application Name**: "Flutter OTT App" (or any name)
   - **Application URL**: "http://localhost" (for learning)
   - **Application Summary**: "Educational Flutter project for streaming app"

5. **Copy API Key**
   - Once approved (instant), copy your API key
   - It looks like: `a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6`
   - Keep it safe!

### Add API Key to App

1. **Open Project in VS Code**
   ```bash
   cd C:\MAD\ott_app
   code .
   ```

2. **Open Constants File**
   - Navigate to: `lib/constants/app_constants.dart`

3. **Replace API Key**
   - Find line 31:
   ```dart
   static const String apiKey = 'YOUR_TMDB_API_KEY_HERE';
   ```
   
   - Replace with your key:
   ```dart
   static const String apiKey = 'a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6';
   ```

4. **Save File** (Ctrl+S)

---

## 5. Running the App

### Install Dependencies

1. **Open Terminal in VS Code** (Ctrl+`)

2. **Navigate to Project**
   ```bash
   cd C:\MAD\ott_app
   ```

3. **Get Dependencies**
   ```bash
   flutter pub get
   ```
   
   Wait for "Got dependencies!" message

### Choose Your Device

#### Option 1: Web Browser (Easiest)

```bash
flutter run -d chrome
```

**Pros**: No emulator needed, fast startup
**Cons**: Some features may differ from mobile

#### Option 2: Android Emulator

1. **Install Android Studio**
   - Download: https://developer.android.com/studio

2. **Create Virtual Device**
   - Open Android Studio
   - Tools → AVD Manager
   - Create Virtual Device
   - Choose device (e.g., Pixel 5)
   - Download system image
   - Finish setup

3. **Start Emulator**
   - Click play button in AVD Manager

4. **Run App**
   ```bash
   flutter run
   ```

#### Option 3: Physical Device

**Android**:
1. Enable Developer Options
   - Settings → About Phone
   - Tap "Build Number" 7 times

2. Enable USB Debugging
   - Settings → Developer Options
   - Enable "USB Debugging"

3. Connect via USB

4. Verify Connection
   ```bash
   flutter devices
   ```

5. Run App
   ```bash
   flutter run
   ```

**iOS** (macOS only):
1. Connect iPhone via USB
2. Trust computer on device
3. Run:
   ```bash
   flutter run
   ```

### First Run

**First time will take 2-5 minutes** to build.

Subsequent runs take ~30 seconds.

You'll see:
```
✓ Built build\app\outputs\flutter-apk\app-debug.apk
Launching lib\main.dart on <device> in debug mode...
```

---

## 6. Troubleshooting

### Problem: "Flutter not found"

**Solution**:
```bash
# Verify Flutter is in PATH
echo $PATH  # macOS/Linux
echo %PATH%  # Windows

# Re-run Flutter doctor
flutter doctor
```

### Problem: "API Key Invalid"

**Checklist**:
- [ ] Copied full API key (32 characters)
- [ ] No spaces before/after key
- [ ] Key in single quotes
- [ ] Waited 10 minutes after creation
- [ ] Saved file after editing

### Problem: "No devices found"

**Solution**:
```bash
# Check available devices
flutter devices

# If empty, start emulator or use web
flutter run -d chrome
```

### Problem: "Build failed"

**Solution**:
```bash
# Clean build cache
flutter clean

# Get dependencies again
flutter pub get

# Try running again
flutter run
```

### Problem: "Network error"

**Android Solution**:

Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<manifest ...>
    <uses-permission android:name="android.permission.INTERNET"/>
    <application ...>
    ...
```

**General Solution**:
- Check internet connection
- Verify API key is correct
- Check TMDB API status

### Problem: "White screen"

**Solution**:
```bash
# Hot restart
Press 'R' in terminal

# Or full restart
flutter clean
flutter pub get
flutter run
```

---

## ✅ Verification Checklist

After setup, verify these work:

- [ ] `flutter doctor` shows no critical issues
- [ ] VS Code has Flutter extension
- [ ] TMDB API key is added
- [ ] `flutter pub get` completes successfully
- [ ] App launches without errors
- [ ] Home screen shows movies
- [ ] Can click on a movie
- [ ] Search works
- [ ] Bottom navigation works

---

## 🎯 Next Steps

1. **Test All Features**
   - Browse trending movies
   - Click movie for details
   - Search for "Avengers"
   - Navigate between tabs

2. **Take Screenshots**
   - Home screen
   - Movie details
   - Search results
   - My list

3. **Understand Code**
   - Read `lib/main.dart`
   - Study `lib/screens/home_screen.dart`
   - Review `lib/services/api_service.dart`

4. **Customize**
   - Change colors in `app_constants.dart`
   - Add new categories
   - Modify UI elements

5. **Document**
   - Create PDF for submission
   - List widgets used
   - Explain features

---

## 📞 Getting Help

If stuck:

1. **Check Quick Start Guide**: `QUICK_START.md`
2. **Google the Error**: Copy exact error message
3. **Stack Overflow**: Search Flutter + your error
4. **Flutter Discord**: https://discord.gg/flutter
5. **Flutter Documentation**: https://flutter.dev/docs

---

## 🎓 Learning Tips

1. **Hot Reload**: Press 'r' in terminal for instant changes
2. **Hot Restart**: Press 'R' for full restart
3. **Save Often**: Ctrl+S triggers hot reload
4. **Read Errors**: Error messages are helpful!
5. **Experiment**: Change values and see results

---

**You're all set! Happy coding!** 🚀
