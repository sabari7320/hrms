import 'package:flutter/material.dart';
import 'package:hrms/core/theme/app_colors.dart';
import 'package:hrms/core/theme/app_images.dart';
import 'package:hrms/core/theme/app_text_styles.dart';

class NameCard extends StatelessWidget {
  const NameCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.onPrimary,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(AppImages.head_person, height: 50, width: 50),
            ),
            const SizedBox(width: 12),
            // Text section
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hi,  👋', style: AppTextStyles.nameText),
                  SizedBox(height: 8),
                  Text('Welcome HRMS', style: AppTextStyles.welcome_hrms),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(AppImages.notify, height: 50, width: 50),
            ),
          ],
        ),
      ),
    );
  }
}
