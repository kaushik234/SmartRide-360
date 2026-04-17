import 'package:flutter/material.dart';
import 'package:smartride_360/core/theme/app_colors.dart';
import 'package:smartride_360/data/models/models.dart';
import 'package:smartride_360/data/services/mock_api_service.dart';
import 'package:smartride_360/shared/widgets/custom_widgets.dart';

/// Crash Detection Screen
class CrashScreen extends StatefulWidget {
  const CrashScreen({Key? key}) : super(key: key);

  @override
  State<CrashScreen> createState() => _CrashScreenState();
}

class _CrashScreenState extends State<CrashScreen>
    with SingleTickerProviderStateMixin {
  late MockApiService _apiService;
  CrashAlert? _crashAlert;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;
  bool _sosTriggered = false;
  int _countdownTimer = 10;

  @override
  void initState() {
    super.initState();
    _apiService = MockApiService();
    
    // Setup pulse animation
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 1, end: 1.2).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  void _triggerCrashSimulation() async {
    final crash = await _apiService.simulateCrashDetection();
    setState(() => _crashAlert = crash);
    _startCountdown();
  }

  void _startCountdown() {
    _countdownTimer = 10;
    Future.delayed(const Duration(seconds: 1), () {
      if (_countdownTimer > 0 && mounted && !_sosTriggered) {
        setState(() => _countdownTimer--);
        _startCountdown();
      }
    });
  }

  void _triggerSOS() {
    setState(() => _sosTriggered = true);
    _apiService.sendEmergencyAlert({
      'crashLat': _crashAlert?.latitude,
      'crashLng': _crashAlert?.longitude,
      'severity': _crashAlert?.severity,
    });

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        title: Text(
          'SOS Sent!',
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(color: AppColors.neonGreen),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle,
              color: AppColors.neonGreen,
              size: 60,
            ),
            const SizedBox(height: 16),
            Text(
              'Emergency services alerted!',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Help is on the way',
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: AppColors.darkTextSecondary),
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _crashAlert = null;
                _sosTriggered = false;
              });
            },
            child: Text(
              'OK',
              style: TextStyle(color: AppColors.neonGreen),
            ),
          ),
        ],
      ),
    );
  }

  void _cancelAlert() {
    setState(() {
      _crashAlert = null;
      _sosTriggered = false;
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Crash Detection'),
        elevation: 0,
      ),
      body: _crashAlert == null
          ? _buildNoCrashUI()
          : _buildCrashAlertUI(),
    );
  }

  Widget _buildNoCrashUI() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.neonGreen.withOpacity(0.2),
              ),
              child: Icon(
                Icons.health_and_safety,
                size: 60,
                color: AppColors.neonGreen,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'System Status: Normal',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'No crashes detected',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            
            // Demo Button
            ElevatedButton.icon(
              onPressed: _triggerCrashSimulation,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.warning),
              label: const Text('Simulate Crash (Demo)'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCrashAlertUI() {
    return Stack(
      children: [
        // Background Alert
        Container(
          color: AppColors.error.withOpacity(0.1),
        ),

        SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SizedBox(height: 24),

              // Alert Icon (Animated)
              ScaleTransition(
                scale: _pulseAnimation,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.error,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.error.withOpacity(0.5),
                        blurRadius: 30,
                        spreadRadius: 10,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.warning,
                    color: Colors.white,
                    size: 60,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Alert Title
              Text(
                'CRASH DETECTED!',
                style: Theme.of(context)
                    .textTheme
                    .displaySmall
                    ?.copyWith(
                      color: AppColors.error,
                      fontWeight: FontWeight.w900,
                    ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),

              // Severity
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.error),
                ),
                child: Text(
                  'Severity: ${(_crashAlert!.severity * 100).toStringAsFixed(0)}%',
                  style: TextStyle(
                    color: AppColors.error,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Crash Details
              GlassmorphicCard(
                showGradient: true,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Incident Details',
                      style: Theme.of(context)
                          .textTheme
                          .headlineSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 16),
                    _buildDetailRow(
                      'Location',
                      '${_crashAlert!.latitude.toStringAsFixed(4)}, ${_crashAlert!.longitude.toStringAsFixed(4)}',
                    ),
                    _buildDetailRow(
                      'Time',
                      '${_crashAlert!.timestamp.hour}:${_crashAlert!.timestamp.minute}',
                    ),
                    _buildDetailRow(
                      'Status',
                      _sosTriggered ? 'SOS Triggered' : 'Pending',
                      valueColor: _sosTriggered
                          ? AppColors.neonGreen
                          : AppColors.error,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Countdown Timer
              if (!_sosTriggered)
                Column(
                  children: [
                    Text(
                      'Auto-SOS in',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.error,
                          width: 3,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '$_countdownTimer',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: AppColors.error,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),

              // Buttons
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _sosTriggered ? null : _triggerSOS,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        _sosTriggered ? Icons.check_circle : Icons.phone,
                      ),
                      const SizedBox(width: 12),
                      Text(
                        _sosTriggered
                            ? 'SOS SENT - HELP ON THE WAY'
                            : 'SEND SOS NOW',
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Cancel Button
              if (!_sosTriggered)
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton(
                    onPressed: _cancelAlert,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.darkTextSecondary),
                    ),
                    child: const Text('Cancel Alert'),
                  ),
                ),

              const SizedBox(height: 32),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            value,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: valueColor ?? AppColors.neonBlue,
                ),
          ),
        ],
      ),
    );
  }
}
