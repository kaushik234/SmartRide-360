#!/bin/bash
# SmartRide 360 - Project Setup Script

echo "🚀 SmartRide 360 - Flutter Project Setup"
echo "=========================================="
echo ""

# Check Flutter installation
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed!"
    echo "Please install Flutter from https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo "✅ Flutter installed: $(flutter --version | head -1)"
echo ""

# Clean previous builds
echo "🧹 Cleaning previous builds..."
flutter clean

echo ""
echo "📦 Getting dependencies..."
flutter pub get

echo ""
echo "🔧 Running code generation..."
flutter pub run build_runner build --delete-conflicting-outputs

echo ""
echo "📱 Analyzing project..."
flutter analyze --no-congratulate || echo "ℹ️ Some lint warnings (non-critical)"

echo ""
echo "✅ Setup Complete!"
echo ""
echo "Next steps:"
echo "1. Update Firebase credentials (if needed):"
echo "   - Android: android/app/google-services.json"
echo "   - iOS: ios/Runner/GoogleService-Info.plist"
echo ""
echo "2. Update API keys in .env file"
echo ""
echo "3. Run the app:"
echo "   flutter run"
echo ""
echo "4. Or run on specific device:"
echo "   flutter run -d <device_id>"
echo ""
