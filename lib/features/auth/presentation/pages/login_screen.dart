import 'package:flutter/material.dart';
import 'package:smartride_360/core/constants/app_constants.dart';
import 'package:smartride_360/core/theme/app_colors.dart';
import 'package:smartride_360/data/services/mock_api_service.dart';
import 'package:smartride_360/features/home/presentation/pages/home_screen.dart';
import 'package:smartride_360/shared/widgets/custom_widgets.dart';

/// Login Screen with OTP authentication
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;

  bool _showOtpField = false;
  bool _isLoading = false;
  int _otpResendTimer = 0;
  late MockApiService _apiService;

  @override
  void initState() {
    super.initState();
    _apiService = MockApiService();
    _setupAnimation();
  }

  void _setupAnimation() {
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
        .animate(CurvedAnimation(
          parent: _animationController,
          curve: Curves.easeOut,
        ));
  }

  void _requestOTP() async {
    if (_phoneController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter phone number')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final success =
          await _apiService.requestOTP(_phoneController.text);
      
      if (success && mounted) {
        setState(() {
          _showOtpField = true;
          _isLoading = false;
        });
        _animationController.forward();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('OTP sent! (Demo: use 123456)'),
            duration: Duration(seconds: 3),
          ),
        );

        _startResendTimer();
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  void _verifyOTP() async {
    if (_otpController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter OTP')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final result = await _apiService.authenticateOTP(
        _phoneController.text,
        _otpController.text,
      );

      if (result['success'] && mounted) {
        // Navigate to home screen
        Navigator.of(context).pushReplacementNamed('/home');
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Invalid OTP. Try 123456')),
        );
        setState(() => _isLoading = false);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  void _startResendTimer() {
    setState(() => _otpResendTimer = 60);
    Future.delayed(const Duration(seconds: 1), () {
      if (_otpResendTimer > 0 && mounted) {
        setState(() => _otpResendTimer--);
        _startResendTimer();
      }
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.darkBg,
              AppColors.darkBg.withOpacity(0.95),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),

                  // Heading
                  Text(
                    'Welcome to\nSmartRide 360',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                        ),
                  ),
                  const SizedBox(height: 12),

                  Text(
                    'Enter your phone number to get started',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 48),

                  // Phone Input
                  GlassmorphicCard(
                    padding: EdgeInsets.zero,
                    showGradient: true,
                    child: TextField(
                      controller: _phoneController,
                      enabled: !_showOtpField,
                      keyboardType: TextInputType.phone,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: '+91 98765 43210',
                        prefixIcon: const Padding(
                          padding: EdgeInsets.all(12),
                          child: Icon(Icons.phone_android,
                              color: AppColors.neonBlue),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // OTP Field (animated)
                  if (_showOtpField)
                    SlideTransition(
                      position: _slideAnimation,
                      child: Column(
                        children: [
                          GlassmorphicCard(
                            padding: EdgeInsets.zero,
                            showGradient: true,
                            child: TextField(
                              controller: _otpController,
                              keyboardType: TextInputType.number,
                              maxLength: AppConstants.otpLength,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                letterSpacing: 8,
                              ),
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                hintText: '••••••',
                                hintStyle: const TextStyle(
                                  color: AppColors.darkTextSecondary,
                                  letterSpacing: 4,
                                ),
                                prefixIcon: const Padding(
                                  padding: EdgeInsets.all(12),
                                  child: Icon(Icons.vpn_key,
                                      color: AppColors.neonBlue),
                                ),
                                border: InputBorder.none,
                                counterText: '',
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Resend OTP Button
                          if (_otpResendTimer > 0)
                            Text(
                              'Resend OTP in ${_otpResendTimer}s',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: AppColors.neonGreen),
                            )
                          else
                            TextButton(
                              onPressed: _requestOTP,
                              child: Text(
                                'Resend OTP',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: AppColors.neonBlue,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                            ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),

                  // Primary Button
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _isLoading
                          ? null
                          : (_showOtpField ? _verifyOTP : _requestOTP),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.neonBlue,
                        foregroundColor: AppColors.darkBg,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(
                                      AppColors.darkBg,
                                    ),
                              ),
                            )
                          : Text(
                              _showOtpField ? 'Verify OTP' : 'Send OTP',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.darkBg,
                                  ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Back Button
                  if (_showOtpField)
                    Center(
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            _showOtpField = false;
                            _otpController.clear();
                            _animationController.reverse();
                          });
                        },
                        child: Text(
                          'Change Phone Number',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: AppColors.neonGreen,
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                    ),

                  const SizedBox(height: 40),

                  // Demo Info
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.neonBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppColors.neonBlue.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info,
                          color: AppColors.neonBlue,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Demo: Use any phone & OTP: 123456',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: AppColors.neonBlue),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
