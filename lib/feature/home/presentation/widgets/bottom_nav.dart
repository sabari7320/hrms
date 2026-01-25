import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hrms/core/theme/app_colors.dart';
import 'package:hrms/core/theme/app_images.dart';
import 'package:hrms/feature/home/presentation/bloc/bloc/home_bloc.dart';

class BottomNav extends StatelessWidget {
  final int currentIndex;

  const BottomNav({super.key, required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      type: BottomNavigationBarType.fixed,

      backgroundColor:
          AppColors.gradient2, // Change this to your preferred color

      showSelectedLabels: false,
      showUnselectedLabels: false,

      onTap: (index) {
        print('Tapped index: $index');
        print(identityHashCode(context.read<HomeBloc>()));
        context.read<HomeBloc>().add(TabChanged(index));
      },

      items: [
        BottomNavigationBarItem(
          icon: Image.asset(AppImages.logo, width: 24, height: 24),
          // activeIcon: Image.asset(
          //   'assets/images/home_active.png',
          //   width: 24,
          //   height: 24,
          // ),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(AppImages.profile, width: 24, height: 24),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(AppImages.img3, width: 24, height: 24),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(AppImages.img4, width: 24, height: 24),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(AppImages.img5, width: 24, height: 24),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Image.asset(AppImages.fingerprint, width: 24, height: 24),
          label: '',
        ),
      ],
    );
  }
}
