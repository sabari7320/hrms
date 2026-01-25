import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/core/theme/app_colors.dart';
import 'package:hrms/core/theme/app_images.dart';
import 'package:hrms/core/theme/app_text_styles.dart';
import 'package:hrms/feature/home/presentation/bloc/bloc/home_bloc.dart';

class ProfileHeader extends StatelessWidget {
  final double height;

  const ProfileHeader({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;

    return Container(
      height: height,
      padding: EdgeInsets.fromLTRB(16, topPadding + 12, 16, 16),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.gradient2, AppColors.gradient1],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.topLeft,
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.read<HomeBloc>().add(TabChanged(0)),
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
                const SizedBox(width: 8),
                Text('My Profile', style: AppTextStyles.heading2),
              ],
            ),
          ),

          Align(
            alignment: Alignment.topRight,
            child: Image.asset(
              AppImages.pad,
              height: height * 0.6,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
