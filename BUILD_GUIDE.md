## 🏗️ SmartRide 360 - Complete Build & Deployment Guide

### Prerequisites
- Flutter 3.0.0 or higher
- Android SDK (for Android builds)
- Xcode 14+ (for iOS builds)
- Node.js (for web builds)
- Git

### Installation Steps

#### Step 1: Clone Repository
```bash
git clone https://github.com/kaushik234/SmartRide-360.git
cd SmartRide-360
```

#### Step 2: Run Setup Script

**On macOS/Linux:**
```bash
chmod +x setup.sh
./setup.sh
```

**On Windows (PowerShell as Admin):**
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
./setup.ps1
```

**Manual Setup:**
```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

#### Step 3: Configure Environment
Edit `.env` file with your actual values:
```bash
API_BASE_URL=https://your-api.com
GOOGLE_MAPS_API_KEY=YOUR_KEY_HERE
FIREBASE_PROJECT_ID=your-project
```

### Building for Android

#### Option 1: Debug APK
```bash
flutter build apk --debug
# Output: build/app/outputs/flutter-apk/app-debug.apk
```

#### Option 2: Release APK
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

#### Option 3: Release Bundle (Recommended for Play Store)
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

#### Install on Device
```bash
flutter install
# or
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

### Building for iOS

#### Step 1: Pod Setup
```bash
cd ios
pod update
pod install
cd ..
```

#### Step 2: Build
```bash
flutter build ios --release
```

#### Step 3: Archive (In Xcode)
1. Open `ios/Runner.xcworkspace`
2. Select "Runner" project
3. Product → Archive
4. Upload to App Store Connect

### Building for Web

```bash
flutter build web --web-renderer html
# or
flutter build web --web-renderer canvaskit
```

### Running on Emulator/Device

#### Android
```bash
# List emulators
flutter emulators

# Launch emulator
flutter emulators launch <emulator_id>

# Run app
flutter run -d <device_id>
```

#### iOS
```bash
# List simulators
xcrun simctl list devices

# Launch simulator
open -a Simulator

# Run app
flutter run -d <device_id>
```

### Code Generation

Required after model updates:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

Watch mode (auto-generate on changes):
```bash
flutter pub run build_runner watch
```

### Testing

```bash
# Run all tests
flutter test

# Run with coverage
flutter test --coverage

# View coverage
# Generated in coverage/lcov.info
```

### Code Analysis

```bash
# Analyze code
flutter analyze

# With more details
flutter analyze --verbose

# Check only warnings
flutter analyze --no-congratulate
```

### Common Issues & Solutions

#### Issue: "Flutter SDK not found"
```bash
# Set Flutter path
which flutter
export PATH="$PATH:/path/to/flutter/bin"
```

#### Issue: "Gradle build failed"
```bash
# Clean and rebuild
flutter clean
rm -rf android/.gradle
flutter pub get
flutter build apk --debug
```

#### Issue: "Pod install fails"
```bash
cd ios
rm -rf Pods Podfile.lock
pod install --repo-update
cd ..
```

#### Issue: "Hot reload not working"
```bash
flutter run --no-fast-start
```

#### Issue: "Web build errors"
```bash
flutter clean
flutter pub get
flutter build web --web-renderer html
```

### Performance Testing

```bash
# Performance profiling
flutter run --profile

# Trace frame rendering
flutter run --profile --verbose --trace-startup

# Check frame rate
flutter run -d <device_id> --profile
# Press 'p' in terminal to show frame performance
```

### Publishing to App Stores

#### Google Play Store
1. Create app bundle: `flutter build appbundle --release`
2. Sign the bundle
3. Upload to Google Play Console
4. Fill in app details, screenshots, description
5. Submit for review

#### Apple App Store
1. Build iOS app: `flutter build ios --release`
2. Archive in Xcode
3. Upload to App Store Connect
4. Fill in app information
5. Submit for review

#### Web Deployment
1. Build web: `flutter build web`
2. Upload `build/web` to hosting service
3. Configure domain and SSL

### GitHub Actions CI/CD

The project includes GitHub Actions workflow for automated testing and building.

File: `.github/workflows/flutter-build.yml`

It will:
- Run on push to main/develop
- Get dependencies
- Run code generation
- Analyze code
- Run tests
- Build APK

### Release Notes

#### v1.0.0 (Current)
- Complete Flutter app with 9 screens
- Real-time bike monitoring
- GPS tracking
- Analytics dashboard
- Battery monitoring
- Emergency SOS system
- Offline support ready

### Next Steps

1. ✅ Setup project
2. ✅ Configure Firebase
3. ✅ Add Google Maps API key
4. ✅ Update API endpoints
5. 🔄 Build for Android
6. 🔄 Build for iOS
7. 🔄 Beta testing
8. 🔄 Publish to app stores

### Support

- Documentation: See `docs/` folder
- Issues: GitHub Issues
- Email: support@smartride360.com
