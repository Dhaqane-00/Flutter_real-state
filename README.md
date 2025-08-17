# 🏡 RealEstate Pro - Flutter App

A stunning, modern real estate mobile application built with Flutter and the Forui UI library. Browse properties, view detailed information, and manage your favorites with a beautiful, responsive interface that adapts to both light and dark themes.

## ✨ Features

### 🏠 **Property Browsing**
- **Featured Properties**: Curated selection of premium listings
- **Recent Properties**: Latest additions to the market
- **Property Filters**: Browse by category (All, For Sale, For Rent, New)
- **Search Functionality**: Find properties by location, type, or keywords
- **Network Images**: High-quality property photos from Unsplash

### 📱 **User Interface**
- **Modern Design**: Clean, professional interface using Forui components
- **Dark/Light Theme**: Seamless theme switching with system integration
- **Responsive Layout**: Optimized for all screen sizes
- **Smooth Animations**: Polished transitions and interactions
- **Bottom Navigation**: Easy access to all main sections

### 🔍 **Property Details**
- **Interactive Gallery**: Swipe through multiple property images
- **Comprehensive Info**: Price, location, bedrooms, bathrooms, area
- **Key Features**: Highlighted property amenities
- **Location Details**: Nearby schools, hospitals, shopping centers
- **Agent Information**: Direct contact with property agents
- **Booking System**: Schedule tours and make inquiries

### ❤️ **Favorites Management**
- **Save Properties**: Bookmark your favorite listings
- **Organized Display**: View all saved properties in one place
- **Easy Removal**: Quick delete with confirmation
- **Category Tags**: Organized by property type

### 👤 **User Profile**
- **Profile Management**: User information and settings
- **Theme Toggle**: Switch between light and dark modes
- **Settings Menu**: Account preferences and options
- **Logout Functionality**: Secure session management

## 🛠️ Tech Stack

### **Frontend**
- **Flutter**: Cross-platform mobile development framework
- **Dart**: Programming language
- **Forui**: Modern UI component library
- **Material Design**: Google's design system integration

### **State Management**
- **ValueNotifier**: Built-in Flutter state management
- **ValueListenableBuilder**: Reactive UI updates
- **Provider Pattern**: Theme and data management

### **Architecture**
- **Modular Structure**: Organized by features and components
- **Reusable Components**: DRY principle implementation
- **Clean Code**: Well-documented and maintainable
- **Responsive Design**: Adaptive layouts for all devices

## 📁 Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/
│   └── navigation_item.dart           # Navigation model
├── screens/
│   ├── home/
│   │   └── home_screen.dart          # Main property browsing
│   ├── search/
│   │   └── search_screen.dart        # Property search
│   ├── favorites/
│   │   └── favorites_screen.dart     # Saved properties
│   ├── profile/
│   │   └── profile_screen.dart       # User profile
│   └── navigation/
│       └── bottom_navigation.dart    # Navigation controller
├── widgets/
│   ├── network_image_widget.dart     # Image loading components
│   ├── property_detail_sheet.dart    # Property details modal
│   └── theme_toggle.dart             # Theme switching widgets
└── theme/
    ├── theme_provider.dart           # Theme management
    ├── theme.dart                    # Base theme configuration
    ├── bottom_navigation_bar_style.dart
    ├── sheet_style.dart
    └── [other_style_files].dart      # Component-specific styles
```

## 🚀 Getting Started

### **Prerequisites**
- Flutter SDK (3.0.0 or higher)
- Dart SDK (2.17.0 or higher)
- Android Studio / VS Code
- iOS Simulator / Android Emulator

### **Installation**

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/flutter_real-estate.git
   cd flutter_real-estate
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   # For development
   flutter run
   
   # For specific platform
   flutter run -d ios
   flutter run -d android
   ```

### **Build for Production**

```bash
# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS
flutter build ios --release
```

## 🎨 Customization

### **Theme Customization**
The app uses a comprehensive theming system based on Forui. Customize colors, typography, and component styles in:

- `lib/theme/theme.dart` - Base theme configuration
- `lib/theme/*_style.dart` - Component-specific styling
- `lib/theme/theme_provider.dart` - Theme switching logic

### **Adding New Properties**
Update property data in `lib/screens/home/home_screen.dart`:

```dart
final properties = [
  {
    'title': 'Your Property',
    'price': '\$500,000',
    'location': 'Your City',
    'beds': '3',
    'baths': '2',
    'area': '1,500 sq ft',
    'images': 'url1,url2,url3',
    'mainImage': 'main_url',
  },
];
```

### **Custom Components**
Create new reusable components in the `lib/widgets/` directory following the existing patterns.

## 📦 Dependencies

### **Core Dependencies**
```yaml
dependencies:
  flutter:
    sdk: flutter
  forui: ^0.14.1        # UI component library
  cupertino_icons: ^1.0.6
```

### **Key Features**
- **Network Images**: Built-in image loading with caching
- **Theme System**: Comprehensive light/dark theme support
- **Navigation**: Bottom navigation with state management
- **Responsive**: Adaptive layouts for all screen sizes

## 🤝 Contributing

1. **Fork the repository**
2. **Create a feature branch** (`git checkout -b feature/amazing-feature`)
3. **Commit your changes** (`git commit -m 'Add amazing feature'`)
4. **Push to the branch** (`git push origin feature/amazing-feature`)
5. **Open a Pull Request**

### **Code Style**
- Follow Dart/Flutter conventions
- Use meaningful variable names
- Add comments for complex logic
- Maintain consistent formatting

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Forui Team**: For the excellent UI component library
- **Unsplash**: For providing high-quality property images
- **Flutter Team**: For the amazing framework
- **Community**: For inspiration and best practices

## 📞 Contact

**Developer**: Your Name  
**Email**: your.email@example.com  
**GitHub**: [@yourusername](https://github.com/yourusername)  
**LinkedIn**: [Your LinkedIn](https://linkedin.com/in/yourprofile)

## 🔄 Version History

### **v1.0.0** (Current)
- ✅ Complete property browsing system
- ✅ Network image integration
- ✅ Theme switching functionality
- ✅ Property detail sheets
- ✅ Favorites management
- ✅ User profile system
- ✅ Responsive design

### **Planned Features** (v1.1.0)
- 🔄 Property search filters
- 🔄 Map integration
- 🔄 Push notifications
- 🔄 User authentication
- 🔄 Property comparison
- 🔄 Offline support

---

<div align="center">

**Built with ❤️ using Flutter & Forui**

[⬆ Back to Top](#-realestate-pro---flutter-app)

</div>
