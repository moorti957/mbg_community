// lib/features/events/widgets/event_search_filter.dart

import 'package:flutter/material.dart';
import 'package:mbg_community/theme/typography.dart';
import 'package:mbg_community/theme/color_themes.dart';

import '../../../core/theme/color_themes.dart';

class EventSearchFilter extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onFilterTap;
  final bool showFilter;

  const EventSearchFilter({
    super.key,
    required this.controller,
    required this.onFilterTap,
    this.showFilter = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40,
              padding: EdgeInsets.symmetric(horizontal: 12),

              decoration: BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: AppColors.borderLight,
                  width: 1,
                ),
              ),

              child: Row(
                children: [
                  Icon(
                    Icons.search_rounded,
                    size: 18,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      textAlignVertical: TextAlignVertical.center,
                      style: AppTypography.style(
                        fontSize: 12.5,
                        color: AppColors.primary,
                      ),
                      decoration: InputDecoration(
                        hintText:
                            'Search events by topic, speaker, or format...',
                        hintStyle: AppTypography.style(
                          fontSize: 12,
                          color: AppColors.primary,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        focusedErrorBorder: InputBorder.none,
                        filled: false,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  if (controller.text.isNotEmpty)
                    IconButton(
                      onPressed: controller.clear,
                      icon: Icon(Icons.close_rounded, size: 16),
                      color: AppColors.primary,
                      padding: EdgeInsets.zero,
                      constraints: BoxConstraints(minWidth: 24, minHeight: 24),
                    ),
                ],
              ),
            ),
          ),
          if (showFilter) ...[
            SizedBox(width: 8),
            Material(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10),
              child: InkWell(
                onTap: onFilterTap,
                borderRadius: BorderRadius.circular(10),
                child: SizedBox(
                  width: 40,
                  height: 40,
                  child: Icon(
                    Icons.tune_rounded,
                    size: 20,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
