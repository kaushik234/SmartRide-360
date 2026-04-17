import 'package:flutter/material.dart';
import 'package:smartride_360/core/theme/app_colors.dart';
import 'package:smartride_360/data/models/models.dart';
import 'package:smartride_360/data/services/mock_api_service.dart';
import 'package:smartride_360/shared/widgets/custom_widgets.dart';
import 'package:intl/intl.dart';

/// Parking Memory Screen
class ParkingScreen extends StatefulWidget {
  const ParkingScreen({Key? key}) : super(key: key);

  @override
  State<ParkingScreen> createState() => _ParkingScreenState();
}

class _ParkingScreenState extends State<ParkingScreen> {
  late MockApiService _apiService;
  late ParkingMemory _parkingMemory;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _apiService = MockApiService();
    _loadParkingData();
  }

  void _loadParkingData() async {
    final data = await _apiService.getParkingMemory();
    if (mounted) {
      setState(() {
        _parkingMemory = data;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parking Memory'),
        elevation: 0,
      ),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LoadingSkeleton(
                    width: double.infinity,
                    height: 300,
                  ),
                ],
              ),
            )
          : Stack(
              children: [
                // Map Preview (Simulated)
                Container(
                  height: MediaQuery.of(context).size.height * 0.5,
                  color: AppColors.darkCard,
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
                        'Last Parked Location\nLat: ${_parkingMemory.latitude.toStringAsFixed(4)}\nLng: ${_parkingMemory.longitude.toStringAsFixed(4)}',
                        textAlign: TextAlign.center,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: AppColors.neonBlue),
                      ),
                    ],
                  ),
                ),

                // Parking Details Card (Bottom Sheet Style)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: GlassmorphicCard(
                          showGradient: true,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Header
                              Row(
                                children: [
                                  Icon(
                                    Icons.local_parking,
                                    color: AppColors.neonGreen,
                                  ),
                                  const SizedBox(width: 12),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Parked At',
                                        style: Theme.of(context)
                                            .textTheme
                                            .labelSmall,
                                      ),
                                      text(
                                        DateFormat('MMM dd, hh:mm a')
                                            .format(_parkingMemory.parkedAt),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),

                              // Address
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.neonGreen.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: AppColors.neonGreen.withOpacity(0.3),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Location Address',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                            color: AppColors.neonGreen,
                                          ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _parkingMemory.address ??
                                          'Unknown Location',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Coordinates
                              Row(
                                children: [
                                  Expanded(
                                    child: _buildCoordinateInfo(
                                      context,
                                      label: 'Latitude',
                                      value: _parkingMemory.latitude
                                          .toStringAsFixed(6),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _buildCoordinateInfo(
                                      context,
                                      label: 'Longitude',
                                      value: _parkingMemory.longitude
                                          .toStringAsFixed(6),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),

                              // Navigate Button
                              SizedBox(
                                width: double.infinity,
                                height: 48,
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Navigating to ${_parkingMemory.address}...',
                                            ),
                                            duration:
                                                const Duration(seconds: 2),
                                          ),
                                        );
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.neonGreen,
                                    foregroundColor: Colors.white,
                                  ),
                                  icon: const Icon(Icons.navigation),
                                  label: const Text('Navigate Back'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget text(String text, {TextStyle? style}) {
    return Text(text, style: style);
  }

  Widget _buildCoordinateInfo({
    required BuildContext context,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.neonBlue.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.neonBlue.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .labelSmall
                ?.copyWith(color: AppColors.neonBlue),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
