# SmartRide 360 - Quick Start Guide

## 🚀 5-Minute Setup

### 1. **Clone & Install**
```bash
git clone <repo-url>
cd SmartRide-360
flutter pub get
```

### 2. **Run the App**
```bash
flutter run
```

### 3. **Test the Features**
- **Splash**: Auto-plays on startup with animation
- **Login**: Use any phone number, OTP is `123456`
- **Home Dashboard**: Shows mock bike data
- **Explore all tabs**: Track, Analytics, Battery, Parking, Crash, Settings

---

## 🎯 Key Features to Try

### Dashboard (`/home`)
1. View bike status with animated speedometer
2. Tap "Lock" button to toggle engine lock with smooth animation
3. Check battery health indicator with color-coded status
4. View recent activity stats

### Live Tracking (`Tab 2`)
1. Press "Start Tracking" to begin live data simulation
2. Watch the marker move on the map
3. Use zoom controls

### Analytics (`Tab 3`)
1. View speed vs time graph
2. Check harsh braking & acceleration stats
3. Switch between Daily/Weekly/Monthly tabs

### Battery (`Tab 4`)
1. See circular battery gauge
2. View 24-hour history graph
3. Check battery voltage and status

### Parking (`Tab 5`)
1. View last parked location
2. Check coordinates and address
3. Tap "Navigate Back" button

### Crash Detection (`Tab 6`)
1. Tap "Simulate Crash (Demo)" button
2. Watch the alert appear
3. Press "SEND SOS NOW" button to trigger SOS

### Settings (`Tab 7`)
1. Manage notifications
2. View emergency contacts
3. Check device pairing status
4. Adjust offline mode

---

## 📱 Screenshots Simulation

### Screen Flow
```
Splash Screen
    ↓
Login Screen
    ↓
Home Dashboard (Tab Bar with 7 tabs)
    ├─ Home (Dashboard)
    ├─ Tracking (GPS)
    ├─ Analytics (Graphs)
    ├─ Battery (Health Gauge)
    ├─ Parking (Memory)
    ├─ Crash (Emergency)
    └─ Settings (Profile)
```

---

## 🔐 Demo Credentials

**Phone Number**: Any number (e.g., +91 98765 43210)  
**OTP**: `123456`  

---

## 🛠️ Development

### Project Structure
```
lib/
├── core/              # Constants, theme, utils
├── data/              # Models, mock API
├── features/          # Feature screens
├── shared/            # Reusable widgets
└── main.dart
```

### Add New Feature

1. Create new folder under `lib/features/`
   ```bash
   mkdir -p lib/features/my_feature/presentation/pages
   ```

2. Create screen
   ```dart
   class MyFeatureScreen extends StatelessWidget {
     @override
     Widget build(BuildContext context) {
       return Scaffold(
         appBar: AppBar(title: Text('My Feature')),
         body: Center(child: Text('Coming Soon')),
       );
     }
   }
   ```

3. Add route to main.dart
   ```dart
   routes: {
     '/my_feature': (context) => const MyFeatureScreen(),
   }
   ```

---

## 🎨 UI Components Library

### Use These in Your Widgets

```dart
// Glassmorphic Card
GlassmorphicCard(
  padding: EdgeInsets.all(16),
  child: Text('Premium Design'),
)

// Animated Toggle
AnimatedToggleSwitch(
  initialValue: false,
  onChanged: (value) => print(value),
)

// Circular Gauge
AnimatedCircularGauge(
  value: 75,
  maxValue: 100,
  label: 'Battery',
  unit: '%',
  color: Colors.green,
)

// Loading Skeleton
LoadingSkeleton(width: 200, height: 100)

// Custom FAB
CustomFAB(
  icon: Icons.add,
  label: 'Add Device',
  onPressed: () {},
)
```

---

## 🔌 Mock API Usage

```dart
final mockApi = MockApiService();

// Get bike data
final bikeData = await mockApi.getBikeData();
print('Speed: ${bikeData.speed} km/h');

// Start live simulation
mockApi.startLiveDataSimulation();
mockApi.speedStream.listen((speed) {
  print('Speed updated: $speed');
});

// Get analytics
final rideData = await mockApi.getRideAnalytics('bike_001');
print('Total distance: ${rideData.distance}');

// Send emergency alert
await mockApi.sendEmergencyAlert({
  'latitude': 28.6139,
  'longitude': 77.2090,
});
```

---

## 🎬 Animation Examples

### Switch Engine Lock
```dart
AnimatedToggleSwitch(
  initialValue: _isLocked,
  onChanged: (value) {
    // Smooth 400ms animation
    setState(() => _isLocked = value);
  },
)
```

### Loading Animation
```dart
ShimmerEffect(
  child: Container(
    height: 100,
    color: Colors.grey,
  ),
)
```

### Scale Animation
```dart
ScaleTransition(
  scale: _scaleAnimation,
  child: Container(child: Icon(Icons.warning)),
)
```

---

## 🚨 Crash Alert Simulation

1. Navigate to "Crash" tab (Tab 6)
2. Click "Simulate Crash (Demo)" button
3. Alert appears with animations
4. 10-second auto-SOS countdown
5. Manual "SEND SOS NOW" button
6. See emergency data in dialog

---

## 📊 Real-Time Data Simulation

The app includes live data streaming simulation:

```dart
// Speed updates every 500ms
mockApi.speedStream.listen((speed) {
  // Update UI with new speed
});

// Location updates every 1000ms
mockApi.locationStream.listen((location) {
  // Update map marker
});
```

---

## 🌐 Future API Integration

Replace `MockApiService` with `RealApiService`:

```dart
// In main.dart
final apiService = RealApiService(
  baseUrl: 'https://api.smartride.example.com',
  token: userToken,
);
```

---

## 🐛 Debugging

### View Debug Info
```bash
flutter run -v
```

### Flutter DevTools
```bash
flutter pub global activate devtools
pub global run devtools
```

### Check Performance
- DevTools → Performance tab
- Monitor frame rates (target: 60 FPS)
- Check memory usage

---

## 📚 Additional Resources

- [Flutter Official Docs](https://flutter.dev/docs)
- [Riverpod Documentation](https://riverpod.dev)
- [Material Design 3](https://m3.material.io)
- [fl_chart Documentation](https://github.com/imaNNeoFighT/fl_chart)

---

## ✅ Checklist

- [x] Splash screen with animation
- [x] OTP login
- [x] Home dashboard
- [x] Real-time tracking
- [x] Analytics with graphs
- [x] Battery monitoring
- [x] Parking memory
- [x] Crash detection
- [x] Settings & profile
- [x] Offline mode setup
- [x] Mock API service
- [x] Custom animations
- [x] Glassmorphism UI
- [x] Error handling

---

## 🎁 Bonus Features

- Dark/Light theme toggle (in Settings)
- Emergency contact management
- Device pairing simulation
- Offline data storage
- Battery health tips
- Ride behavior analysis

---

## 📞 Support

For issues or questions:
1. Check [DEVELOPMENT.md](DEVELOPMENT.md) for detailed docs
2. Review [README.md](README.md) for full features list
3. Check code comments for implementation details

---

**Ready to ride?** 🚴‍♂️ Start the app and explore SmartRide 360!
