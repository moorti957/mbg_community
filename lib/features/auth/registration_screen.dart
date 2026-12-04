// lib/features/auth/registration_screen.dart

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import '../../core/theme/color_themes.dart';
import '../../core/theme/typography.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/navigation/app_router.dart';
import 'services/auth_api_service.dart';

/// Accent used for buttons, checkboxes, links and focused borders.
Color _accent = AppColors.primaryGreen;

/// Muted tone for the small leading icons inside the inputs.
Color _iconColor = AppColors.primary;

/// Text colour of the password requirement rows (stays the same whether
/// the rule is met or not — only the icon changes).
Color _requirementTextColor = AppColors.darkGray;

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  final FocusNode _phoneFocusNode = FocusNode();

  late final TapGestureRecognizer _termsRecognizer;
  late final TapGestureRecognizer _privacyRecognizer;

  bool _isLoading = false;
  bool _acceptTerms = false;
  bool _receiveUpdates = false;

  String _selectedCountryCode = '+1';
  String _selectedCountryIso = 'US';

  bool _hasMinPasswordLength = false;
  bool _hasPasswordNumber = false;
  bool _hasPasswordSpecial = false;

  String? _fullNameError;
  String? _emailError;
  String? _passwordError;
  String? _confirmPasswordError;
  String? _termsError;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_validatePassword);
    _phoneFocusNode.addListener(_onPhoneFocusChange);
    _termsRecognizer = TapGestureRecognizer()..onTap = _handleTermsTap;
    _privacyRecognizer = TapGestureRecognizer()..onTap = _handlePrivacyTap;
  }

  void _onPhoneFocusChange() {
    if (mounted) setState(() {});
  }

  void _validatePassword() {
    final text = _passwordController.text;
    final hasLength = text.length >= 8;
    final hasNumber = RegExp(r'\d').hasMatch(text);
    final hasSpecial = RegExp(r'[^A-Za-z0-9]').hasMatch(text);

    // Rebuild only when a rule flips (or an error needs clearing), so the
    // icons update instantly while typing.
    if (_hasMinPasswordLength != hasLength ||
        _hasPasswordNumber != hasNumber ||
        _hasPasswordSpecial != hasSpecial ||
        _passwordError != null) {
      setState(() {
        _hasMinPasswordLength = hasLength;
        _hasPasswordNumber = hasNumber;
        _hasPasswordSpecial = hasSpecial;
        _passwordError = null;
      });
    }
  }

  @override
  void dispose() {
    _passwordController.removeListener(_validatePassword);
    _phoneFocusNode.removeListener(_onPhoneFocusChange);
    _phoneFocusNode.dispose();
    _termsRecognizer.dispose();
    _privacyRecognizer.dispose();
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.formErrorRed,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _handleRegistration() async {
    setState(() {
      _fullNameError = null;
      _emailError = null;
      _passwordError = null;
      _confirmPasswordError = null;
      _termsError = null;
    });

    final fullName = _fullNameController.text.trim();
    final email = _emailController.text.trim();
    final phoneNumber = _phoneController.text.trim();
    final phone = '$_selectedCountryCode$phoneNumber';
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    // ---------- LOCAL VALIDATION ----------
    if (fullName.isEmpty) {
      setState(() => _fullNameError = 'Please enter your full name');
      return;
    }
    if (email.isEmpty) {
      setState(() => _emailError = 'Please enter your email');
      return;
    }
    if (!_isValidEmail(email)) {
      setState(() => _emailError = 'Please enter a valid email');
      return;
    }
    if (phoneNumber.isEmpty) {
      _showErrorSnackBar('Please enter your phone number');
      return;
    }
    if (password.isEmpty) {
      setState(() => _passwordError = 'Please create a password');
      return;
    }
    if (!_hasMinPasswordLength || !_hasPasswordNumber || !_hasPasswordSpecial) {
      setState(
        () => _passwordError = 'Password must meet all the requirements below',
      );
      return;
    }
    if (confirmPassword.isEmpty) {
      setState(() => _confirmPasswordError = 'Please confirm your password');
      return;
    }
    if (confirmPassword != password) {
      setState(() => _confirmPasswordError = 'Passwords do not match');
      return;
    }
    if (!_acceptTerms) {
      setState(() => _termsError = 'You must agree to the Terms of Service');
      return;
    }

    setState(() => _isLoading = true);

    final authService = AuthApiService();

    try {
      final response = await authService.register(
        name: fullName,
        email: email,
        phone: phone,
        password: password,
        passwordConfirmation: confirmPassword,
      );

      if (!mounted) return;
      setState(() => _isLoading = false);

      if (response.success) {
        _showRegistrationSuccessDialog(email);
      } else {
        if (response.errors != null && response.errors!.isNotEmpty) {
          setState(() {
            if (response.errors!.containsKey('name')) {
              _fullNameError = response.errors!['name']!.first;
            }
            if (response.errors!.containsKey('email')) {
              _emailError = response.errors!['email']!.first;
            }
            if (response.errors!.containsKey('password')) {
              _passwordError = response.errors!['password']!.first;
            }
            if (response.errors!.containsKey('password_confirmation')) {
              _confirmPasswordError =
                  response.errors!['password_confirmation']!.first;
            }
            if (response.errors!.containsKey('phone')) {
              _showErrorSnackBar(response.errors!['phone']!.first);
            }
          });
        } else {
          _showErrorSnackBar(
            response.message.isNotEmpty
                ? response.message
                : 'Registration failed. Please try again.',
          );
        }
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showErrorSnackBar('Something went wrong. Please try again.');
    } finally {
      authService.dispose();
    }
  }

  bool _isValidEmail(String email) {
    return RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(email);
  }

  void _showRegistrationSuccessDialog(String email) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        elevation: 8.0,
        backgroundColor: AppColors.surface,
        child: Container(
          width: MediaQuery.of(context).size.width * 0.85,
          constraints: BoxConstraints(maxWidth: 400.0),
          padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildSuccessIcon(),
              SizedBox(height: 16.0),
              Text(
                'Account Created!',
                style: AppTypography.headingLogin(
                  fontSize: 24.0,
                  color: AppColors.primaryGreen,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.0),
              Text(
                'Welcome to MBG Community',
                style: AppTypography.subtitleLogin(
                  fontSize: 16.0,
                  color: AppColors.darkGray,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8.0),
              Text(
                'Your account has been created successfully. Please verify your email to continue.',
                style: AppTypography.bodyMedium(
                  fontSize: 14.0,
                  color: AppColors.mediumGray,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.0),
              _buildVerificationInfo(),
              SizedBox(height: 24.0),
              _buildVerifyButton(email),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessIcon() {
    return Container(
      width: 56.0,
      height: 56.0,
      decoration: BoxDecoration(
        color: AppColors.primaryGreenTint12,
        shape: BoxShape.circle,
      ),
      child: Icon(Icons.check, color: AppColors.primaryGreen, size: 28.0),
    );
  }

  Widget _buildVerificationInfo() {
    return Container(
      padding: EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: AppColors.primaryGreenTint06,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: AppColors.primaryGreenTint12, width: 1.0),
      ),
      child: Row(
        children: [
          Icon(Icons.email_outlined, color: AppColors.primaryGreen, size: 20.0),
          SizedBox(width: 12.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Verification email sent',
                  style: AppTypography.bodyMedium(
                    fontSize: 13.0,
                    color: AppColors.primaryGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  'Please check your inbox and verify your email address.',
                  style: AppTypography.bodyMedium(
                    fontSize: 12.0,
                    color: AppColors.mediumGray,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVerifyButton(String email) {
    return PrimaryButton(
      text: 'Verify Email',
      onPressed: () {
        Navigator.pop(context);
        AppRouter.navigateToVerifyEmail(context, email);
      },
      height: 48.0,
      backgroundColor: AppColors.primaryGreen,
      textColor: AppColors.surface,
      borderRadius: 8.0,
    );
  }

  void _handleLoginLink() {
    AppRouter.navigateToLogin(context);
  }

  void _handleTermsTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Terms of Service coming soon'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  void _handlePrivacyTap() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Privacy Policy coming soon'),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    final isSmallDevice = screenHeight < 700;
    final canGoBack = Navigator.of(context).canPop();

    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.loginBackground,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Stack(
          children: [
            // Decorative mint circle — top-right, partially off-screen
            // (Matches LoginScreen's decoration exactly)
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
            // Scrollable content
            SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                screenWidth * 0.055,
                4,
                screenWidth * 0.055,
                16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back arrow — only when there is a route to go back to.
                  if (canGoBack)
                    Padding(
                      padding: EdgeInsets.only(bottom: 2),
                      child: IconButton(
                        onPressed: () => Navigator.of(context).maybePop(),
                        icon: Icon(
                          Icons.arrow_back_rounded,
                          size: 22,
                          color: AppColors.darkGray,
                        ),
                        padding: EdgeInsets.zero,
                        constraints: BoxConstraints.tightFor(
                          width: 32,
                          height: 32,
                        ),
                        visualDensity: VisualDensity.compact,
                        splashRadius: 20,
                      ),
                    ),
                  // Logo
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Image.asset(
                      'assets/images/tlogo.png',
                      height: isSmallDevice ? 68 : 76,
                      width: 155,
                      fit: BoxFit.contain,
                      alignment: Alignment.centerLeft,
                      errorBuilder: (context, error, stackTrace) =>
                          SizedBox(height: 58),
                    ),
                  ),
                  SizedBox(height: 21),
                  _buildHeader(isSmallDevice),
                  SizedBox(height: 16),
                  _buildFormFields(isSmallDevice),
                  SizedBox(height: 14),
                  _buildTermsSection(),
                  SizedBox(height: 18),
                  _buildCreateAccountButton(),
                  SizedBox(height: 16),
                  _buildLoginLink(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(bool isSmallDevice) {
    return SizedBox(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Create Your Account',
            textAlign: TextAlign.left,
            style: AppTypography.headingLogin(
              fontSize: isSmallDevice ? 26 : 29,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Join our community and start your wellness journey.',
            textAlign: TextAlign.left,
            style: AppTypography.subtitleLogin(fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildFormFields(bool isSmallDevice) {
    return Column(
      children: [
        _RegisterInputField(
          label: 'Full Name',
          hintText: 'Enter your full name',
          controller: _fullNameController,
          icon: Icons.person_outline_rounded,
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          errorText: _fullNameError,
        ),
        SizedBox(height: 12),
        _RegisterInputField(
          label: 'Email Address',
          hintText: 'Enter your email address',
          controller: _emailController,
          icon: Icons.mail_outline_rounded,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          errorText: _emailError,
        ),
        SizedBox(height: 12),
        _buildPhoneNumberField(),
        SizedBox(height: 12),
        _RegisterInputField(
          label: 'Password',
          hintText: 'Create a password',
          controller: _passwordController,
          icon: Icons.lock_outline_rounded,
          isPassword: true,
          textInputAction: TextInputAction.next,
          errorText: _passwordError,
        ),
        // Password requirements — always visible, directly below Password.
        SizedBox(height: 8),
        _buildPasswordRequirements(),
        SizedBox(height: 12),
        _RegisterInputField(
          label: 'Confirm Password',
          hintText: 'Re-enter your password',
          controller: _confirmPasswordController,
          icon: Icons.lock_outline_rounded,
          isPassword: true,
          textInputAction: TextInputAction.done,
          onFieldSubmitted: (_) => _handleRegistration(),
          errorText: _confirmPasswordError,
        ),
      ],
    );
  }

  // =====================================================
  // VERTICAL PASSWORD REQUIREMENTS (always visible)
  // =====================================================
  Widget _buildPasswordRequirements() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(12, 8, 12, 8),
      decoration: BoxDecoration(
        color: AppColors.onboardingMint,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.mintDecorBorder, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _PasswordRequirement(
            text: 'At least 8 characters',
            isValid: _hasMinPasswordLength,
          ),
          SizedBox(height: 5),
          _PasswordRequirement(
            text: 'Include a number',
            isValid: _hasPasswordNumber,
          ),
          SizedBox(height: 5),
          _PasswordRequirement(
            text: 'Include a special character',
            isValid: _hasPasswordSpecial,
          ),
        ],
      ),
    );
  }

  // =====================================================
  // PHONE FIELD — phone icon + calling code + dropdown, no flag
  // =====================================================
  // IntlPhoneField puts its own country button in `prefixIcon`, so the
  // phone icon and the border live in an outer container instead.
  Widget _buildPhoneNumberField() {
    final isFocused = _phoneFocusNode.hasFocus;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Phone Number', style: AppTypography.style(size: 14)),
        SizedBox(height: 6),
        Container(
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isFocused ? _accent : AppColors.loginInputBorder,
              width: isFocused ? 1.3 : 1,
            ),
          ),
          child: Row(
            children: [
              SizedBox(width: 12),
              Icon(Icons.call, size: 19, color: _iconColor),
              SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: _phoneController,
                  focusNode: _phoneFocusNode,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                    UsPhoneNumberFormatter(),
                  ],
                  style: AppTypography.style(size: 14),
                  cursorColor: _accent,
                  decoration: InputDecoration(
                    hintText: '(XXX) XXX-XXXX',
                    hintStyle: AppTypography.style(size: 14),
                    isDense: true,
                    counterText: '',
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    focusedErrorBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }


  Widget _buildCheckbox(bool value, ValueChanged<bool?> onChanged) {
    return SizedBox(
      width: 20,
      height: 20,
      child: Checkbox(
        value: value,
        onChanged: onChanged,
        activeColor: _accent,
        checkColor: AppColors.surface,
        side: BorderSide(color: AppColors.loginInputBorder, width: 1.3),
        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
    );
  }

  Widget _buildTermsSection() {
    final linkStyle = AppTypography.style(
      fontSize: 12,
      color: _accent,
    ).copyWith(decoration: TextDecoration.underline, decorationColor: _accent);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCheckbox(
              _acceptTerms,
              (value) => setState(() {
                _acceptTerms = value ?? false;
                if (_acceptTerms) _termsError = null;
              }),
            ),
            SizedBox(width: 9),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 1),
                child: Text.rich(
                  TextSpan(
                    style: AppTypography.style(size: 14),
                    children: [
                      TextSpan(text: 'I agree to the '),
                      TextSpan(
                        text: 'Terms & Conditions',
                        style: linkStyle,
                        recognizer: _termsRecognizer,
                      ),
                      TextSpan(text: ' and '),
                      TextSpan(
                        text: 'Privacy Policy',
                        style: linkStyle,
                        recognizer: _privacyRecognizer,
                      ),
                      TextSpan(text: '.'),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildCheckbox(
              _receiveUpdates,
              (value) => setState(() => _receiveUpdates = value ?? false),
            ),
            SizedBox(width: 9),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(top: 1),
                child: Text(
                  'I would like to receive community updates and event notifications via email.',
                  style: AppTypography.style(size: 14),
                ),
              ),
            ),
          ],
        ),
        if (_termsError != null)
          Padding(
            padding: EdgeInsets.only(left: 29, top: 4),
            child: Text(_termsError!, style: AppTypography.style(size: 14)),
          ),
      ],
    );
  }

  // Text + arrow, loading spinner, disabled while loading.
  Widget _buildCreateAccountButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: _isLoading ? null : _handleRegistration,
        style: ElevatedButton.styleFrom(
          backgroundColor: _accent,
          foregroundColor: AppColors.surface,
          disabledBackgroundColor: _accent.withAlpha(180),
          disabledForegroundColor: AppColors.surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
          ),
        ),
        child: _isLoading
            ? SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.4,
                  color: AppColors.surface,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Create Account',
                    style: AppTypography.style(
                      color: AppColors.surface,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.arrow_forward_rounded, size: 20),
                ],
              ),
      ),
    );
  }

  Widget _buildLoginLink() {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Already have an account? ",
            style: AppTypography.style(size: 14),
          ),
          GestureDetector(
            onTap: _handleLoginLink,
            child: Text(
              'Sign In',
              style: AppTypography.style().copyWith(
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// INPUT FIELD WITH LEADING ICON (+ eye toggle for passwords)
// =====================================================
class _RegisterInputField extends StatefulWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final IconData icon;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;
  final String? errorText;
  final bool isPassword;

  const _RegisterInputField({
    required this.label,
    required this.hintText,
    required this.controller,
    required this.icon,
    this.keyboardType,
    this.textInputAction,
    this.onFieldSubmitted,
    this.errorText,
    this.isPassword = false,
  });

  @override
  State<_RegisterInputField> createState() => _RegisterInputFieldState();
}

class _RegisterInputFieldState extends State<_RegisterInputField> {
  bool _obscure = true;

  OutlineInputBorder _border(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: AppTypography.style().copyWith(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 6),
        TextField(
          controller: widget.controller,
          obscureText: widget.isPassword && _obscure,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          onSubmitted: widget.onFieldSubmitted,
          style: AppTypography.style(size: 14),
          cursorColor: _accent,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: AppTypography.style(size: 14),
            filled: true,
            fillColor: AppColors.surface,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 15),
            prefixIcon: Icon(widget.icon, size: 19, color: _iconColor),
            prefixIconConstraints: BoxConstraints(minWidth: 42, minHeight: 20),
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () => setState(() => _obscure = !_obscure),
                    icon: Icon(
                      _obscure
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 20,
                      color: AppColors.mediumGray,
                    ),
                    splashRadius: 18,
                  )
                : null,
            suffixIconConstraints: BoxConstraints(minWidth: 44, minHeight: 20),
            errorText: widget.errorText,
            errorStyle: AppTypography.style(size: 14),
            errorMaxLines: 2,
            border: _border(AppColors.loginInputBorder),
            enabledBorder: _border(AppColors.loginInputBorder),
            focusedBorder: _border(_accent, 1.3),
            errorBorder: _border(AppColors.formErrorRed),
            focusedErrorBorder: _border(AppColors.formErrorRed, 1.3),
          ),
        ),
      ],
    );
  }
}

// =====================================================
// PASSWORD REQUIREMENT INDICATOR (visual only — not a checkbox)
// =====================================================
class _PasswordRequirement extends StatelessWidget {
  final String text;
  final bool isValid;

  const _PasswordRequirement({required this.text, required this.isValid});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(
          isValid ? Icons.check_circle : Icons.radio_button_unchecked,
          color: isValid ? AppColors.teal : AppColors.formRequirementInactive,
          size: 14,
        ),
        SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: AppTypography.style(color: _requirementTextColor),
          ),
        ),
      ],
    );
  }
}

class UsPhoneNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue,
      TextEditingValue newValue,
      ) {
    final digits = newValue.text.replaceAll(RegExp(r'\D'), '');
    final limited = digits.length > 10 ? digits.substring(0, 10) : digits;

    final buffer = StringBuffer();

    for (int i = 0; i < limited.length; i++) {
      if (i == 0) buffer.write('(');
      if (i == 3) buffer.write(') ');
      if (i == 6) buffer.write('-');
      buffer.write(limited[i]);
    }

    final formatted = buffer.toString();

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
