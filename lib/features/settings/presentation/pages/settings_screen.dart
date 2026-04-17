import 'package:flutter/material.dart';
import 'package:smartride_360/core/theme/app_colors.dart';
import 'package:smartride_360/data/services/mock_api_service.dart';
import 'package:smartride_360/shared/widgets/custom_widgets.dart';

/// Settings Screen
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late MockApiService _apiService;
  bool _pushNotifications = true;
  bool _smsAlerts = true;
  bool _crashAlerts = true;
  bool _bikeOffline = false;

  @override
  void initState() {
    super.initState();
    _apiService = MockApiService();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Section
            _buildSection(
              context,
              title: 'Profile',
              children: [
                GlassmorphicCard(
                  padding: const EdgeInsets.all(16),
                  showGradient: true,
                  onTap: () => _showProfileDialog(context),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: AppColors.neonGradient,
                          ),
                        ),
                        child: const Icon(Icons.person, color: Colors.white),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'John Rider',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              '+91 98765 43210',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.edit,
                        color: AppColors.neonBlue,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Notifications Section
            _buildSection(
              context,
              title: 'Notifications',
              children: [
                _buildToggleSetting(
                  context,
                  icon: Icons.notifications,
                  title: 'Push Notifications',
                  subtitle: 'Receive alerts on your phone',
                  value: _pushNotifications,
                  onChanged: (value) =>
                      setState(() => _pushNotifications = value),
                ),
                _buildToggleSetting(
                  context,
                  icon: Icons.sms,
                  title: 'SMS Alerts',
                  subtitle: 'Get alerts via SMS',
                  value: _smsAlerts,
                  onChanged: (value) => setState(() => _smsAlerts = value),
                ),
                _buildToggleSetting(
                  context,
                  icon: Icons.warning,
                  title: 'Crash Alerts',
                  subtitle: 'Emergency notifications',
                  value: _crashAlerts,
                  onChanged: (value) => setState(() => _crashAlerts = value),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Emergency Contacts Section
            _buildSection(
              context,
              title: 'Emergency Contacts',
              children: [
                FutureBuilder(
                  future: _apiService.getEmergencyContacts(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(
                            AppColors.neonBlue,
                          ),
                        ),
                      );
                    }

                    final contacts = snapshot.data ?? [];
                    return Column(
                      children: [
                        ...contacts.map((contact) {
                          return GlassmorphicCard(
                            padding: const EdgeInsets.all(12),
                            showGradient: true,
                            onTap: () => _callContact(contact['phone']!),
                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(
                                      Icons.person_4,
                                      color: AppColors.neonGreen,
                                    ),
                                    const SizedBox(width: 12),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          contact['name']!,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                        Text(
                                          contact['phone']!,
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelSmall,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                Icon(
                                  Icons.phone,
                                  color: AppColors.neonBlue,
                                  size: 20,
                                ),
                              ],
                            ),
                          );
                        }).toList(),
                        const SizedBox(height: 12),
                        GlassmorphicCard(
                          padding: const EdgeInsets.all(4),
                          showGradient: false,
                          onTap: () => ScaffoldMessenger.of(context)
                              .showSnackBar(
                                const SnackBar(
                                  content: Text('Add emergency contact'),
                                ),
                              ),
                          child: Center(
                            child: IconButton(
                              onPressed: () {},
                              icon: const Icon(Icons.add),
                              color: AppColors.neonGreen,
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Device Settings
            _buildSection(
              context,
              title: 'Device',
              children: [
                _buildToggleSetting(
                  context,
                  icon: Icons.cloud_off,
                  title: 'Offline Mode',
                  subtitle: 'Store data locally',
                  value: _bikeOffline,
                  onChanged: (value) => setState(() => _bikeOffline = value),
                ),
                GlassmorphicCard(
                  padding: const EdgeInsets.all(12),
                  showGradient: true,
                  onTap: () => _showPairingDialog(context),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.bluetooth,
                            color: AppColors.neonBlue,
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Pair Device (ESP32)',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              Text(
                                'Connected',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelSmall
                                    ?.copyWith(color: AppColors.neonGreen),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Icon(
                        Icons.check_circle,
                        color: AppColors.neonGreen,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // About Section
            _buildSection(
              context,
              title: 'About',
              children: [
                _buildInfoRow(
                  context,
                  label: 'App Version',
                  value: '1.0.0',
                ),
                _buildInfoRow(
                  context,
                  label: 'Build',
                  value: '001',
                ),
                GlassmorphicCard(
                  padding: const EdgeInsets.all(12),
                  showGradient: true,
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Check for updates')),
                  ),
                  child: Center(
                    child: Text(
                      'Check for Updates',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.neonBlue,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Logout Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton.icon(
                onPressed: () => _showLogoutDialog(context),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.error),
                  foregroundColor: AppColors.error,
                ),
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context)
              .textTheme
              .headlineSmall
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildToggleSetting(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return GlassmorphicCard(
      padding: const EdgeInsets.all(12),
      showGradient: true,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColors.neonBlue),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ],
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.neonGreen,
            inactiveThumbColor: AppColors.darkBorder,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(BuildContext context,
      {required String label, required String value}) {
    return GlassmorphicCard(
      padding: const EdgeInsets.all(12),
      showGradient: true,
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
                ?.copyWith(fontWeight: FontWeight.w600, color: AppColors.neonBlue),
          ),
        ],
      ),
    );
  }

  void _showProfileDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        title: const Text('Profile'),
        content: Text(
          'John Rider\n+91 98765 43210\njohn@smartride.com',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showPairingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        title: const Text('Device Pairing'),
        content: Text(
          'SmartRide Pro 2024\nESP32 Microcontroller\nStatus: Connected\nSignal Strength: Excellent',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  void _callContact(String phone) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Calling $phone')),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.darkCard,
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            child: Text(
              'Logout',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
