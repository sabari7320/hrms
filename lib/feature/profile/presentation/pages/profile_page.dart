import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:hrms/feature/profile/presentation/bloc/bloc/profile_bloc.dart';

import 'package:hrms/feature/profile/presentation/widgets/profile_avatar_card.dart';
import 'package:hrms/feature/profile/presentation/widgets/profile_header.dart';
import 'package:hrms/feature/profile/presentation/widgets/profile_section.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  static const double _headerHeight = 220;
  static const double _sectionSpacing = 20;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<ProfileBloc>().add(ProfileStarted());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: BlocBuilder<ProfileBloc, ProfileState>(
        builder: (context, state) {
          if (state is ProfileLoading || state is ProfileInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ProfileError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          if (state is! ProfileLoaded) {
            return const SizedBox.shrink();
          }

          final employee = state.employee;

          final name = employee.name;
          final email = employee.email;
          final avatar = employee.avatar;

          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    const ProfileHeader(height: ProfilePage._headerHeight),

                    Positioned(
                      left: 0,
                      right: 0,
                      top:
                          ProfilePage._headerHeight -
                          (ProfileAvatarCard.imageSize / 3),
                      child: ProfileAvatarCard(
                        name: name,
                        email: email,
                        avatarUrl: avatar,
                      ),
                    ),
                  ],
                ),
              ),

              SliverToBoxAdapter(
                child: SizedBox(height: ProfileAvatarCard.imageSize / 2 + 80),
              ),

              /// 👤 EMPLOYEE INFO
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: ProfilePage._sectionSpacing,
                  ),
                  child: ProfileSection(
                    title: 'Employee Information',
                    items: {
                      'Employee Code': employee.employeeCode,
                      'Email': email,
                      'Department': employee.department,
                      'Designation': employee.designation,
                      'Date of Joining': employee.dateOfJoining,
                    },
                  ),
                ),
              ),

              /// 💼 CURRENT POSITION
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: ProfilePage._sectionSpacing,
                  ),
                  child: ProfileSection(
                    title: 'Current Position',
                    items: {
                      'Department': employee.department,
                      'Designation': employee.designation,
                      'Property Code': employee.propertyCode,
                    },
                  ),
                ),
              ),

              /// 🏦 ACCOUNT DETAILS (DEFAULT)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: ProfilePage._sectionSpacing,
                  ),
                  child: ProfileSection(
                    title: 'Account details',
                    items: const {
                      'PAN Number': 'COJZ12354',
                      'Bank name': 'Default',
                      'Account number': 'XXXX XXXX XXXX',
                      'IFSC': 'XXXX000',
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
