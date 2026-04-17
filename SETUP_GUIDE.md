# SmartRide 360 Complete Setup Guide

## 🎯 Initial Setup After Project Creation

### 1. **Install Dependencies**
```bash
cd /workspaces/SmartRide-360
flutter pub get
```

### 2. **Run Code Generation** (Required!)
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 3. **Configure Firebase (Optional but Recommended)**

#### Android:
- Go to [Firebase Console](https://console.firebase.google.com)
- Create a new project: "SmartRide-360"
- Download `google-services.json`
- Replace: `android/app/google-services.json`

#### iOS:
- Download `GoogleService-Info.plist`
- Replace: `ios/Runner/GoogleService-Info.plist`

### 4. **Configure Google Maps API (Required for Tracking)**
- Get API key from [Google Cloud Console](https://console.cloud.google.com)
- Add to `AndroidManifest.xml` (line: `<meta-data android:name="com.google.android.geo.API_KEY"...`)
- Add to `ios/Runner/Info.plist`
- Update `.env` file

### 5. **First Run**
```bash
# List available devices
flutter devices

# Run on Android
flutter run -d <android_device_id>

# Run on iOS
flutter run -d <ios_device_id>

# Run on default device
flutter run
```

### 6. **Test Login**
- OTP Code: `123456`
- Click "Get OTP" and wait
- Enter OTP and verify

## 📝 Important Files to Update

1. **`.env` file** - API endpoints
2. **`android/app/google-services.json`** - Firebase Android config
3. **`ios/Runner/GoogleService-Info.plist`** - Firebase iOS config
4. **API endpoint URLs** - Update in `lib/core/constants/app_constants.dart`

## 🔧 Build Commands

### Development Build
```bash
flutter build apk --debug
flutter build ios --debug
```

### Release Build
```bash
flutter build apk --release
flutter build ios --release
flutter build web
```

## 🧪 Testing

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/features/auth/login_test.dart

# Generate coverage
flutter test --coverage
```

## 📊 Project Structure

```
lib/
├── main.dart                 # App entry point
├── core/
│   ├── constants/           # App constants
│   ├── theme/               # Theme & colors
│   └── utils/               # Helper extensions
├── data/
│   ├── models/              # Data models
│   └── services/            # API services
├── features/                # Feature screens
│   ├── splash/
│   ├── auth/
│   ├── home/
│   ├── tracking/
│   ├── analytics/
│   ├── battery/
│   ├── parking/
│   ├── crash/
│   └── settings/
└── shared/
    └── widgets/             # Reusable widgets
```

## 🚀 Deployment

### Android Play Store
```bash
# Build AAB for Play Store
flutter build appbundle --release

# Sign the app (follow Android docs)
```

### iOS App Store
```bash
# Build iOS app
flutter build ios --release

# Archive and submit to TestFlight
```

## 🐛 Troubleshooting

### "Flutter SDK not found"
```bash
# Set Flutter path
export FLUTTER_SDK_PATH=/path/to/flutter
```

### "Gradle build failed"
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
```

### "CocoaPods error on iOS"
```bash
cd ios
pod repo update
pod install --repo-update
cd ..
```

### Hot reload not working
```bash
flutter run -v
# or
flutter run --no-fast-start
```

## 📞 Support Resources

- Flutter Docs: https://flutter.dev/docs
- Firebase Docs: https://firebase.google.com/docs
- Google Maps Flutter: https://pub.dev/packages/google_maps_flutter
