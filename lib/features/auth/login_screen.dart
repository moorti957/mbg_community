// lib/features/auth/login_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'services/auth_api_service.dart';
import '../../core/network/auth_storage.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/custom_input_field.dart';
import '../../core/navigation/app_router.dart';

/// Logo position (from the physical top of the screen). The form is placed
/// just below this, so it never collides with the logo.
double _logoTop = 50.0;
double _logoHeight = 100.0;

/// Login Screen for MBG Community
/// Allows users to sign in with email/password or social login
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;
  String? _emailError;
  String? _passwordError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    // Clear previous errors
    setState(() {
      _emailError = null;
      _passwordError = null;
    });

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    // Validate email
    if (email.isEmpty) {
      setState(() {
        _emailError = 'Please enter your email';
      });
      return;
    }

    if (!_isValidEmail(email)) {
      setState(() {
        _emailError = 'Please enter a valid email';
      });
      return;
    }

    // Validate password
    if (password.isEmpty) {
      setState(() {
        _passwordError = 'Please enter your password';
      });
      return;
    }

    if (password.length < 6) {
      setState(() {
        _passwordError = 'Password must be at least 6 characters';
      });
      return;
    }

    // Set loading state
    setState(() {
      _isLoading = true;
    });

    try {
      // Call API
      final authService = AuthApiService();
      final response = await authService.login(
        email: email,
        password: password,
      );
      authService.dispose();

      if (!mounted) return;

      if (response.success && response.data != null) {
        // Save session
        final loginData = response.data!;
        await AuthStorage.saveSession(
          token: loginData.token,
          tokenType: loginData.tokenType,
          userId: loginData.user.id,
          userName: loginData.user.name,
          userEmail: loginData.user.email,
          userRole: loginData.user.role,
        );

        if (!mounted) return;

        setState(() {
          _isLoading = false;
        });

        // Navigate to home
        AppRouter.navigateToHomeAndClearStack(context);
      } else {
        // API returned error
        if (!mounted) return;
        setState(() {
          _isLoading = false;
        });

        // Show error message from API
        _showErrorSnackBar(response.message);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
      });
      _showErrorSnackBar('An unexpected error occurred. Please try again.');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.error,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  bool _isValidEmail(String email) {
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );
    return emailRegex.hasMatch(email);
  }

  void _performLogin(String email, String password) {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });

      // Show success dialog or navigate to home
      _showLoginSuccessDialog();

      // In real implementation, this would navigate to home
      // AppRouter.navigateToHome();
    });
  }

  void _showLoginSuccessDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Welcome Back!'),
        content: Text('You have successfully logged in.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Navigate to home when available
            },
            child: Text('Continue'),
          ),
        ],
      ),
    );
  }

  void _handleForgotPassword() {
    // Navigate to forgot password screen when available
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Forgot password functionality coming soon'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  void _handleSocialLogin(String provider) {
    // Placeholder for social login
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Continue with $provider coming soon'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  void _handleSignUp() {
    AppRouter.navigateToRegistration(context);
  }

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.sizeOf(context);
    final screenWidth = screenSize.width;
    final screenHeight = screenSize.height;
    final isSmallDevice = screenHeight < 700;

    // Status-bar inset. viewPadding does not change when the keyboard opens,
    // so the spacing below stays identical with or without the keyboard.
    final topInset = MediaQuery.viewPaddingOf(context).top;
    final verticalPadding = isSmallDevice ? 12.0 : 20.0;

    // Space reserved for the logo: the header starts just below the logo,
    // measured from the logo's actual position, plus a small gap.
    final logoBottomInContent =
        (_logoTop + _logoHeight) - topInset - verticalPadding;
    final logoReservedSpace =
        (logoBottomInContent > 0 ? logoBottomInContent : 0.0) +
        (isSmallDevice ? 12.0 : 60);

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.loginBackground,
      // The keyboard overlays the bottom of the screen instead of resizing
      // the body, so nothing above it shifts or gets re-centered.
      resizeToAvoidBottomInset: false,

      body: Stack(
        children: [
          // Soft mint decoration in the top-right corner.
          Positioned(
            top: -110,
            right: -100,
            child: Container(
              width: 230,
              height: 230,
              decoration: BoxDecoration(
                color: AppColors.onboardingMint,
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Logo fixed at the top-left.
          Positioned(
            top: _logoTop,
            left: 20,
            child: Image.asset(
              'assets/images/tlogo.png',
              height: _logoHeight,
              width: 150,
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
              errorBuilder: (context, error, stackTrace) {
                return SizedBox.shrink();
              },
            ),
          ),

          // Login content — top-aligned, fixed spacing.
          // The scroll view is only a safety net for very short screens;
          // since the body no longer resizes, it does not scroll or jump
          // when the keyboard opens.
          SafeArea(
            child: SingleChildScrollView(
              physics: ClampingScrollPhysics(),
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.07,
                vertical: verticalPadding,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Space reserved for the logo above.
                  SizedBox(height: logoReservedSpace),

                  _buildHeaderSection(isSmallDevice),

                  SizedBox(height: isSmallDevice ? 22.0 : 28.0),

                  _buildFormSection(isSmallDevice),

                  SizedBox(height: isSmallDevice ? 16.0 : 20.0),

                  _buildLoginButton(),

                  SizedBox(height: isSmallDevice ? 20.0 : 24.0),

                  _buildDivider(),

                  SizedBox(height: isSmallDevice ? 20.0 : 24.0),

                  _buildBottomSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(bool isSmallDevice) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome Back',
          textAlign: TextAlign.left,
          style: AppTypography.headingLogin(
            fontSize: isSmallDevice ? 20.0 : 34.0,
          ),
        ),

        SizedBox(height: 8.0),

        Text(
          'Sign in to continue your journey\n'
          'towards better mental health together.',
          textAlign: TextAlign.left,
          style:
              AppTypography.subtitleLogin(
                fontSize: isSmallDevice ? 15.0 : 16.0,
              ).copyWith(
                fontWeight: FontWeight.w400,
                height: 1.5,
                letterSpacing: 0.2,
              ),
        ),
      ],
    );
  }

  Widget _buildFormSection(bool isSmallDevice) {
    return Column(
      children: [
        // Email Field
        CustomInputField(
          label: 'Email Address',
          hintText: 'Enter your email',
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          errorText: _emailError,
          prefixIcon: Icon(
            Icons.mail_outline_rounded,
            size: 19,
            color: AppColors.primary,
          ),
        ),

        SizedBox(height: 16),

        // Password Field
        CustomInputField(
          label: 'Password',
          hintText: 'Enter your password',
          controller: _passwordController,
          obscureText: true,
          isPassword: true,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _handleLogin(),
          errorText: _passwordError,
          prefixIcon: Icon(
            Icons.lock_outline_rounded,
            size: 19,
            color: AppColors.primary,
          ),
        ),

        SizedBox(height: 8),

        // Forgot Password
        _buildForgotPassword(),
      ],
    );
  }

  Widget _buildForgotPassword() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        GestureDetector(
          onTap: _handleForgotPassword,
          child: Text('Forgot Password?', style: AppTypography.style(size: 14)),
        ),
      ],
    );
  }

  Widget _buildLoginButton() {
    return PrimaryButton(
      text: 'Sign In',
      onPressed: _handleLogin,
      height: 48.0,
      backgroundColor: AppColors.primaryGreen,
      textColor: AppColors.surface,
      borderRadius: 30,
      isLoading: _isLoading,
      icon: Icons.arrow_forward_rounded,
      iconSize: 20,
      iconAtEnd: true,
    );
  }

  Widget _buildDivider() {
    return Row(
      children: [
        Expanded(
          child: Container(height: 1.0, color: AppColors.loginInputBorder),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text('or', style: AppTypography.style(size: 14)),
        ),
        Expanded(
          child: Container(height: 1.0, color: AppColors.loginInputBorder),
        ),
      ],
    );
  }

  Widget _buildBottomSection() {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("Don't have an account? ", style: AppTypography.style(size: 14)),
          GestureDetector(
            onTap: _handleSignUp,
            child: Text('Sign Up', style: AppTypography.style(size: 14)),
          ),
        ],
      ),
    );
  }
}
