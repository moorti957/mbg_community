// lib/features/onboarding/models/onboarding_page_model.dart

import 'package:flutter/material.dart';

class OnboardingPageModel {
  final String title;
  final String description;
  final Widget? illustration;
  final String? imageAsset;

  OnboardingPageModel({
    required this.title,
    required this.description,
    this.illustration,
    this.imageAsset,
  });
}
