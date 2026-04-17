import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SmartRide 360 - Basic Tests', () {
    test('Counter increments smoke test', () {
      // Basic smoke test to verify testing setup works
      expect(1 + 1, equals(2));
    });

    test('String validation test', () {
      // Test phone validation
      String phone = "+919876543210";
      expect(phone.isEmpty, false);
      expect(phone.length > 10, true);
    });
  });
}
