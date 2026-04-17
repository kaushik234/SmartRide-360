import 'dart:async';
import 'dart:math';
import 'package:smartride_360/data/models/models.dart';

/// Mock API Service for simulating real-time bike data
/// In production, this would be replaced with actual API calls
class MockApiService {
  static final MockApiService _instance = MockApiService._internal();

  factory MockApiService() {
    return _instance;
  }

  MockApiService._internal();

  // Simulate live data streams
  final _speedStreamController = StreamController<double>.broadcast();
  final _locationStreamController =
      StreamController<Map<String, double>>.broadcast();
  final _bikeDataStreamController = StreamController<BikeData>.broadcast();

  Stream<double> get speedStream => _speedStreamController.stream;
  Stream<Map<String, double>> get locationStream =>
      _locationStreamController.stream;
  Stream<BikeData> get bikeDataStream => _bikeDataStreamController.stream;

  late Timer _speedSimulationTimer;
  late Timer _locationSimulationTimer;

  double _currentSpeed = 0.0;
  double _currentLatitude = 28.6139;
  double _currentLongitude = 77.2090;

  /// Start simulating real-time data
  void startLiveDataSimulation() {
    // Simulate speed changes
    _speedSimulationTimer = Timer.periodic(Duration(milliseconds: 500), (_) {
      _currentSpeed = _simulateSpeed();
      _speedStreamController.add(_currentSpeed);
    });

    // Simulate location changes
    _locationSimulationTimer = Timer.periodic(Duration(milliseconds: 1000), (_) {
      _currentLatitude += (Random().nextDouble() - 0.5) * 0.0005;
      _currentLongitude += (Random().nextDouble() - 0.5) * 0.0005;
      _locationStreamController.add({
        'latitude': _currentLatitude,
        'longitude': _currentLongitude,
      });
    });
  }

  /// Stop simulating live data
  void stopLiveDataSimulation() {
    _speedSimulationTimer.cancel();
    _locationSimulationTimer.cancel();
  }

  /// Simulate realistic speed variations
  double _simulateSpeed() {
    final random = Random();
    if (_currentSpeed == 0.0) {
      return random.nextBool() ? random.nextDouble() * 5 : 0.0;
    }

    final change = (random.nextDouble() - 0.5) * 10;
    _currentSpeed = (_currentSpeed + change).clamp(0.0, 80.0);
    return _currentSpeed;
  }

  // Mock API Methods

  /// Authenticate using OTP
  Future<Map<String, dynamic>> authenticateOTP(String phone, String otp) async {
    await Future.delayed(const Duration(seconds: 1));
    return {
      'success': otp == '123456', // Mock: correct OTP is 123456
      'token': 'mock_token_${DateTime.now().millisecond}',
      'user': {
        'id': 'user_001',
        'name': 'John Rider',
        'phone': phone,
        'email': 'john@smartride.com',
      }
    };
  }

  /// Request OTP
  Future<bool> requestOTP(String phone) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  /// Get bike data
  Future<BikeData> getBikeData() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return BikeData(
      id: 'bike_001',
      name: 'My SmartRide',
      model: 'SmartRide Pro 2024',
      batteryHealth: 'Good',
      batteryPercentage: 85.0 + Random().nextDouble() * 10,
      voltage: 48.5 + Random().nextDouble() * 2,
      isEngineOn: Random().nextBool(),
      isLocked: true,
      speed: 0.0,
      distance: 1250.5,
      latitude: _currentLatitude,
      longitude: _currentLongitude,
      lastUpdate: DateTime.now(),
    );
  }

  /// Toggle engine lock
  Future<bool> toggleEngineLock(String bikeId, bool lock) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return true;
  }

  /// Get ride analytics
  Future<RideData> getRideAnalytics(String bikeId) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final now = DateTime.now();
    final speedPoints = List.generate(
      20,
      (i) => SpeedDataPoint(
        timestamp: now.subtract(Duration(minutes: 20 - i)),
        speed: Random().nextDouble() * 60,
      ),
    );

    final routePoints = List.generate(
      10,
      (i) => LocationPoint(
        latitude: 28.6139 + (Random().nextDouble() - 0.5) * 0.01,
        longitude: 77.2090 + (Random().nextDouble() - 0.5) * 0.01,
        timestamp: now.subtract(Duration(minutes: 30 - i * 3)),
      ),
    );

    return RideData(
      id: 'ride_001',
      startTime: now.subtract(const Duration(hours: 2)),
      endTime: now,
      distance: 15.8,
      avgSpeed: 32.5,
      maxSpeed: 65.3,
      duration: 120,
      speedPoints: speedPoints,
      routePoints: routePoints,
      harshBrakingCount: 3,
      harshAccelerationCount: 2,
    );
  }

  /// Get battery history
  Future<List<BatteryHistory>> getBatteryHistory() async {
    await Future.delayed(const Duration(milliseconds: 500));

    final now = DateTime.now();
    return List.generate(
      24,
      (i) => BatteryHistory(
        timestamp: now.subtract(Duration(hours: 24 - i)),
        percentage: 50 + Random().nextDouble() * 50,
        voltage: 46 + Random().nextDouble() * 5,
        status: Random().nextDouble() > 0.3 ? 'Good' : 'Charging',
      ),
    );
  }

  /// Get parking memory
  Future<ParkingMemory> getParkingMemory() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return ParkingMemory(
      id: 'parking_001',
      parkedAt: DateTime.now().subtract(const Duration(hours: 3)),
      latitude: 28.6200,
      longitude: 77.2100,
      address: 'Sector 5, Noida, UP',
    );
  }

  /// Send emergency alert
  Future<bool> sendEmergencyAlert(Map<String, dynamic> alertData) async {
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  /// Get emergency contacts
  Future<List<Map<String, String>>> getEmergencyContacts() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return [
      {'name': 'Mom', 'phone': '+91 98765 43210'},
      {'name': 'Dad', 'phone': '+91 87654 32109'},
      {'name': 'Best Friend', 'phone': '+91 76543 21098'},
    ];
  }

  /// Simulate crash detection
  Future<CrashAlert> simulateCrashDetection() async {
    await Future.delayed(const Duration(milliseconds: 500));

    return CrashAlert(
      id: 'crash_${DateTime.now().millisecondsSinceEpoch}',
      timestamp: DateTime.now(),
      latitude: _currentLatitude,
      longitude: _currentLongitude,
      severity: 0.7,
      sosTriggered: false,
    );
  }

  /// Cleanup
  void dispose() {
    _speedStreamController.close();
    _locationStreamController.close();
    _bikeDataStreamController.close();
    stopLiveDataSimulation();
  }
}
