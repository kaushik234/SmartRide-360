// Models for the app

class BikeData {
  final String id;
  final String name;
  final String model;
  final String batteryHealth;
  final double batteryPercentage;
  final double voltage;
  final bool isEngineOn;
  final bool isLocked;
  final double speed;
  final double distance;
  final double latitude;
  final double longitude;
  final DateTime lastUpdate;

  BikeData({
    required this.id,
    required this.name,
    required this.model,
    required this.batteryHealth,
    required this.batteryPercentage,
    required this.voltage,
    required this.isEngineOn,
    required this.isLocked,
    required this.speed,
    required this.distance,
    required this.latitude,
    required this.longitude,
    required this.lastUpdate,
  });

  factory BikeData.fromJson(Map<String, dynamic> json) {
    return BikeData(
      id: json['id'] as String,
      name: json['name'] as String? ?? 'My Bike',
      model: json['model'] as String? ?? 'SmartRide Pro',
      batteryHealth: json['batteryHealth'] as String? ?? 'Good',
      batteryPercentage: (json['batteryPercentage'] as num?)?.toDouble() ?? 85.0,
      voltage: (json['voltage'] as num?)?.toDouble() ?? 48.0,
      isEngineOn: json['isEngineOn'] as bool? ?? false,
      isLocked: json['isLocked'] as bool? ?? true,
      speed: (json['speed'] as num?)?.toDouble() ?? 0.0,
      distance: (json['distance'] as num?)?.toDouble() ?? 0.0,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 28.6139,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 77.2090,
      lastUpdate: json['lastUpdate'] != null
          ? DateTime.parse(json['lastUpdate'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'model': model,
      'batteryHealth': batteryHealth,
      'batteryPercentage': batteryPercentage,
      'voltage': voltage,
      'isEngineOn': isEngineOn,
      'isLocked': isLocked,
      'speed': speed,
      'distance': distance,
      'latitude': latitude,
      'longitude': longitude,
      'lastUpdate': lastUpdate.toIso8601String(),
    };
  }

  BikeData copyWith({
    String? id,
    String? name,
    String? model,
    String? batteryHealth,
    double? batteryPercentage,
    double? voltage,
    bool? isEngineOn,
    bool? isLocked,
    double? speed,
    double? distance,
    double? latitude,
    double? longitude,
    DateTime? lastUpdate,
  }) {
    return BikeData(
      id: id ?? this.id,
      name: name ?? this.name,
      model: model ?? this.model,
      batteryHealth: batteryHealth ?? this.batteryHealth,
      batteryPercentage: batteryPercentage ?? this.batteryPercentage,
      voltage: voltage ?? this.voltage,
      isEngineOn: isEngineOn ?? this.isEngineOn,
      isLocked: isLocked ?? this.isLocked,
      speed: speed ?? this.speed,
      distance: distance ?? this.distance,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      lastUpdate: lastUpdate ?? this.lastUpdate,
    );
  }
}

class RideData {
  final String id;
  final DateTime startTime;
  final DateTime? endTime;
  final double distance;
  final double avgSpeed;
  final double maxSpeed;
  final int duration;
  final List<SpeedDataPoint> speedPoints;
  final List<LocationPoint> routePoints;
  final double harshBrakingCount;
  final double harshAccelerationCount;

  RideData({
    required this.id,
    required this.startTime,
    this.endTime,
    required this.distance,
    required this.avgSpeed,
    required this.maxSpeed,
    required this.duration,
    required this.speedPoints,
    required this.routePoints,
    required this.harshBrakingCount,
    required this.harshAccelerationCount,
  });
}

class SpeedDataPoint {
  final DateTime timestamp;
  final double speed;

  SpeedDataPoint({required this.timestamp, required this.speed});
}

class LocationPoint {
  final double latitude;
  final double longitude;
  final DateTime timestamp;

  LocationPoint({
    required this.latitude,
    required this.longitude,
    required this.timestamp,
  });
}

class User {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String profileImage;
  final List<String> emergencyContacts;

  User({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.profileImage,
    required this.emergencyContacts,
  });
}

class BatteryHistory {
  final DateTime timestamp;
  final double percentage;
  final double voltage;
  final String status;

  BatteryHistory({
    required this.timestamp,
    required this.percentage,
    required this.voltage,
    required this.status,
  });
}

class CrashAlert {
  final String id;
  final DateTime timestamp;
  final double latitude;
  final double longitude;
  final double severity; // 0-1
  final bool sosTriggered;

  CrashAlert({
    required this.id,
    required this.timestamp,
    required this.latitude,
    required this.longitude,
    required this.severity,
    required this.sosTriggered,
  });
}

class ParkingMemory {
  final String id;
  final DateTime parkedAt;
  final double latitude;
  final double longitude;
  final String? address;

  ParkingMemory({
    required this.id,
    required this.parkedAt,
    required this.latitude,
    required this.longitude,
    this.address,
  });
}
