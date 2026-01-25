import 'package:flutter/material.dart';

import 'package:hrms/core/theme/app_colors.dart';
import 'package:hrms/core/theme/app_images.dart';

class WelcomeCard extends StatelessWidget {
  const WelcomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.gradient2,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Text section
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Welcome to Your Self Portal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Access your work info, documents, and daily essentials in one place.',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            // Icon / Illustration
            Container(
              height: 90,
              width: 90,
              decoration: BoxDecoration(
                color: AppColors.gradient2.withAlpha(150),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Image.asset(AppImages.pad),
            ),
          ],
        ),
      ),
    );
  }
}
