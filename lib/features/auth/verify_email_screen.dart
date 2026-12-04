import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/otp_input_field.dart';
import '../../core/navigation/app_router.dart';

class VerifyEmailScreen extends StatefulWidget {
  final String email;

  const VerifyEmailScreen({super.key, required this.email});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  late OtpInputField _otpField;
  final _otpKey = GlobalKey<OtpInputFieldState>();

  Timer? _timer;
  int _remainingSeconds = 45;
  bool _isResendEnabled = false;
  bool _isVerifying = false;
  String? _errorMessage;
  String? _lastSentOtp;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _sendVerificationEmail();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _sendVerificationEmail() {
    // Generate a mock OTP for demo
    _lastSentOtp = '123456';
    setState(() {
      _errorMessage = null;
    });
  }

  void _startTimer() {
    setState(() {
      _remainingSeconds = 45;
      _isResendEnabled = false;
    });

    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        setState(() {
          _isResendEnabled = true;
        });
        timer.cancel();
      }
    });
  }

  void _handleResendEmail() {
    if (!_isResendEnabled) return;

    // Reset OTP fields
    _otpKey.currentState?.clear();

    // Send new verification code
    _sendVerificationEmail();

    // Reset timer
    _startTimer();

    setState(() {
      _errorMessage = null;
      _isVerifying = false;
    });
  }

  void _handleOtpCompleted(String otp) {
    setState(() {
      _isVerifying = true;
      _errorMessage = null;
    });

    // Verify OTP
    Future.delayed(Duration(milliseconds: 500), () {
      if (otp == _lastSentOtp) {
        // Success - navigate to next screen
        if (mounted) {
          _navigateToNextScreen();
        }
      } else {
        // Failure - show error and reset
        setState(() {
          _errorMessage = 'Invalid verification code. Please try again.';
          _isVerifying = false;
        });
        _otpKey.currentState?.clear();
      }
    });
  }

  void _navigateToNextScreen() {
    // Navigate to Home Dashboard
    AppRouter.navigateToHome(context);
  }

  String get _formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallDevice = screenHeight < 700;

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.loginBackground,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.07),
          child: Column(
            children: [
              // Top spacer for centering
              Spacer(flex: 2),

              // Main content
              _buildContent(isSmallDevice),

              // Bottom spacer
              Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(bool isSmallDevice) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Title
        _buildHeader(isSmallDevice),

        SizedBox(height: 12.0),

        // Email display
        _buildEmailDisplay(isSmallDevice),

        SizedBox(height: 24.0),

        // Illustration (envelope with checkmark)
        _buildIllustration(),

        SizedBox(height: 24.0),

        // OTP instruction
        _buildOtpInstruction(isSmallDevice),

        SizedBox(height: 16.0),

        // OTP Input
        _buildOtpInput(),

        SizedBox(height: 12.0),

        // Error message
        if (_errorMessage != null)
          Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text(
              _errorMessage!,
              style: AppTypography.style(
                color: AppColors.error,
                fontSize: 13.0,
              ),
              textAlign: TextAlign.center,
            ),
          ),

        SizedBox(height: 20.0),

        // Resend section
        _buildResendSection(),
      ],
    );
  }

  Widget _buildHeader(bool isSmallDevice) {
    return Text(
      'Verify Your Email',
      style: AppTypography.headingLogin(fontSize: isSmallDevice ? 28.0 : 32.0),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildEmailDisplay(bool isSmallDevice) {
    return Column(
      children: [
        Text(
          "We've sent a verification link to",
          style: AppTypography.subtitleLogin(
            fontSize: isSmallDevice ? 14.0 : 16.0,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 4.0),
        Text(
          widget.email,
          style: AppTypography.subtitleLogin(
            fontSize: isSmallDevice ? 14.0 : 16.0,
            fontWeight: FontWeight.w600,
            color: AppColors.primaryGreen,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildIllustration() {
    return SizedBox(
      width: 120.0,
      height: 120.0,
      child: Image.asset(
        'assets/images/verify_email_icon_extracted.png',
        width: 120.0,
        height: 120.0,
        fit: BoxFit.contain,
      ),
    );
  }

  Widget _buildOtpInstruction(bool isSmallDevice) {
    return Text(
      'Please check your inbox and enter the\n6-digit verification code.',
      style: AppTypography.bodyMedium(
        fontSize: isSmallDevice ? 13.0 : 14.0,
        color: AppColors.mediumGray,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildOtpInput() {
    return OtpInputField(
      key: _otpKey,
      length: 6,
      onCompleted: _handleOtpCompleted,
      boxSize: 44.0,
      spacing: 10.0,
      borderRadius: 6.0,
    );
  }

  Widget _buildResendSection() {
    return Column(
      children: [
        // Timer text
        Text(
          _isResendEnabled ? '' : 'Resend Email in $_formattedTime',
          style: AppTypography.bodyMedium(
            fontSize: 13.0,
            color: AppColors.mediumGray,
          ),
        ),
        SizedBox(height: 8.0),
        // Resend button
        GestureDetector(
          onTap: _isResendEnabled ? _handleResendEmail : null,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            decoration: BoxDecoration(
              border: Border.all(
                color: _isResendEnabled
                    ? AppColors.primaryGreen
                    : AppColors.loginInputBorder,
                width: 1.0,
              ),
              borderRadius: BorderRadius.circular(6.0),
            ),
            child: Text(
              'Resend Email',
              style: AppTypography.style(
                color: _isResendEnabled
                    ? AppColors.primaryGreen
                    : AppColors.mediumGray,
                fontSize: 14.0,
              ),
            ),
          ),
        ),
        SizedBox(height: 4.0),
        if (!_isResendEnabled)
          Text(
            'Wait $_formattedTime before resending',
            style: AppTypography.bodyMedium(
              fontSize: 11.0,
              color: AppColors.mediumGray,
            ),
          ),
      ],
    );
  }
}

class _EnvelopeFlapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.lightGray
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
