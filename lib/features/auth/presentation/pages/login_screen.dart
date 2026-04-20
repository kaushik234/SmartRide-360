import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:smartride_360/core/constants/app_constants.dart';
import 'package:smartride_360/core/theme/app_colors.dart';
import 'package:smartride_360/data/services/mock_api_service.dart';
import 'package:smartride_360/shared/widgets/custom_widgets.dart';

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

    _slideAnimation = Tween<Offset>(
      begin: const Offset(1, 0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOut,
      ),
    );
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
      final success = await _apiService.requestOTP(_phoneController.text);

      if (success && mounted) {
        setState(() {
          _showOtpField = true;
          _isLoading = false;
        });

        _animationController.forward();

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('OTP sent! (Demo: use 123456)'),
          ),
        );

        _startResendTimer();
      }
    } catch (e) {
      setState(() => _isLoading = false);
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
        Navigator.of(context).pushReplacementNamed('/home');
      } else {
        setState(() => _isLoading = false);
      }
    } catch (e) {
      setState(() => _isLoading = false);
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
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      resizeToAvoidBottomInset: false, // 🔥 KEY FIX
      body: SafeArea(
        child: Container(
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
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            padding: EdgeInsets.only(bottom: bottomInset), // 🔥 KEY FIX
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),

                  Text(
                    'Welcome to\nSmartRide 360',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Enter your phone number to get started',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  const SizedBox(height: 48),

                  /// PHONE FIELD
                  GlassmorphicCard(
                    padding: EdgeInsets.zero,
                    showGradient: true,
                    child: TextField(
                      controller: _phoneController,
                      enabled: !_showOtpField,
                      keyboardType: TextInputType.phone,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: '+91 98765 43210',
                        prefixIcon: Icon(Icons.phone_android,
                            color: AppColors.neonBlue),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.all(16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  /// OTP FIELD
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
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                letterSpacing: 8,
                              ),
                              decoration: const InputDecoration(
                                hintText: '••••••',
                                border: InputBorder.none,
                                counterText: '',
                                contentPadding: EdgeInsets.all(16),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          _otpResendTimer > 0
                              ? Text(
                            'Resend OTP in $_otpResendTimer s',
                            style: const TextStyle(
                                color: AppColors.neonGreen),
                          )
                              : TextButton(
                            onPressed: _requestOTP,
                            child: const Text('Resend OTP'),
                          ),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),

                  /// BUTTON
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
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator()
                          : Text(_showOtpField
                          ? 'Verify OTP'
                          : 'Send OTP'),
                    ),
                  ),

                  const SizedBox(height: 24),

                  if (_showOtpField)
                    Center(
                      child: TextButton(
                        onPressed: () {
                          setState(() {
                            _showOtpField = false;
                            _animationController.reverse();
                          });
                        },
                        child: const Text('Change Phone Number'),
                      ),
                    ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}