import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:smartride_360/core/theme/app_colors.dart';
import 'package:smartride_360/data/models/models.dart';
import 'package:smartride_360/data/services/mock_api_service.dart';
import 'package:smartride_360/shared/widgets/custom_widgets.dart';

/// Battery Health Screen
class BatteryScreen extends StatefulWidget {
  const BatteryScreen({Key? key}) : super(key: key);

  @override
  State<BatteryScreen> createState() => _BatteryScreenState();
}

class _BatteryScreenState extends State<BatteryScreen> {
  late MockApiService _apiService;
  late List<BatteryHistory> _batteryHistory;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _apiService = MockApiService();
    _loadBatteryData();
  }

  void _loadBatteryData() async {
    final data = await _apiService.getBatteryHistory();
    if (mounted) {
      setState(() {
        _batteryHistory = data;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Battery Health'),
        elevation: 0,
      ),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  LoadingSkeleton(
                    width: 150,
                    height: 150,
                    borderRadius: BorderRadius.circular(75),
                  ),
                  const SizedBox(height: 24),
                  LoadingSkeleton(
                    width: 200,
                    height: 20,
                  ),
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Battery Gauge
                  GlassmorphicCard(
                    showGradient: true,
                    child: Column(
                      children: [
                        AnimatedCircularGauge(
                          value: _batteryHistory.last.percentage,
                          maxValue: 100,
                          label: 'Current Battery',
                          unit: '%',
                          color: _getHealthColor(_batteryHistory.last.percentage),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(
                              child: _buildBatteryInfo(
                                label: 'Voltage',
                                value: '${_batteryHistory.last.voltage.toStringAsFixed(1)}V',
                                color: AppColors.neonBlue,
                              ),
                            ),
                            Expanded(
                              child: _buildBatteryInfo(
                                label: 'Status',
                                value: _batteryHistory.last.status,
                                color: AppColors.neonGreen,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Charging History Graph
                  GlassmorphicCard(
                    showGradient: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '24-Hour History',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 180,
                          child: LineChart(
                            LineChartData(
                              gridData: FlGridData(show: false),
                              titlesData: FlTitlesData(show: false),
                              borderData: FlBorderData(show: false),
                              lineBarsData: [
                                LineChartBarData(
                                  spots: _batteryHistory
                                      .asMap()
                                      .entries
                                      .map((e) =>
                                          FlSpot(e.key.toDouble(), e.value.percentage))
                                      .toList(),
                                  isCurved: true,
                                  color: AppColors.neonGreen,
                                  dotData: FlDotData(show: false),
                                  belowBarData: BarAreaData(
                                    show: true,
                                    color: AppColors.neonGreen.withOpacity(0.2),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Tips
                  GlassmorphicCard(
                    showGradient: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Battery Tips',
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 12),
                        _buildTip(context, 'Keep battery between 20-80% for optimal health'),
                        _buildTip(context, 'Avoid deep discharge regularly'),
                        _buildTip(context, 'Charge in cool, dry environment'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
    );
  }

  Widget _buildBatteryInfo({
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(color: color, fontWeight: FontWeight.w700),
        ),
      ],
    );
  }

  Widget _buildTip(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: AppColors.neonGreen, size: 16),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }

  Color _getHealthColor(double percentage) {
    if (percentage >= 80) return AppColors.neonGreen;
    if (percentage >= 60) return AppColors.neonBlue;
    if (percentage >= 40) return const Color(0xFFFFB84D);
    return AppColors.error;
  }
}
