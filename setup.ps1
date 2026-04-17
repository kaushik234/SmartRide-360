# Windows Setup Script for SmartRide 360
# Run this script in PowerShell as Administrator

Write-Host "🚀 SmartRide 360 - Flutter Project Setup (Windows)" -ForegroundColor Cyan
Write-Host "=================================================" -ForegroundColor Cyan
Write-Host ""

# Check Flutter installation
$flutterPath = & where.exe flutter 2>$null
if (-not $flutterPath) {
    Write-Host "❌ Flutter is not installed!" -ForegroundColor Red
    Write-Host "Please install Flutter from https://flutter.dev/docs/get-started/install" -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ Flutter installed" -ForegroundColor Green
flutter --version
Write-Host ""

# Clean previous builds
Write-Host "🧹 Cleaning previous builds..." -ForegroundColor Yellow
flutter clean

Write-Host ""
Write-Host "📦 Getting dependencies..." -ForegroundColor Yellow
flutter pub get

Write-Host ""
Write-Host "🔧 Running code generation..." -ForegroundColor Yellow
flutter pub run build_runner build --delete-conflicting-outputs

Write-Host ""
Write-Host "📱 Analyzing project..." -ForegroundColor Yellow
flutter analyze --no-congratulate

Write-Host ""
Write-Host "✅ Setup Complete!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Cyan
Write-Host "1. Update Firebase credentials (if needed)" -ForegroundColor White
Write-Host "   - Android: android/app/google-services.json" -ForegroundColor Gray
Write-Host "   - iOS: ios/Runner/GoogleService-Info.plist" -ForegroundColor Gray
Write-Host ""
Write-Host "2. Update API keys in .env file" -ForegroundColor White
Write-Host ""
Write-Host "3. Run the app:" -ForegroundColor White
Write-Host "   flutter run" -ForegroundColor Gray
Write-Host ""
