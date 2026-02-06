# 🎬 StreamFlix - OTT Streaming App

A professional Flutter OTT (Over-The-Top) streaming application with TMDB (The Movie Database) API integration. Features a modern UI with trending movies, detailed movie information, real-time search, and personalized lists.

![Flutter](https://img.shields.io/badge/Flutter-3.10.4-blue)
![Dart](https://img.shields.io/badge/Dart-3.0-blue)
![License](https://img.shields.io/badge/License-MIT-green)

## ✨ Features

### 🏠 Home Screen
- **Trending Now** - Weekly trending movies
- **Coming Soon** - Upcoming movie releases
- **Best for Kids** - Popular family-friendly content
- Category filters (Popular, Action, Love, Drama)
- Pull-to-refresh functionality
- Gradient app bar with modern design

### 🎥 Movie Details
- Full backdrop image display
- Movie title, rating, and release date
- Play and Add to List buttons
- Complete synopsis
- Cast members with profile images
- Related/similar movies section
- Smooth scrolling experience

### 🔍 Search
- Real-time movie search
- Debounced API calls (500ms delay)
- Grid view of search results
- Clear search functionality
- Empty state handling

### 📚 My List
- Tabbed interface (Downloads/Saved)
- Placeholder for future local storage
- Empty state with call-to-action

## 🛠️ Technology Stack

- **Framework**: Flutter 3.10.4
- **Language**: Dart 3.0
- **API**: TMDB (The Movie Database)
- **State Management**: StatefulWidget
- **HTTP Client**: http package
- **Image Caching**: cached_network_image

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

1. **Flutter SDK** (3.10.4 or higher)
   - Download from: https://flutter.dev/docs/get-started/install
   - Add to PATH

2. **VS Code** or **Android Studio**
   - VS Code: https://code.visualstudio.com/
   - Install Flutter & Dart extensions

3. **TMDB API Key** (FREE)
   - Create account: https://www.themoviedb.org/
   - Get API key: https://www.themoviedb.org/settings/api

## 🚀 Quick Start

### 1. Clone/Download the Project

```bash
cd C:\MAD\ott_app
```

### 2. Get TMDB API Key

1. Go to https://www.themoviedb.org/
2. Sign up for a free account
3. Navigate to Settings → API
4. Request an API Key (choose "Developer")
5. Copy your API key

### 3. Add API Key

Open `lib/constants/app_constants.dart` and replace:

```dart
static const String apiKey = 'YOUR_TMDB_API_KEY_HERE';
```

With your actual API key:

```dart
static const String apiKey = 'a1b2c3d4e5f6g7h8i9j0k1l2m3n4o5p6';
```

### 4. Install Dependencies

```bash
flutter pub get
```

### 5. Run the App

```bash
# For Android/iOS emulator
flutter run

# For web browser
flutter run -d chrome

# For specific device
flutter devices  # List available devices
flutter run -d <device_id>
```

## 📁 Project Structure

```
ott_app/
├── lib/
│   ├── main.dart                    # App entry point with bottom navigation
│   ├── constants/
│   │   └── app_constants.dart       # Colors, API config, strings
│   ├── models/
│   │   └── movie_model.dart         # Movie, Cast, Genre models
│   ├── services/
│   │   └── api_service.dart         # TMDB API integration
│   ├── widgets/
│   │   └── movie_card.dart          # Reusable movie card
│   └── screens/
│       ├── home_screen.dart         # Home with trending movies
│       ├── movie_details_screen.dart # Movie details page
│       ├── search_screen.dart       # Search functionality
│       └── my_list_screen.dart      # Downloads/Saved lists
├── pubspec.yaml                     # Dependencies
├── README.md                        # This file
├── SETUP_GUIDE.md                   # Detailed setup instructions
└── QUICK_START.md                   # Quick reference guide
```

## 🎨 Color Scheme

- **Primary Purple**: `#6C63FF`
- **Accent Pink**: `#FF6584`
- **Dark Background**: `#0F0F0F`
- **Card Background**: `#1A1A1A`
- **Rating Gold**: `#FFD700`

## 📱 Widgets Used (Flutter Practicals 1-6)

| Widget | Purpose | Used In |
|--------|---------|---------|
| **Container** | Layout & styling | All screens |
| **Text** | Display text | All screens |
| **Image** | Display images | Movie cards, details |
| **Icon** | UI icons | Navigation, buttons |
| **Column** | Vertical layout | All screens |
| **Row** | Horizontal layout | Ratings, buttons |
| **Stack** | Overlay elements | Movie cards |
| **ListView** | Scrolling lists | Home, search |
| **GridView** | Grid layout | Search results |
| **SingleChildScrollView** | Scrollable content | Details screen |
| **Navigator** | Screen navigation | All transitions |
| **MaterialPageRoute** | Route management | Navigation |
| **TextField** | User input | Search bar |
| **ElevatedButton** | Primary buttons | Details screen |
| **OutlinedButton** | Secondary buttons | Details screen |
| **AppBar** | Top app bar | All screens |
| **BottomNavigationBar** | Bottom navigation | Main screen |
| **TabBar** | Tabbed interface | My List |
| **SliverAppBar** | Collapsing app bar | Home, details |

## 🔧 Configuration

### API Endpoints Used

- **Trending Movies**: `/trending/movie/week`
- **Upcoming Movies**: `/movie/upcoming`
- **Popular Movies**: `/movie/popular`
- **Movie Details**: `/movie/{id}`
- **Movie Cast**: `/movie/{id}/credits`
- **Search Movies**: `/search/movie`
- **Similar Movies**: `/movie/{id}/similar`

### Image Sizes

- **Posters**: w500 (500px wide)
- **Backdrops**: original (full resolution)
- **Profiles**: w185 (185px wide)

## 🐛 Troubleshooting

### API Key Issues

**Problem**: White screen or "Failed to load movies"

**Solution**:
1. Verify API key is correct in `app_constants.dart`
2. No spaces before/after the key
3. Key must be in single quotes
4. Wait 10 minutes after creating new API key

### Network Errors

**Problem**: Network error on Android

**Solution**: Add to `android/app/src/main/AndroidManifest.xml`:
```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

### Build Errors

**Problem**: Build fails or dependencies error

**Solution**:
```bash
flutter clean
flutter pub get
flutter run
```

### No Devices Found

**Problem**: Can't find emulator/device

**Solution**:
1. Start Android emulator first
2. Run `flutter devices` to verify
3. Or use web: `flutter run -d chrome`

## 📸 Screenshots

Take screenshots of these screens for your practical submission:

1. **Home Screen** - Showing trending movies
2. **Movie Details** - With cast and synopsis
3. **Search Screen** - With search results
4. **My List Screen** - Downloads/Saved tabs
5. **Navigation** - Bottom navigation visible

## 📄 For Practical Submission

### Required Deliverables

1. **Screenshots** (5 images)
   - Home screen
   - Movie details
   - Search functionality
   - My list
   - Bottom navigation

2. **PDF Document** (YourName_OTT_App.pdf)
   - Title page
   - Introduction
   - Screenshots with descriptions
   - Code highlights
   - Widget usage table
   - Conclusion

3. **Widget Documentation**
   - List all widgets used
   - Explain their purpose
   - Show where they're implemented

## 🎓 Learning Outcomes

This project covers:

✅ **Practical 1**: Basic widgets (Container, Text, Image, Icon)
✅ **Practical 2**: Layout widgets (Column, Row, Stack)
✅ **Practical 3**: Scrolling widgets (ListView, GridView)
✅ **Practical 4**: Navigation (Navigator, Routes)
✅ **Practical 5**: User input (TextField, Buttons)
✅ **Practical 6**: Advanced UI (AppBar, BottomNavigationBar, TabBar)

## 🔄 Future Enhancements

- [ ] Local storage for My List
- [ ] User authentication
- [ ] Video player integration
- [ ] Offline mode
- [ ] Push notifications
- [ ] User ratings and reviews
- [ ] Watchlist sharing

## 📚 Resources

- **Flutter Documentation**: https://flutter.dev/docs
- **Dart Language**: https://dart.dev/guides
- **TMDB API Docs**: https://developers.themoviedb.org/3
- **Flutter Widget Catalog**: https://flutter.dev/docs/development/ui/widgets

## 🤝 Support

If you encounter issues:

1. Check `SETUP_GUIDE.md` for detailed instructions
2. Check `QUICK_START.md` for quick commands
3. Search error messages on Stack Overflow
4. Visit Flutter Discord community

## 📝 License

This project is created for educational purposes as part of Flutter practical coursework.

## 👨‍💻 Author

Created for MAD (Mobile Application Development) practical coursework.

---

**Version**: 1.0.0  
**Last Updated**: February 2026  
**Flutter Version**: 3.10.4  
**Difficulty**: Intermediate  
**Time Required**: 4-6 hours

---

## 🎉 Getting Started Checklist

- [ ] Flutter SDK installed
- [ ] VS Code with Flutter extension
- [ ] TMDB account created
- [ ] API key obtained
- [ ] API key added to app_constants.dart
- [ ] Dependencies installed (`flutter pub get`)
- [ ] App runs successfully
- [ ] All features tested
- [ ] Screenshots taken
- [ ] PDF document created
- [ ] Ready for submission!

**Good luck with your practical!** 🚀
