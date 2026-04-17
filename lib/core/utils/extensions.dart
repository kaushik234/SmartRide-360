import 'package:flutter/material.dart';
import 'dart:math';

/// Extension on BuildContext for easier access to theme and media query
extension ContextExtension on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
  ColorScheme get colorScheme => theme.colorScheme;
  
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  Size get screenSize => mediaQuery.size;
  double get screenWidth => screenSize.width;
  double get screenHeight => screenSize.height;
  
  EdgeInsets get padding => mediaQuery.padding;
  EdgeInsets get viewInsets => mediaQuery.viewInsets;
  
  bool get isPortrait => mediaQuery.orientation == Orientation.portrait;
  bool get isLandscape => mediaQuery.orientation == Orientation.landscape;
  
  bool get isMobile => screenWidth < 600;
  bool get isTablet => screenWidth >= 600 && screenWidth < 1200;
  bool get isDesktop => screenWidth >= 1200;
  
  bool get isDarkMode => theme.brightness == Brightness.dark;
}

/// Extension on String for validation and formatting
extension StringExtension on String {
  /// Check if string is a valid phone number
  bool get isValidPhone {
    final phoneRegex = RegExp(r'^\+?[\d\s-()]{10,}$');
    return phoneRegex.hasMatch(this);
  }
  
  /// Check if string is a valid email
  bool get isValidEmail {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(this);
  }
  
  /// Check if string is a valid OTP (6 digits)
  bool get isValidOTP {
    return length == 6 && int.tryParse(this) != null;
  }
  
  /// Capitalize first letter
  String get capitalizeFirst {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }
  
  /// Convert to title case
  String get toTitleCase {
    return split(' ').map((word) => word.capitalizeFirst).join(' ');
  }
  
  /// Check if string contains only digits
  bool get isNumeric => RegExp(r'^[0-9]+$').hasMatch(this);
  
  /// Remove all whitespace
  String get removeWhitespace => replaceAll(RegExp(r'\s+'), '');
}

/// Extension on num for formatting utilities
extension NumExtension on num {
  /// Format as distance (e.g., "12.5 km")
  String get asDistance => '${toStringAsFixed(1)} km';
  
  /// Format as speed (e.g., "65 km/h")
  String get asSpeed => '${toIntRounded()} km/h';
  
  /// Format as percentage (e.g., "85%")
  String get asPercentage => '${toIntRounded()}%';
  
  /// Format as voltage (e.g., "48.5V")
  String get asVoltage => '${toStringAsFixed(1)}V';
  
  /// Convert to integer by rounding
  int toIntRounded() => round();
  
  /// Check if number is positive
  bool get isPositive => this > 0;
  
  /// Check if number is negative
  bool get isNegative => this < 0;
  
  /// Check if number is zero
  bool get isZero => this == 0;
}

/// Extension on Duration for formatting
extension DurationExtension on Duration {
  /// Format duration as "HH:MM:SS"
  String get formatted {
    final hours = inHours;
    final minutes = inMinutes % 60;
    final seconds = inSeconds % 60;
    
    return '${hours.toString().padLeft(2, '0')}:'
        '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }
  
  /// Format duration as brief string (e.g., "2h 30m")
  String get briefFormat {
    if (inHours > 0) {
      final minutes = inMinutes % 60;
      return '${inHours}h ${minutes}m';
    } else if (inMinutes > 0) {
      return '${inMinutes}m';
    } else {
      return '${inSeconds}s';
    }
  }
}

/// Extension on List for utility methods
extension ListExtension<T> on List<T> {
  /// Get first element or null
  T? get firstOrNull => isEmpty ? null : first;
  
  /// Get last element or null
  T? get lastOrNull => isEmpty ? null : last;
  
  /// Group list items by a key
  Map<K, List<T>> groupBy<K>(K Function(T) keyOf) {
    final map = <K, List<T>>{};
    for (final item in this) {
      final key = keyOf(item);
      map.putIfAbsent(key, () => []).add(item);
    }
    return map;
  }
  
  /// Check if list is empty
  bool get isEmpty => length == 0;
  
  /// Check if list is not empty
  bool get isNotEmpty => length > 0;
}

/// Extension on Map for utility methods
extension MapExtension<K, V> on Map<K, V> {
  /// Get value or return default
  V? getOrDefault(K key, V defaultValue) {
    return containsKey(key) ? this[key] : defaultValue;
  }
}

/// Extension on DateTime for formatting
extension DateTimeExtension on DateTime {
  /// Format as "MMM dd, yyyy"
  String get asDate => '$month/$day/$year';
  
  /// Format as "HH:MM AM/PM"
  String get asTime {
    final hour = this.hour > 12 ? this.hour - 12 : this.hour;
    final period = this.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $period';
  }
  
  /// Format as full datetime
  String get asDateTime => '$asDate $asTime';
  
  /// Check if date is today
  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }
  
  /// Check if date is yesterday
  bool get isYesterday {
    final yesterday = DateTime.now().subtract(const Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }
}

/// Utility class for common operations
class AppUtils {
  AppUtils._(); // Private constructor
  
  /// Show a snackbar
  static void showSnackbar(
    BuildContext context, {
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: duration,
        action: actionLabel != null
            ? SnackBarAction(
                label: actionLabel,
                onPressed: onAction ?? () {},
              )
            : null,
      ),
    );
  }
  
  /// Show error dialog
  static void showErrorDialog(
    BuildContext context, {
    required String title,
    required String message,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
  
  /// Show confirmation dialog
  static Future<bool> showConfirmDialog(
    BuildContext context, {
    required String title,
    required String message,
    String confirmText = 'Confirm',
    String cancelText = 'Cancel',
  }) async {
    return await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(cancelText),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(confirmText),
          ),
        ],
      ),
    ) ??
        false;
  }
  
  /// Format number with thousands separator
  static String formatNumber(num number) {
    return number.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (match) => '${match[1]},',
    );
  }
  
  /// Calculate distance between two coordinates
  static double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const earthRadius = 6371; // Radius in km
    
    final dLat = _degreesToRadians(lat2 - lat1);
    final dLon = _degreesToRadians(lon2 - lon1);
    
    final a = (sin(dLat / 2) * sin(dLat / 2)) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);
    
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return earthRadius * c;
  }
  
  static double _degreesToRadians(double degrees) {
    return degrees * (3.14159 / 180);
  }
  
  /// Debounce function calls
  static Future<T> debounce<T>(
    Future<T> Function() callback, {
    Duration delay = const Duration(milliseconds: 500),
  }) async {
    await Future.delayed(delay);
    return callback();
  }
}
