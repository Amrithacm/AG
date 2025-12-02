# StyleMatch AI

A Flutter mobile application that uses AI to detect colors from dress images and provides matching outfit color combinations for Men, Women, and Kids.

## Features

- **AI Color Detection**: Upload dress images and automatically detect colors using palette_generator
- **Onboarding Screen**: Welcome screen with app introduction
- **Home Screen**: Three main categories (Men, Women, Kids) + Upload button
- **Men Styling**: Upload shirt image or select color manually, get matching pant color suggestions
- **Women Styling**: Upload kurti/saree/top image or select color, get matching pant + dupatta combinations
- **Kids Styling**: Separate sections for boys and girls, upload images or pick colors
- **Favourites**: Save and manage your favorite color combinations with images
- **Color Matching Engine**: Intelligent color combination logic with nearest color mapping
- **Image Upload**: Support for both camera and gallery image selection

## Design

- Clean, minimal design
- Soft pink (#FFC0CB) + white theme
- Professional, modern UI with rounded cards and smooth shadows
- Light mode only
- Smooth fade and slide animations

## Project Structure

```
lib/
├── main.dart
├── data/
│   └── color_matches.dart
├── models/
│   └── outfit_combination.dart
├── screens/
│   ├── onboarding/
│   │   └── onboarding_screen.dart
│   ├── home/
│   │   └── home_screen.dart
│   ├── men/
│   │   └── men_styling_screen.dart
│   ├── women/
│   │   └── women_styling_screen.dart
│   ├── kids/
│   │   └── kids_styling_screen.dart
│   └── favourites/
│       └── favourites_screen.dart
└── utils/
    └── preferences_helper.dart
```

## Getting Started

1. Install Flutter dependencies:
```bash
flutter pub get
```

2. Run the app:
```bash
flutter run
```

## Dependencies

- `shared_preferences`: For local storage of favourites
- `image_picker`: For selecting images from camera or gallery
- `palette_generator`: For AI color extraction from images
- `provider`: For state management
- `lottie`: For animations (optional, can be added later)

## Color Matching Logic

The app uses predefined color matching rules stored in `lib/data/color_matches.dart`. Each category (Men, Women, Kids) has specific color combinations with explanations.

## Notes

- The app uses local storage (shared_preferences) to save favourites with images
- All color combinations are predefined in the color_matches.dart file
- AI color detection maps detected colors to nearest known colors in the database
- The UI is fully responsive and uses Material Design 3 principles
- Camera and storage permissions are required for image upload functionality

## Permissions Required

### Android (android/app/src/main/AndroidManifest.xml)
Add these permissions:
```xml
<uses-permission android:name="android.permission.CAMERA" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
<uses-permission android:name="android.permission.WRITE_EXTERNAL_STORAGE" />
```

### iOS (ios/Runner/Info.plist)
Add these keys:
```xml
<key>NSCameraUsageDescription</key>
<string>We need access to your camera to take photos of your outfits</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>We need access to your photo library to select outfit images</string>
```

