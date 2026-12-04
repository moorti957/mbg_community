// lib/features/events/screens/register_event_screen.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:flutter/services.dart';
import 'package:mbg_community/core/navigation/app_router.dart';
import 'package:mbg_community/core/theme/color_themes.dart';
import 'package:mbg_community/core/theme/typography.dart';
import 'package:mbg_community/features/events/models/event_model.dart';
import 'package:mbg_community/features/events/screens/registration_confirmed_screen.dart';
import 'package:mbg_community/widgets/mbg_app_header.dart';

class RegisterEventScreen extends StatefulWidget {
  final EventModel event;

  const RegisterEventScreen({super.key, required this.event});

  @override
  State<RegisterEventScreen> createState() => _RegisterEventScreenState();
}

class _RegisterEventScreenState extends State<RegisterEventScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _orgCtrl = TextEditingController();

  String? _professionalRole;
  String? _country = 'United States';
  bool _isSubmitting = false;

  static final _roles = [
    'Social Worker',
    'Counselor',
    'Therapist',
    'Psychologist',
    'Clinical Supervisor',
    'Other',
  ];

  static final _countries = [
    'United States',
    'Canada',
    'United Kingdom',
    'Australia',
    'India',
    'Germany',
    'France',
    'Netherlands',
    'New Zealand',
    'Singapore',
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _orgCtrl.dispose();
    super.dispose();
  }

  static final String _thumbFallbackAsset = 'assets/images/event_thumb.jpg';

  /// Network image if a URL is set; otherwise (or on error) a local asset;
  /// if that is missing too, the mint placeholder with an image icon.
  Widget _eventThumb(String? imageUrl) {
    final placeholder = ColoredBox(
      color: AppColors.paleMintBadge,
      child: Center(child: Icon(Icons.image_outlined, color: AppColors.teal)),
    );

    Widget assetImage() => Image.asset(
      _thumbFallbackAsset,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => placeholder,
    );

    final url = (imageUrl ?? '').trim();
    if (url.isEmpty) return assetImage();

    return Image.network(
      url,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) {
        if (progress == null) return child;
        return ColoredBox(
          color: AppColors.paleMintBadge,
          child: Center(
            child: SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.teal,
              ),
            ),
          ),
        );
      },
      errorBuilder: (_, __, ___) => assetImage(),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSubmitting = true);

    await Future.delayed(Duration(milliseconds: 600));

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    final registeredEvent = widget.event.copyWith(isRegistered: true);

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => RegistrationConfirmedScreen(event: registeredEvent),
      ),
    );

    if (result == true && mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: AppColors.surface,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );

    // Left / right gap shared with MbgAppHeader so everything lines up.
    final hu = MbgAppHeader.scale(context);
    final edge = MbgAppHeader.screenH * hu;

    return Scaffold(
      backgroundColor: AppColors.eventBackground,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ---------- Header (shared, same as every screen) ----------
            ColoredBox(
              color: AppColors.surface,
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  edge,
                  MbgAppHeader.screenTop * hu,
                  edge,
                  12 * hu,
                ),
                child: MbgAppHeader(
                  title: 'Register Training',
                  onBack: () => AppRouter.goBack(context),
                  onBell: () => AppRouter.navigateToNotifications(context),
                  onProfile: () => AppRouter.navigateToMyProfile(context),
                ),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(edge, 14 * hu, edge, 32),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildEventSummaryCard(),
                      SizedBox(height: 20),
                      _buildFormCard(),
                      SizedBox(height: 16),
                      _buildSubmitButton(),
                      SizedBox(height: 12),
                      _buildDisclaimer(),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // EVENT SUMMARY CARD
  // =====================================================
  Widget _buildEventSummaryCard() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [AppColors.eventPanelMint, AppColors.registerGradientEnd],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.paleMint, width: 1),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(width: 110, child: _eventThumb(widget.event.imageUrl)),
            Expanded(
              child: Padding(
                padding: EdgeInsets.fromLTRB(12, 10, 12, 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: AppColors.paleMintBadge,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        widget.event.category.toUpperCase(),
                        style: AppTypography.style(size: 14),
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      widget.event.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.style().copyWith(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 6),
                    _metaLine(
                      Icons.calendar_today_outlined,
                      widget.event.dateLabel,
                    ),
                    SizedBox(height: 2),
                    _metaLine(Icons.access_time, widget.event.timeLabel),
                    SizedBox(height: 2),
                    _metaLine(
                      Icons.videocam_outlined,
                      widget.event.platformDetail ?? widget.event.location,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metaLine(IconData icon, String label) {
    return Row(
      children: [
        Icon(icon, size: 12, color: AppColors.teal),
        SizedBox(width: 4),
        Expanded(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTypography.style(size: 14),
          ),
        ),
      ],
    );
  }

  // =====================================================
  // FORM CARD
  // =====================================================
  Widget _buildFormCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.loginInputBorder, width: 1),
        boxShadow: [
          BoxShadow(
            color: AppColors.textPrimaryOverlayFaint,
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your Information',
            style: AppTypography.style().copyWith(
              fontSize: 19,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Please provide your details to complete your registration.',
            style: AppTypography.style().copyWith(fontSize: 13, height: 1.4),
          ),
          SizedBox(height: 16),

          // Full name
          _buildFieldLabel('Full Name', required: true),
          SizedBox(height: 6),
          TextFormField(
            controller: _nameCtrl,
            textCapitalization: TextCapitalization.words,
            decoration: _inputDecoration(
              hint: 'Enter your full name',
              icon: Icons.person_outline,
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Full name is required';
              return null;
            },
          ),
          SizedBox(height: 14),

          // Email
          _buildFieldLabel('Email Address', required: true),
          SizedBox(height: 6),
          TextFormField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: _inputDecoration(
              hint: 'you@example.com',
              icon: Icons.mail_outline,
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Email is required';
              final emailRegex = RegExp(
                r'^[\w.+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
              );
              if (!emailRegex.hasMatch(v.trim())) {
                return 'Please enter a valid email address';
              }
              return null;
            },
          ),
          SizedBox(height: 14),

          // Professional Role dropdown
          _buildFieldLabel('Professional Role', required: true),
          SizedBox(height: 6),
          DropdownButtonFormField<String>(
            initialValue: _professionalRole,
            isExpanded: true,
            decoration: _inputDecoration(
              hint: 'Select your role',
              icon: Icons.work_outline,
            ),
            icon: Icon(
              Icons.keyboard_arrow_down,
              size: 20,
              color: AppColors.muted,
            ),
            style: AppTypography.style().copyWith(fontSize: 14),
            hint: Text(
              'Select your role',
              style: AppTypography.style().copyWith(fontSize: 14),
            ),
            items: _roles
                .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                .toList(),
            onChanged: (v) => setState(() => _professionalRole = v),
            validator: (v) {
              if (v == null || v.isEmpty) return 'Please select your role';
              return null;
            },
          ),
          SizedBox(height: 14),

          // Organization (optional)
          _buildFieldLabel('Organization'),
          SizedBox(height: 6),
          TextFormField(
            controller: _orgCtrl,
            textCapitalization: TextCapitalization.words,
            decoration: _inputDecoration(
              hint: 'Enter your organization name',
              icon: Icons.business_outlined,
            ),
          ),
          SizedBox(height: 14),

          // Country
          _buildFieldLabel('Country / Region', required: true),
          SizedBox(height: 6),
          DropdownButtonFormField<String>(
            initialValue: _country,
            isExpanded: true,
            decoration: _inputDecoration(
              hint: 'Select your country',
              icon: Icons.location_on_outlined,
            ),
            icon: Icon(
              Icons.keyboard_arrow_down,
              size: 20,
              color: AppColors.muted,
            ),
            style: AppTypography.style(size: 14),
            items: _countries
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (v) => setState(() => _country = v),
            validator: (v) {
              if (v == null || v.isEmpty) {
                return 'Please select your country';
              }
              return null;
            },
          ),

          SizedBox(height: 16),

          // Privacy notice
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.eventPanelMint,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lock_outline, size: 16, color: AppColors.teal),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Your information is secure and will only be used for event communication related to this session.',
                    style: AppTypography.style().copyWith(
                      fontSize: 13,
                      height: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldLabel(String label, {bool required = false}) {
    return Row(
      children: [
        Text(
          label,
          style: AppTypography.style().copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
        if (required)
          Text(' *', style: AppTypography.style().copyWith(fontSize: 15)),
      ],
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      isDense: true,
      filled: true,
      fillColor: AppColors.surface,
      hintText: hint,
      hintStyle: AppTypography.style().copyWith(fontSize: 14),
      prefixIcon: Icon(icon, size: 18, color: AppColors.muted),
      prefixIconConstraints: BoxConstraints(minWidth: 40),
      contentPadding: EdgeInsets.symmetric(vertical: 14, horizontal: 4),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.loginInputBorder, width: 1),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.loginInputBorder, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.teal, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.formErrorRed, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.formErrorRed, width: 1.5),
      ),
      errorStyle: AppTypography.style(size: 14),
    );
  }

  // =====================================================
  // SUBMIT BUTTON
  // =====================================================
  Widget _buildSubmitButton() {
    return SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: _isSubmitting ? null : _submit,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.teal,
          foregroundColor: AppColors.surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          disabledBackgroundColor: AppColors.tealDisabled,
        ),
        child: _isSubmitting
            ? SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(AppColors.surface),
          ),
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Complete Registration',
              style: AppTypography.style().copyWith(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.surface,
              ),
            ),
            SizedBox(width: 6),
            Icon(Icons.arrow_forward, size: 16),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // DISCLAIMER
  // =====================================================
  Widget _buildDisclaimer() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        'By registering, you agree to receive event updates and reminders.\nYou can unsubscribe at any time.',
        textAlign: TextAlign.center,
        style: AppTypography.style().copyWith(fontSize: 12, height: 1.5),
      ),
    );
  }
}