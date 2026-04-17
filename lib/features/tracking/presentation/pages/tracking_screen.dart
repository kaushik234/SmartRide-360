import 'package:flutter/material.dart';
import 'package:smartride_360/core/theme/app_colors.dart';
import 'package:smartride_360/data/services/mock_api_service.dart';
import 'package:smartride_360/shared/widgets/custom_widgets.dart';

/// Live GPS Tracking Screen
class TrackingScreen extends StatefulWidget {
  const TrackingScreen({Key? key}) : super(key: key);

  @override
  State<TrackingScreen> createState() => _TrackingScreenState();
}

class _TrackingScreenState extends State<TrackingScreen> {
  late MockApiService _apiService;
  double _currentLat = 28.6139;
  double _currentLng = 77.2090;
  bool _isTracking = false;

  @override
  void initState() {
    super.initState();
    _apiService = MockApiService();
  }

  void _startTracking() {
    setState(() => _isTracking = true);
    _apiService.startLiveDataSimulation();
    
    _apiService.locationStream.listen((location) {
      if (mounted) {
        setState(() {
          _currentLat = location['latitude'] ?? _currentLat;
          _currentLng = location['longitude'] ?? _currentLng;
        });
      }
    });
  }

  void _stopTracking() {
    setState(() => _isTracking = false);
    _apiService.stopLiveDataSimulation();
  }

  @override
  void dispose() {
    _apiService.stopLiveDataSimulation();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Tracking'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Map Preview (Simulated)
          Expanded(
            child: Container(
              color: AppColors.darkBg.withOpacity(0.5),
              child: Stack(
                children: [
                  // Map background
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.darkCard,
                          AppColors.darkBg,
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.map,
                          size: 80,
                          color: AppColors.neonBlue.withOpacity(0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Google Maps Integration\nLatitude: ${_currentLat.toStringAsFixed(4)}\nLongitude: ${_currentLng.toStringAsFixed(4)}',
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: AppColors.neonBlue,
                              ),
                        ),
                      ],
                    ),
                  ),

                  // Bike marker (animated)
                  if (_isTracking)
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.neonGreen,
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.neonGreen.withOpacity(0.5),
                                blurRadius: 15,
                                spreadRadius: 5,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.two_wheeler,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                  // Floating Control Buttons
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Column(
                      children: [
                        FloatingActionButton(
                          mini: true,
                          backgroundColor: AppColors.neonBlue,
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Zoom In'),
                                duration: Duration(milliseconds: 500),
                              ),
                            );
                          },
                          child: const Icon(Icons.add),
                        ),
                        const SizedBox(height: 8),
                        FloatingActionButton(
                          mini: true,
                          backgroundColor: AppColors.neonGreen,
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Zoom Out'),
                                duration: Duration(milliseconds: 500),
                              ),
                            );
                          },
                          child: const Icon(Icons.remove),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom Controls
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: _isTracking ? _stopTracking : _startTracking,
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          _isTracking ? AppColors.error : AppColors.neonGreen,
                      foregroundColor: Colors.white,
                    ),
                    icon: Icon(_isTracking ? Icons.stop : Icons.play_arrow),
                    label: Text(_isTracking ? 'Stop Tracking' : 'Start Tracking'),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Real-time bike position with route trail',
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
