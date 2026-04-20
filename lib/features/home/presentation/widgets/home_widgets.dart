import 'package:flutter/material.dart';
import 'package:smartride_360/core/theme/app_colors.dart';
import 'package:smartride_360/data/models/models.dart';
import 'package:smartride_360/shared/widgets/custom_widgets.dart';

/// Bike Status Card displaying live status
class BikeStatusCard extends StatefulWidget {
  final BikeData bikeData;

  const BikeStatusCard({Key? key, required this.bikeData}) : super(key: key);

  @override
  State<BikeStatusCard> createState() => _BikeStatusCardState();
}

class _BikeStatusCardState extends State<BikeStatusCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();

    _rotateAnimation = Tween<double>(begin: 0, end: 6.28)
        .animate(CurvedAnimation(parent: _animationController, curve: Curves.linear));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassmorphicCard(
      padding: const EdgeInsets.all(20),
      showGradient: true,
      child: Column(
        children: [
          // Bike Model and Status
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.bikeData.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.bikeData.model,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: widget.bikeData.isEngineOn
                      ? AppColors.neonGreen.withOpacity(0.2)
                      : AppColors.neonBlue.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: widget.bikeData.isEngineOn
                        ? AppColors.neonGreen
                        : AppColors.neonBlue,
                  ),
                ),
                child: Text(
                  widget.bikeData.isEngineOn ? 'ACTIVE' : 'IDLE',
                  style: TextStyle(
                    color: widget.bikeData.isEngineOn
                        ? AppColors.neonGreen
                        : AppColors.neonBlue,
                    fontWeight: FontWeight.w700,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Bike Image/Illustration (Animated)
          AnimatedBuilder(
            animation: _rotateAnimation,
            builder: (context, child) {
              final value = _rotateAnimation.value;

              return Container(
                width: double.infinity,
                height: 120,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      AppColors.neonBlue.withOpacity(
                        (0.1 + value * 0.15).clamp(0.0, 0.3),
                      ),
                      AppColors.neonGreen.withOpacity(
                        (0.1 + value * 0.15).clamp(0.0, 0.3),
                      ),
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.neonBlue.withOpacity(
                        (0.3 + value * 0.15).clamp(0.0, 0.3),
                      ),
                      blurRadius: 20 + (value * 15),
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Transform.scale(
                  scale: 0.95 + (value * 0.1),
                  child: Icon(
                    Icons.two_wheeler,
                    size: 70,
                    color: AppColors.neonBlue,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),

          // Speed and Distance Row
          Row(
            children: [
              Expanded(
                child: _buildStatusItem(
                  context,
                  icon: Icons.speed,
                  label: 'Speed',
                  value: '${widget.bikeData.speed.toStringAsFixed(1)} km/h',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatusItem(
                  context,
                  icon: Icons.route,
                  label: 'Distance',
                  value:
                      '${widget.bikeData.distance.toStringAsFixed(1)} km',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.neonBlue.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.neonBlue.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.neonBlue, size: 20),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall,
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.neonGreen,
                ),
          ),
        ],
      ),
    );
  }
}

/// Quick Actions Widget
class QuickActionsWidget extends StatelessWidget {
  final bool isEngineOn;
  final bool isLocked;
  final VoidCallback onToggleEngine;
  final VoidCallback onToggleLock;
  final VoidCallback onLocateBike;
  final VoidCallback onEmergencyAlert;

  const QuickActionsWidget({
    Key? key,
    required this.isEngineOn,
    required this.isLocked,
    required this.onToggleEngine,
    required this.onToggleLock,
    required this.onLocateBike,
    required this.onEmergencyAlert,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                context,
                icon: Icons.lock,
                label: 'Lock',
                isActive: isLocked,
                onTap: onToggleLock,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionCard(
                context,
                icon: Icons.power_settings_new,
                label: 'Engine',
                isActive: isEngineOn,
                onTap: onToggleEngine,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionCard(
                context,
                icon: Icons.my_location,
                label: 'Locate',
                isActive: true,
                onTap: onLocateBike,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: _buildEmergencyButton(context, onEmergencyAlert),
        ),
      ],
    );
  }

  Widget _buildActionCard(
    BuildContext context, {
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: GlassmorphicCard(
        padding: const EdgeInsets.all(16),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: isActive
                    ? LinearGradient(colors: AppColors.neonGradient)
                    : LinearGradient(
                        colors: [
                          AppColors.darkBorder,
                          AppColors.darkBorder.withOpacity(0.7),
                        ],
                      ),
              ),
              child: Icon(
                icon,
                color: isActive ? Colors.white : AppColors.darkTextSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyButton(
    BuildContext context,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [
              AppColors.error.withOpacity(0.8),
              AppColors.error.withOpacity(0.6),
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.error.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.emergency, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              'Emergency Alert (SOS)',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Battery Health Card
class BatteryHealthCard extends StatelessWidget {
  final double batteryPercentage;

  const BatteryHealthCard({Key? key, required this.batteryPercentage})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final healthStatus = _getHealthStatus(batteryPercentage);
    final healthColor = _getHealthColor(batteryPercentage);

    return GlassmorphicCard(
      padding: const EdgeInsets.all(16),
      showGradient: true,
      child: Row(
        children: [
          // Battery Icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: healthColor.withOpacity(0.2),
            ),
            child: Icon(Icons.battery_charging_full, color: healthColor),
          ),
          const SizedBox(width: 16),

          // Battery Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Battery Health',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(fontWeight: FontWeight.w500),
                ),
                const SizedBox(height: 8),
                Text(
                  '${batteryPercentage.toStringAsFixed(1)}%',
                  style: Theme.of(context)
                      .textTheme
                      .displaySmall
                      ?.copyWith(color: healthColor),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: batteryPercentage / 100,
                    minHeight: 4,
                    backgroundColor: AppColors.darkBorder,
                    valueColor: AlwaysStoppedAnimation<Color>(healthColor),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),

          // Health Status
          Column(
            children: [
              Icon(Icons.check_circle, color: healthColor, size: 24),
              const SizedBox(height: 4),
              Text(
                healthStatus,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: healthColor),
              ),
            ],
          ),
        ],
      ),
    );
  }

  String _getHealthStatus(double percentage) {
    if (percentage >= 80) return 'Excellent';
    if (percentage >= 60) return 'Good';
    if (percentage >= 40) return 'Fair';
    if (percentage >= 20) return 'Low';
    return 'Critical';
  }

  Color _getHealthColor(double percentage) {
    if (percentage >= 80) return AppColors.neonGreen;
    if (percentage >= 60) return AppColors.neonBlue;
    if (percentage >= 40) return const Color(0xFFFFB84D);
    if (percentage >= 20) return const Color(0xFFFF6B6B);
    return AppColors.error;
  }
}

/// Recent Stats Widget
class RecentStatsWidget extends StatelessWidget {
  final BikeData bikeData;

  const RecentStatsWidget({Key? key, required this.bikeData}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recent Activity',
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 16),
        GlassmorphicCard(
          padding: const EdgeInsets.all(0),
          child: Column(
            children: [
              _buildStatRow(
                context,
                icon: Icons.timer,
                label: 'Last Updated',
                value: 'Just now',
              ),
              Divider(color: AppColors.darkBorder.withOpacity(0.3), height: 0),
              _buildStatRow(
                context,
                icon: Icons.location_on,
                label: 'Location',
                value: 'New Delhi, India',
              ),
              Divider(color: AppColors.darkBorder.withOpacity(0.3),height: 0),
              _buildStatRow(
                context,
                icon: Icons.shield,
                label: 'Security',
                value: bikeData.isLocked ? 'Locked' : 'Unlocked',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatRow(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.neonBlue, size: 20),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ],
          ),
          Icon(
            Icons.chevron_right,
            color: AppColors.neonBlue,
            size: 20,
          ),
        ],
      ),
    );
  }
}
