class AppConstants {
  // App Info
  static const String appName = 'SmartRide 360';
  static const String appVersion = '1.0.0';
  static const String tagline = 'Smart Protection for Your Ride';

  // API Configuration
  static const String baseUrl = 'https://api.smartride.example.com/v1';
  static const String wsUrl = 'wss://ws.smartride.example.com/v1';
  
  // Duration Constants
  static const Duration networkTimeout = Duration(seconds: 30);
  static const Duration splashDuration = Duration(seconds: 3);
  static const Duration animationDuration = Duration(milliseconds: 600);
  static const Duration pageTransitionDuration = Duration(milliseconds: 300);

  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userDataKey = 'user_data';
  static const String bikeDataKey = 'bike_data';
  static const String rideHistoryKey = 'ride_history';
  static const String settingsKey = 'app_settings';

  // Default Values
  static const double defaultBatteryLevel = 85.0;
  static const double defaultSpeed = 0.0;
  static const double defaultDistance = 0.0;
  
  // OTP Configuration
  static const int otpLength = 6;
  static const int otpResendTimeout = 60;

  // Map Configuration
  static const double defaultZoomLevel = 15.0;
  static const double initialCameraZoom = 13.0;
}
