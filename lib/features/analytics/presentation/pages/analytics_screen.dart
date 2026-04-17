import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:smartride_360/core/theme/app_colors.dart';
import 'package:smartride_360/data/models/models.dart';
import 'package:smartride_360/data/services/mock_api_service.dart';
import 'package:smartride_360/shared/widgets/custom_widgets.dart';

/// Ride Analytics Screen
class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({Key? key}) : super(key: key);

  @override
  State<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen>
    with SingleTickerProviderStateMixin {
  late MockApiService _apiService;
  late TabController _tabController;
  late RideData _rideData;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _apiService = MockApiService();
    _tabController = TabController(length: 3, vsync: this);
    _loadAnalytics();
  }

  void _loadAnalytics() async {
    final data = await _apiService.getRideAnalytics('bike_001');
    if (mounted) {
      setState(() {
        _rideData = data;
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ride Analytics'),
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Daily'),
            Tab(text: 'Weekly'),
            Tab(text: 'Monthly'),
          ],
        ),
      ),
      body: _isLoading
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircularProgressIndicator(
                    valueColor:
                        AlwaysStoppedAnimation<Color>(AppColors.neonBlue),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Loading analytics...',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            )
          : TabBarView(
              controller: _tabController,
              children: [
                _buildAnalyticsView('Daily'),
                _buildAnalyticsView('Weekly'),
                _buildAnalyticsView('Monthly'),
              ],
            ),
    );
  }

  Widget _buildAnalyticsView(String timeframe) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Summary Cards
          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  icon: Icons.speed,
                  label: 'Avg Speed',
                  value: '${_rideData.avgSpeed.toStringAsFixed(1)} km/h',
                  color: AppColors.neonBlue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                  icon: Icons.speed,
                  label: 'Max Speed',
                  value: '${_rideData.maxSpeed.toStringAsFixed(1)} km/h',
                  color: AppColors.neonGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _buildSummaryCard(
                  icon: Icons.route,
                  label: 'Distance',
                  value: '${_rideData.distance.toStringAsFixed(1)} km',
                  color: const Color(0xFFFFB84D),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildSummaryCard(
                  icon: Icons.timer,
                  label: 'Duration',
                  value: '${(_rideData.duration ~/ 60)} min',
                  color: const Color(0xFFBB86FC),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Speed Chart
          GlassmorphicCard(
            showGradient: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Speed Over Time',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 200,
                  child: LineChart(
                    LineChartData(
                      gridData: FlGridData(show: false),
                      titlesData: FlTitlesData(show: false),
                      borderData: FlBorderData(show: false),
                      lineBarsData: [
                        LineChartBarData(
                          spots: _rideData.speedPoints
                              .asMap()
                              .entries
                              .map((e) => FlSpot(e.key.toDouble(), e.value.speed))
                              .toList(),
                          isCurved: true,
                          color: AppColors.neonBlue,
                          dotData: FlDotData(show: false),
                          belowBarData: BarAreaData(
                            show: true,
                            color:
                                AppColors.neonBlue.withOpacity(0.2),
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

          // Ride Behavior
          GlassmorphicCard(
            showGradient: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ride Behavior',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.error.withOpacity(0.2),
                            ),
                            child: Center(
                              child: Text(
                                '${_rideData.harshBrakingCount.toStringAsFixed(0)}',
                                style: TextStyle(
                                  color: AppColors.error,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Harsh Braking',
                            style: Theme.of(context).textTheme.labelSmall,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFFFB84D).withOpacity(0.2),
                            ),
                            child: Center(
                              child: Text(
                                '${_rideData.harshAccelerationCount.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  color: Color(0xFFFFB84D),
                                  fontWeight: FontWeight.w700,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Harsh Acceleration',
                            style: Theme.of(context).textTheme.labelSmall,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSummaryCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return GlassmorphicCard(
      showGradient: true,
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.2),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(color: color, fontWeight: FontWeight.w700),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
