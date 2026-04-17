## Deployment & Testing Guide

### Table of Contents
1. [Local Testing](#local-testing)
2. [Device Testing](#device-testing)
3. [Beta Testing](#beta-testing)
4. [Production Deployment](#production-deployment)
5. [Post-Launch Monitoring](#post-launch-monitoring)

---

## Local Testing

### 1. Emulator/Simulator Setup

#### Android Emulator
```bash
# List available emulators
emulator -list-avds

# Start emulator
emulator -avd <device-name>

# Run app on emulator
flutter run
```

#### iOS Simulator
```bash
# List available simulators
xcrun simctl list devices

# Start simulator
open -a Simulator

# Run app on simulator
flutter run -d iphone
```

### 2. Debug Mode

```bash
# Run with verbose logging
flutter run -v

# Run with debugger
flutter run --profile
```

### 3. Feature Testing Checklist

#### Splash Screen
- [ ] Animated logo appears
- [ ] Tagline animates smoothly
- [ ] Auto-navigates after 3 seconds
- [ ] No memory leaks on skip

#### Authentication
- [ ] Phone number validation works
- [ ] OTP request sends successfully
- [ ] Demo OTP (123456) works
- [ ] Timer displays correctly
- [ ] Resend button functions
- [ ] Token management works

#### Home Dashboard
- [ ] All widgets load correctly
- [ ] Bike data displays properly
- [ ] Quick actions respond to taps
- [ ] Toggle animations smooth
- [ ] Status updates in real-time

#### Live Tracking
- [ ] Map preview loads
- [ ] Start/Stop tracking works
- [ ] Location updates animate
- [ ] Zoom controls function
- [ ] No performance lag

#### Analytics
- [ ] Charts render correctly
- [ ] Tab switching smooth
- [ ] Data displays accurately
- [ ] Tap interactions work
- [ ] No chart rendering errors

#### Battery
- [ ] Gauge animates smoothly
- [ ] History graph updates
- [ ] Color coding correct
- [ ] Tips display properly

#### Parking
- [ ] Location displays
- [ ] Coordinates show
- [ ] Navigate button works
- [ ] Address information clear

#### Crash Detection
- [ ] Simulation trigger works
- [ ] Alert animates
- [ ] Countdown updates
- [ ] SOS button functions
- [ ] Data shows correctly

#### Settings
- [ ] Toggles work
- [ ] Contacts display
- [ ] Profile shows
- [ ] Logout functions

### 4. Performance Testing

```bash
# Profile app
flutter run --profile

# Check memory
flutter run -v | grep memory

# Monitor FPS
# Use Flutter DevTools → Performance tab
```

---

## Device Testing

### 1. Real Device Setup

#### Android Device
```bash
# Enable developer mode
Settings → About Phone → Tap Build Number 7x

# Enable USB debugging
Settings → Developer Options → USB Debugging

# Connect device
adb devices

# Run app
flutter run
```

#### iOS Device
```bash
# Connect device via USB
# Trust the computer
# Run app
flutter run
```

### 2. Testing Scenarios

| Scenario | Steps | Expected | Status |
|----------|-------|----------|--------|
| Cold Start | Kill app, relaunch | < 2s load | - |
| Offline | Turn off WiFi | Shows offline UI | - |
| Background | Put app to background for 30s | Data preserved | - |
| Notifications | Trigger alert | Gets notification | - |
| Screen Rotation | Rotate device | Layout adjusts | - |
| Low Battery | < 20% battery | Shows warning | - |

### 3. Network Testing

```bash
# Simulate poor connection
# Use Network Link Conditioner (macOS)
# Or Android Emulator settings

# Test timeouts
# Mock API has 30s timeout - verify behavior

# Test offline
# Disconnect and verify fallback UI
```

### 4. Sensor Testing

- [ ] GPS activation (when tracking)
- [ ] Accelerometer (for crash detection)
- [ ] Gyroscope (for ride analysis)
- [ ] Battery status access

---

## Beta Testing

### 1. Internal Beta (Closed)

#### Build for Testing
```bash
# Android APK
flutter build apk --release

# Android Bundle
flutter build appbundle

# iOS Archive
flutter build ios --release
```

#### Install on Test Devices
```bash
# Android
adb install app-release.apk

# iOS (use Xcode)
open ios/Runner.xcworkspace
```

### 2. External Beta

#### Google Play Beta
1. Go to Google Play Console
2. Create app entry
3. Upload `app-release.aab`
4. Configure beta testing
5. Send invites to testers
6. Collect feedback

#### TestFlight Beta (iOS)
1. Build on Xcode
2. Upload to App Store Connect
3. Configure TestFlight
4. Invite testers
5. Monitor crash logs

### 3. Beta Feedback Collection

**Feedback Form**:
- Overall rating (1-5)
- Feature feedback
- Crash reports
- Performance issues
- Suggestions

---

## Production Deployment

### 1. Pre-Release Checklist

#### Code Quality
- [x] All lint warnings resolved
- [x] Code documentation complete
- [x] Tests passing
- [x] No console errors
- [x] Performance optimized
- [x] Memory leaks checked

#### Security
- [x] No hardcoded credentials
- [x] API calls use HTTPS
- [x] Input validation complete
- [x] Error messages safe
- [x] Permissions justified
- [x] Privacy policy ready

#### Content
- [x] App screenshots ready
- [x] Icon designed (512x512+)
- [x] App description written
- [x] Release notes prepared
- [x] Privacy policy linked
- [x] Terms of service ready

### 2. Android Deployment

#### Prepare Release
```bash
# Create keystore
keytool -genkey -v -keystore ~/my-release-key.keystore \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias my-key-alias

# Build signed APK
flutter build apk --release --split-per-abi

# Build signed Bundle
flutter build appbundle --release
```

#### Upload to Play Store
1. Go to Google Play Console
2. Create app
3. Fill app details
4. Upload signed bundle
5. Configure store listing
6. Review content rating
7. Set price and distribution
8. Submit for review

### 3. iOS Deployment

#### Prepare for App Store
```bash
# Open Xcode project
open ios/Runner.xcworkspace

# Set version and build number
# In Xcode: Product → Scheme → Edit Scheme...

# Archive app
```

#### Upload via Xcode
1. Product → Archive
2. Validate app
3. Upload to App Store Connect
4. Fill App Store information
5. Configure pricing/availability
6. Submit for review

#### Upload via App Store Connect
1. Go to App Store Connect
2. Create new version
3. Upload build (via TestFlight)
4. Fill release information
5. Submit for review

### 4. Launch Day

**Timeline**:
- T-1 week: Internal final testing
- T-3 days: Submit to app stores
- T-1 day: Final checks
- T-0: Monitor launch
- T+1h: Check crash reports
- T+24h: Monitor reviews

**Monitoring**:
- Watch crash reports
- Monitor ratings
- Track install numbers
- Check user feedback
- Monitor server performance

---

## Post-Launch Monitoring

### 1. Crash Reporting

**Setup Firebase Crashlytics** (Future):
```dart
// In main.dart
await Firebase.initializeApp();
FlutterError.onError = (errorDetails) {
  FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
};
```

### 2. Performance Monitoring

**Metrics to Track**:
- App startup time
- Screen load time
- Animation smoothness (FPS)
- Crash rate
- Crash-free users
- Session stability

### 3. User Analytics

**Events to Track**:
- First app launch
- Screen views
- Feature usage
- Button taps
- Errors encountered
- Session duration

### 4. User Reviews

**Monitor**:
- Daily rating average
- Review sentiment
- Feature requests
- Bug reports
- Common issues

### 5. Server Monitoring

**When Deployed**:
- API response times
- Server uptime
- Error rate
- Database performance
- WebSocket connections
- Data sync issues

### 6. Issue Triage

**Severity Levels**:
- **Critical**: App crashes, data loss → Immediate fix
- **High**: Major feature broken → Fix in 24-48h
- **Medium**: Minor feature issue → Fix in week
- **Low**: UI/UX improvements → Fix when possible

### 7. Update Deployment

#### Hotfix (Critical)
```bash
# Patch version bump (1.0.1)
flutter build appbundle --release

# Submit to stores with description "Hotfix for [issue]"
```

#### Minor Update (Features)
```bash
# Minor version bump (1.1.0)
# Follow standard deployment process
```

#### Major Update (Breaking)
```bash
# Major version bump (2.0.0)
# Plan 2-week marketing
# Gradual rollout
```

---

## Troubleshooting Guide

### Common Issues

#### Build Fails
```bash
# Clean everything
flutter clean
rm -rf ios/Podfile.lock
rm -rf build/

# Rebuild
flutter pub get
flutter build apk --release
```

#### App Crashes on Launch
- Check logcat: `adb logcat | grep flutter`
- Check for missing permissions
- Check for null pointer exceptions
- Review recent changes

#### Performance Issues
- Use DevTools Profiler
- Check for infinite loops
- Monitor memory usage
- Profile builds (--profile)

#### Screen Freezes
- Check animations
- Look for blocking operations
- Review list building (use builder)
- Check for expensive rebui lds

---

## Testing Utilities

### Useful Commands

```bash
# Check app size
flutter build apk --analyze-size

# Run all tests
flutter test

# Run specific test
flutter test test/auth_test.dart

# Mobile DevTools
pub global run devtools --vm-uri=http://localhost:8181
```

---

## Rollback Plan

### If Critical Issue Found

1. **Immediate**: Pause distribution
2. **Within 24h**: Submit hotfix
3. **User Communication**: Explain issue and fix
4. **Monitoring**: Extra close monitoring after relaunch

---

## Success Metrics

### Target KPIs

| Metric | Target | Current |
|--------|--------|---------|
| Crash-free users | > 99% | - |
| Avg rating | > 4.0 | - |
| Install downloads | > 10K | - |
| DAU (Daily Active Users) | > 1K | - |
| Session duration | > 5 min | - |
| Retention (Day 1) | > 40% | - |
| Retention (Day 7) | > 20% | - |

---

**Deployment Ready!** 🚀

Follow this guide for smooth deployment to production.
