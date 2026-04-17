# SmartRide 360 - Smart Bike IoT System

A production-ready Flutter mobile application for a Smart Bike IoT System with real-time tracking, analytics, battery monitoring, and emergency alerts.

## 🌟 Features

### 1. **Splash Screen**
- Animated logo with gradient background
- Smooth tagline animation: "Smart Protection for Your Ride"
- Auto-navigation to login after 3 seconds

### 2. **Authentication**
- Mobile OTP-based login
- Clean, minimal UI with glassmorphism effects
- Demo OTP: `123456`

### 3. **Home Dashboard**
- Real-time bike status display
- Live GPS location preview
- Animated speedometer gauge
- Battery health indicator with color-coded status
- Quick action buttons:
  - 🔒 Lock/Unlock Engine with animated toggle
  - 📍 Locate Bike
  - 🆘 Emergency Alert (SOS)

### 4. **Live GPS Tracking**
- Full-screen map simulation
- Real-time bike position updates
- Route trail tracking
- Map controls (Zoom in/out)
- Live data streaming simulation

### 5. **Ride Analytics**
- Speed over time graph with fl_chart
- Distance and duration tracking
- Ride behavior analysis
- Daily/Weekly/Monthly tabs
- Summary statistics

### 6. **Battery Health Monitoring**
- Circular gauge showing battery percentage
- Voltage monitoring
- 24-hour charging history
- Color-coded health status

### 7. **Parking Memory**
- Last parked location on map
- Address information
- Navigate back functionality

### 8. **Crash Detection**
- Animated crash alert
- Severity level indicator
- SOS countdown timer
- Emergency contact alerting

### 9. **Settings**
- Profile management
- Notification preferences
- Emergency contacts
- Device pairing
- App information

### 10. **Offline Mode**
- Local data storage
- Auto-sync functionality
- Fallback UI

## 🎨 UI/UX Design

### Color Scheme
- **Primary**: Neon Blue (`#00D4FF`)
- **Secondary**: Neon Green (`#00FF88`) 
- **Background**: Dark (`#0A0E27`)
- **Cards**: Dark Transparent (`#1A1E35`)

### Design Features
- Glassmorphism cards
- Material 3 design
- Smooth animations
- Dark theme with neon accents
- Responsive layout

## 🏗️ Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart
│   └── theme/
│       ├── app_theme.dart
│       └── app_colors.dart
├── data/
│   ├── models/
│   │   └── models.dart
│   └── services/
│       └── mock_api_service.dart
├── features/
│   ├── splash/
│   ├── auth/
│   ├── home/
│   ├── tracking/
│   ├── analytics/
│   ├── battery/
│   ├── parking/
│   ├── crash/
│   └── settings/
├── shared/
│   └── widgets/
│       └── custom_widgets.dart
└── main.dart
```

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.0.0+
- Dart SDK 3.0.0+
- Android Studio / Xcode

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd SmartRide-360
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 📦 Key Dependencies

- `flutter_riverpod`: State management
- `google_maps_flutter`: Map integration
- `fl_chart`: Beautiful charts
- `dio`: HTTP client
- `hive`: Local database
- `web_socket_channel`: Real-time updates
- `shimmer`: Loading animations
- `lottie`: Animation support

## 🔌 Mock API Service

The app includes a `MockApiService` for simulating real-time data:

```dart
mockApi.startLiveDataSimulation();
mockApi.speedStream.listen((speed) => print(speed));
mockApi.locationStream.listen((location) => print(location));
```

## 🔐 Authentication

**Demo Credentials**:
- Phone: Any number
- OTP: `123456`

## 🛠️ Custom Widgets

- `AnimatedToggleSwitch`: Engine lock/unlock toggle
- `AnimatedCircularGauge`: Speed/battery indicator
- `GlassmorphicCard`: Reusable card component
- `LoadingSkeleton`: Shimmer loading effect
- `CustomFAB`: Enhanced floating action button

## 📱 Supported Platforms

- ✅ Android 6.0+ (API 21+)
- ✅ iOS 11.0+

## 🎯 Performance Features

- Lazy loading of screens
- Image caching
- Efficient state management
- Memory optimization
- Smooth animations

## 📄 License

MIT License

## 👨‍💻 Version

**Version**: 1.0.0  
**Status**: Production Ready ✅