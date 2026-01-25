import 'package:flutter/material.dart';
import 'package:hrms/core/theme/app_colors.dart';
import 'package:hrms/core/theme/app_images.dart';

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      padding: EdgeInsets.fromLTRB(16, topPadding + 12, 16, 12),
      decoration: BoxDecoration(
        color: AppColors.onPrimary, // The background color of the container
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(
            25.0,
          ), // Apply radius to the bottom-left corner
          bottomRight: Radius.circular(25.0),
          // Apply radius to the bottom-right corner
        ),
      ),

      child: Row(
        children: [
          // Logo
          Container(
            height: 40,
            width: 40,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.blueAccent,
            ),
            child: Center(child: Image.asset(AppImages.logo)),
          ),

          const SizedBox(width: 12),

          // App name
          const Expanded(
            child: Text(
              'HEZEE ACCESS',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
