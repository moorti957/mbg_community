import 'package:flutter/material.dart';
import '../widgets/resource_widgets.dart';

// ============================================================
// STATIC CONTENT — replace copy / wire to API when backend is ready.
// ============================================================

class VideoItem {
  final String title;
  final String description;
  final String category;
  final String duration;
  final String? thumbnailUrl;
  final String? videoUrl;

  VideoItem({
    required this.title,
    required this.description,
    required this.category,
    required this.duration,
    this.thumbnailUrl,
    this.videoUrl,
  });
}

class ResourceContent {
  ResourceContent._();

  // TODO: Replace with videos from your API (GET /videos).
  static List<VideoItem> videos = [
    VideoItem(
      title: 'Welcome to MBG Community',
      description: 'A quick tour of the app and how to get started.',
      category: 'Getting Started',
      duration: '3:20',
    ),
    VideoItem(
      title: 'Setting Up Your Profile',
      description: 'Complete your profile so peers can find you.',
      category: 'Getting Started',
      duration: '2:45',
    ),
    VideoItem(
      title: 'Practising Self-Care at Work',
      description: 'Simple habits for sustainable wellbeing.',
      category: 'Wellness',
      duration: '8:10',
    ),
    VideoItem(
      title: 'Building Your Professional Network',
      description: 'Make meaningful connections through groups and events.',
      category: 'Professional Growth',
      duration: '6:05',
    ),
  ];

  // ─── What This App Helps You Do ───
  static List<InfoSection> appHelpsSections = [
    InfoSection(
      icon: Icons.event_note_outlined,
      accent: RH.accentOrange,
      title: 'Register for Events',
      body: 'Browse events and manage your registrations in one place.',
    ),
    InfoSection(
      icon: Icons.videocam_outlined,
      accent: RH.accentAmber,
      title: 'Join Live Webinars',
      body: 'Attend upcoming webinars and watch past recordings.',
    ),
    InfoSection(
      icon: Icons.article_outlined,
      accent: RH.accentPink,
      title: 'Read the Blog',
      body: 'Explore articles and insights from the MBG team.',
    ),
    InfoSection(
      icon: Icons.insights_outlined,
      accent: RH.accentPurple,
      title: 'Explore Case Studies',
      body: 'Learn from real-world examples and success stories.',
    ),
    InfoSection(
      icon: Icons.chat_bubble_outline_rounded,
      accent: RH.accentBlue,
      title: 'Message the Community',
      body: 'Start conversations and stay in touch with your network.',
    ),
  ];
}
