# SmartRide 360 - Development & Setup Guide

## 📋 Table of Contents
1. [Project Setup](#project-setup)
2. [Architecture Overview](#architecture-overview)
3. [Features Implementation](#features-implementation)
4. [Code Examples](#code-examples)
5. [API Integration](#api-integration)
6. [Best Practices](#best-practices)

## Project Setup

### Environment Setup

1. **Flutter Installation**
   ```bash
   # Check Flutter version
   flutter --version
   
   # Ensure Flutter is properly set up
   flutter doctor
   ```

2. **Clone and Setup Project**
   ```bash
   git clone <repo-url>
   cd SmartRide-360
   
   # Get dependencies
   flutter pub get
   
   # Generate necessary files
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

3. **Running the App**
   ```bash
   # Debug mode
   flutter run
   
   # Release mode
   flutter run --release
   
   # Web (Future)
   flutter run -d chrome
   ```

## Architecture Overview

### Clean Architecture Pattern

```
Data Layer
  ├── Models (Data structures)
  ├── Services (API, Database)
  └── Repositories (Data access)

Domain Layer
  ├── Entities
  ├── Use Cases
  └── Repository Interfaces

Presentation Layer
  ├── Pages (Screens)
  ├── Widgets (Components)
  ├── View Models / Providers
  └── State Management
```

### State Management: Riverpod

```dart
// Create a Riverpod provider
final bikeDataProvider = FutureProvider((ref) async {
  final apiService = ref.read(mockApiServiceProvider);
  return apiService.getBikeData();
});

// Consume in widget
@override
Widget build(BuildContext context, WidgetRef ref) {
  final bikeData = ref.watch(bikeDataProvider);
  
  return bikeData.when(
    data: (data) => BikeCard(data: data),
    loading: () => LoadingSkeleton(),
    error: (err, stack) => ErrorWidget(error: err),
  );
}
```

## Features Implementation

### 1. Dashboard Screen

**Key Components**:
- BikeStatusCard: Displays bike info with animation
- QuickActionsWidget: Lock, Engine, Locate buttons
- BatteryHealthCard: Battery percentage with gauge
- RecentStatsWidget: Last update, location, security status

**Implementation**:
```dart
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late MockApiService _apiService;
  late BikeData _bikeData;
  
  @override
  void initState() {
    super.initState();
    _apiService = MockApiService();
    _initializeBikeData();
  }
  
  void _initializeBikeData() async {
    final bikeData = await _apiService.getBikeData();
    setState(() => _bikeData = bikeData);
  }
}
```

### 2. Live Tracking

**Features**:
- Map preview simulation
- Real-time location updates
- Route visualization
- Marker animation

**WebSocket Integration (Future)**:
```dart
final locationChannel = WebSocketChannel.connect(
  Uri.parse('wss://ws.smartride.example.com/location'),
);

locationChannel.stream.listen((event) {
  final location = json.decode(event);
  updateMapMarker(location);
});
```

### 3. Ride Analytics

**Charts Used**:
- LineChart: Speed over time
- BarChart: Harsh braking/acceleration

**Integration**:
```dart
LineChartData(
  lineBarsData: [
    LineChartBarData(
      spots: rideData.speedPoints
          .map((p) => FlSpot(p.timestamp.minute.toDouble(), p.speed))
          .toList(),
      isCurved: true,
      color: AppColors.neonBlue,
    ),
  ],
)
```

### 4. Battery Monitoring

**Features**:
- Circular gauge with percentage
- Voltage display
- 24-hour history graph
- Health status color coding

**Color Coding**:
- 🟢 Green: 80%+ (Excellent)
- 🔵 Blue: 60-80% (Good)
- 🟡 Orange: 40-60% (Fair)
- 🔴 Red: <40% (Critical)

### 5. Crash Detection

**SOS Features**:
- Auto-SOS countdown (10 seconds)
- Manual SOS button
- Severity indicator
- Location tracking

**Emergency Alert Flow**:
```
Crash Detected
    ↓
Show Alert UI
    ↓
Start 10-second Countdown
    ↓
User presses SOS / Countdown ends
    ↓
Send Emergency Alert with Location
    ↓
Notify Emergency Contacts
```

## Code Examples

### Custom Toggle Switch

```dart
class AnimatedToggleSwitch extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool> onChanged;
  
  @override
  State<AnimatedToggleSwitch> createState() => _AnimatedToggleSwitchState();
}

class _AnimatedToggleSwitchState extends State<AnimatedToggleSwitch>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offsetAnimation;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
    
    _offsetAnimation = Tween<Offset>(
      begin: Offset(widget.initialValue ? 36 : 0, 0),
      end: Offset(widget.initialValue ? 36 : 0, 0),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }
}
```

### Glassmorphic Card

```dart
class GlassmorphicCard extends StatelessWidget {
  final Widget child;
  final bool showGradient;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: AppColors.darkCard.withOpacity(0.6),
        border: Border.all(
          color: AppColors.neonBlue.withOpacity(0.15),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.neonBlue.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: child,
    );
  }
}
```

### Loading Skeleton

```dart
class LoadingSkeleton extends StatelessWidget {
  final double width;
  final double height;
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: AppColors.darkBorder.withOpacity(0.3),
      ),
      child: ShimmerEffect(child: Container()),
    );
  }
}
```

## API Integration

### Mock vs Real API

**Mock API Service** (Current):
```dart
class MockApiService {
  Future<BikeData> getBikeData() async {
    await Future.delayed(Duration(milliseconds: 500));
    return BikeData(...); // Return mock data
  }
}
```

**Real API Service** (Implementation):
```dart
class RealApiService {
  final Dio dio = Dio(BaseOptions(
    baseUrl: 'https://api.smartride.example.com/v1',
    connectTimeout: AppConstants.networkTimeout,
  ));
  
  Future<BikeData> getBikeData(String token) async {
    try {
      final response = await dio.get(
        '/bike/status',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      return BikeData.fromJson(response.data);
    } on DioException catch (e) {
      throw ApiException(e.message ?? 'Unknown error');
    }
  }
}
```

### WebSocket Real-Time Updates

```dart
class RealtimeDataService {
  late WebSocketChannel _channel;
  
  void connect(String token) {
    _channel = WebSocketChannel.connect(
      Uri.parse('wss://ws.smartride.example.com/v1'),
    );
    
    _channel.sink.add(json.encode({'auth_token': token}));
    _channel.stream.listen(_handleMessage);
  }
  
  void _handleMessage(dynamic message) {
    final data = json.decode(message);
    switch (data['type']) {
      case 'speed_update':
        _speedController.add(data['value']);
        break;
      case 'location_update':
        _locationController.add(data['location']);
        break;
      case 'crash_alert':
        _crashController.add(data['incident']);
        break;
    }
  }
}
```

## Best Practices

### 1. State Management
- Use Riverpod for complex dependencies
- Use Provider for simple state
- Keep state as close to usage as possible
- Avoid Provider/Consumer nesting

### 2. Code Organization
- One screen per file
- Group related widgets in separate files
- Use barrel exports (index.dart)
- Organize by feature, not by type

### 3. Performance
- Use `const` constructors where possible
- Implement `shouldRebuild()` in providers
- Cache images with `cached_network_image`
- Use `ListView.builder` for long lists
- Profile with DevTools

### 4. Error Handling
```dart
try {
  final data = await _apiService.getBikeData();
} on ApiException catch (e) {
  _showErrorSnackBar(e.message);
} on SocketException catch (_) {
  _showErrorSnackBar('No internet connection');
} catch (e) {
  _showErrorSnackBar('Unexpected error');
}
```

### 5. Logging
```dart
final logger = Logger();

logger.d('Debug information');
logger.i('Info message');
logger.w('Warning');
logger.e('Error', error: e, stackTrace: st);
```

### 6. Responsive Design
```dart
// Mobile first approach
double screenWidth = MediaQuery.of(context).size.width;
bool isMobile = screenWidth < 600;

if (isMobile) {
  return MobileLayout();
} else {
  return TabletLayout();
}
```

## Troubleshooting

### Common Issues

**1. Build Errors**
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

**2. Android Build Issues**
```bash
# Update Gradle
cd android
./gradlew clean
./gradlew build
```

**3. iOS Build Issues**
```bash
# Update pods
cd ios
pod deintegrate
pod install
cd ..
flutter run
```

**4. State Management Issues**
- Ensure providers are marked with `final`
- Use `ref.watch()` for listening, `ref.read()` for one-time access
- Avoid circular dependencies

## Performance Metrics

Target metrics:
- App startup: < 2 seconds
- Screen transition: < 300ms
- Data loading: < 1 second
- Animation frame rate: 60 FPS

---

**Last Updated**: 2024  
**Maintained By**: SmartRide Development Team
