import 'package:flutter/material.dart';
import 'package:mbg_community/theme/color_themes.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HealthVideoWidget extends StatefulWidget {
  const HealthVideoWidget({super.key});

  @override
  State<HealthVideoWidget> createState() => _HealthVideoWidgetState();
}

class _HealthVideoWidgetState extends State<HealthVideoWidget> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();

    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(AppColors.textPrimary)
      ..loadRequest(
        Uri.parse(
          'https://www.youtube.com/embed/E2L4s6mdKUc?playsinline=1&controls=1&rel=0',
        ),
        headers: {'Referer': 'https://www.millsberrygiles.com/'},
      );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: WebViewWidget(controller: controller),
      ),
    );
  }
}
