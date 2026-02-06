# ⚡ Quick Start Guide - StreamFlix

Essential commands and quick reference for running the OTT app.

## 🚀 Quick Commands

### First Time Setup

```bash
# 1. Navigate to project
cd C:\MAD\ott_app

# 2. Install dependencies
flutter pub get

# 3. Run the app
flutter run
```

### Daily Development

```bash
# Run app
flutter run

# Run on specific device
flutter run -d chrome          # Web browser
flutter run -d <device_id>     # Specific device

# Check available devices
flutter devices

# Clean build
flutter clean
flutter pub get
flutter run
```

---

## 🔑 API Key Setup (One-Time)

1. Get free API key from: https://www.themoviedb.org/settings/api
2. Open: `lib/constants/app_constants.dart`
3. Replace line 31:
   ```dart
   static const String apiKey = 'YOUR_API_KEY_HERE';
   ```
4. Save file (Ctrl+S)

---

## 🎮 Hot Reload Commands

While app is running:

- **r** - Hot reload (instant changes)
- **R** - Hot restart (full restart)
- **q** - Quit app
- **h** - Help menu

---

## 🐛 Quick Fixes

### App won't run?
```bash
flutter clean
flutter pub get
flutter run
```

### No movies showing?
- Check API key in `app_constants.dart`
- Verify internet connection
- Wait 10 minutes if API key is new

### Build errors?
```bash
flutter doctor
flutter pub get
```

### No devices?
```bash
flutter devices
# If empty, use web:
flutter run -d chrome
```

---

## 📁 Important Files

| File | Purpose |
|------|---------|
| `lib/main.dart` | App entry point |
| `lib/constants/app_constants.dart` | **Add API key here** |
| `lib/screens/home_screen.dart` | Home screen |
| `lib/services/api_service.dart` | API calls |
| `pubspec.yaml` | Dependencies |

---

## 🎨 Quick Customization

### Change Colors

Edit `lib/constants/app_constants.dart`:

```dart
static const Color primaryPurple = Color(0xFFYourColor);
static const Color accentPink = Color(0xFFYourColor);
```

### Add Categories

Edit `lib/screens/home_screen.dart`, line ~140:

```dart
final categories = [
  'Popular', 'Action', 'Love', 'Drama',
  'Horror',  // Add new category
];
```

---

## 📸 Testing Checklist

- [ ] Home screen loads with movies
- [ ] Click movie → See details
- [ ] Search for "Avengers"
- [ ] Bottom navigation works
- [ ] Cast members visible
- [ ] Related movies show

---

## 🆘 Emergency Commands

```bash
# Nuclear option (fixes most issues)
flutter clean
rm -rf pubspec.lock  # macOS/Linux
del pubspec.lock     # Windows
flutter pub get
flutter run

# Check Flutter health
flutter doctor -v

# Update Flutter
flutter upgrade
```

---

## 📱 Device Options

```bash
# Web (easiest)
flutter run -d chrome

# Android emulator
flutter emulators
flutter emulators --launch <emulator_id>
flutter run

# Physical device
flutter devices
flutter run -d <device_id>
```

---

## 🎯 For Submission

### Take Screenshots

1. Run app
2. Navigate to each screen
3. Use emulator screenshot button
4. Or press `Ctrl+S` while app running

### Required Screenshots

1. Home screen with movies
2. Movie details page
3. Search with results
4. My List screen
5. Bottom navigation visible

---

## 📚 Quick Links

- **TMDB API**: https://www.themoviedb.org/settings/api
- **Flutter Docs**: https://flutter.dev/docs
- **Widget Catalog**: https://flutter.dev/docs/development/ui/widgets
- **Stack Overflow**: https://stackoverflow.com/questions/tagged/flutter

---

## 💡 Pro Tips

1. **Save = Hot Reload**: Ctrl+S triggers instant reload
2. **Read Errors**: They tell you exactly what's wrong
3. **Google Errors**: Copy-paste error messages
4. **Start Simple**: Get basic app running first
5. **Test Often**: Run after each change

---

## 🎓 Learning Path

### Week 1
- [ ] Set up Flutter
- [ ] Get API key
- [ ] Run basic app

### Week 2
- [ ] Understand project structure
- [ ] Study each screen
- [ ] Modify colors

### Week 3
- [ ] Test all features
- [ ] Take screenshots
- [ ] Document widgets

### Week 4
- [ ] Create PDF
- [ ] Final testing
- [ ] Submit!

---

**Need more help?** Check `SETUP_GUIDE.md` for detailed instructions.

**Ready to start?** Run: `flutter pub get && flutter run`

🚀 **Good luck!**
