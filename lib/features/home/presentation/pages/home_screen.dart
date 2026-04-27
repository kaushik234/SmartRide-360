import 'package:flutter/material.dart';
import 'package:smartride_360/core/theme/app_colors.dart';
import 'package:smartride_360/data/models/models.dart';
import 'package:smartride_360/data/services/mock_api_service.dart';
import 'package:smartride_360/features/home/presentation/widgets/home_widgets.dart';
import 'package:smartride_360/features/tracking/presentation/pages/tracking_screen.dart';
import 'package:smartride_360/features/analytics/presentation/pages/analytics_screen.dart';
import 'package:smartride_360/features/battery/presentation/pages/battery_screen.dart';
import 'package:smartride_360/features/parking/presentation/pages/parking_screen.dart';
import 'package:smartride_360/features/crash/presentation/pages/crash_screen.dart';
import 'package:smartride_360/features/settings/presentation/pages/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late MockApiService _apiService;

  BikeData? _bikeData; // ✅ FIXED (no crash)
  bool _isEngineOn = false;
  bool _isLocked = true;

  @override
  void initState() {
    super.initState();
    _apiService = MockApiService();
    _initializeBikeData();
  }

  void _initializeBikeData() async {
    final bikeData = await _apiService.getBikeData();

    if (!mounted) return;

    setState(() {
      _bikeData = bikeData;
      _isEngineOn = bikeData.isEngineOn;
      _isLocked = bikeData.isLocked;
    });
  }

  void _toggleEngine() async {
    if (_bikeData == null) return;

    final newState = !_isEngineOn;
    final success =
    await _apiService.toggleEngineLock(_bikeData!.id, !newState);

    if (success) {
      setState(() => _isEngineOn = newState);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Engine ${newState ? 'started' : 'stopped'}'),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  void _toggleLock() async {
    if (_bikeData == null) return;

    final newLockState = !_isLocked;
    final success =
    await _apiService.toggleEngineLock(_bikeData!.id, newLockState);

    if (success) {
      setState(() => _isLocked = newLockState);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Bike ${newLockState ? 'locked' : 'unlocked'}'),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      _buildHomeContent(),
      const TrackingScreen(),
      const AnalyticsScreen(),
      const BatteryScreen(),
      const ParkingScreen(),
      const CrashScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      resizeToAvoidBottomInset: false, // ✅ IMPORTANT
      body: screens[_selectedIndex],
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHomeContent() {
    /// 🔥 Prevent crash & rebuild jump
    if (_bikeData == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              physics:
              const NeverScrollableScrollPhysics(), // ✅ no movement
              children: [

                /// HEADER
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Welcome Back!',
                            style: Theme.of(context)
                                .textTheme
                                .headlineSmall
                                ?.copyWith(
                                fontWeight:
                                FontWeight.w700),
                          ),
                          Text(
                            'Your SmartRide is ready',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium,
                          ),
                        ],
                      ),
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors:
                            AppColors.neonGradient,
                          ),
                        ),
                        child: const Icon(Icons.person,
                            color: Colors.white),
                      ),
                    ],
                  ),
                ),

                /// BIKE STATUS
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16),
                  child:
                  BikeStatusCard(bikeData: _bikeData!),
                ),

                /// QUICK ACTIONS
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16),
                  child: QuickActionsWidget(
                    isEngineOn: _isEngineOn,
                    isLocked: _isLocked,
                    onToggleEngine: _toggleEngine,
                    onToggleLock: _toggleLock,
                    onLocateBike: () =>
                        setState(() => _selectedIndex = 1),
                    onEmergencyAlert: () =>
                        setState(() => _selectedIndex = 5),
                  ),
                ),

                const SizedBox(height: 24),

                /// BATTERY
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16),
                  child: BatteryHealthCard(
                    batteryPercentage:
                    _bikeData!.batteryPercentage,
                  ),
                ),

                const SizedBox(height: 24),

                /// STATS
                Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16),
                  child: RecentStatsWidget(
                      bikeData: _bikeData!),
                ),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).brightness ==
            Brightness.dark
            ? AppColors.darkCard
            : AppColors.lightCard,
        border: Border(
          top: BorderSide(
            color:
            AppColors.neonBlue.withOpacity(0.2),
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) =>
            setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.transparent,
        elevation: 0,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.location_on_outlined),
              activeIcon: Icon(Icons.location_on),
              label: 'Track'),
          BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_outlined),
              activeIcon: Icon(Icons.bar_chart),
              label: 'Analytics'),
          BottomNavigationBarItem(
              icon: Icon(Icons.battery_full_outlined),
              activeIcon: Icon(Icons.battery_full),
              label: 'Battery'),
          BottomNavigationBarItem(
              icon: Icon(Icons.local_parking_outlined),
              activeIcon: Icon(Icons.local_parking),
              label: 'Parking'),
          BottomNavigationBarItem(
              icon: Icon(Icons.warning_outlined),
              activeIcon: Icon(Icons.warning),
              label: 'Crash'),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: 'Settings'),
        ],
      ),
    );
  }
}