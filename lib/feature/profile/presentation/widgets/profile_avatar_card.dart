import 'package:flutter/material.dart';

class ProfileAvatarCard extends StatelessWidget {
  static const double imageSize = 110;

  final String name;
  final String email;
  final String? avatarUrl; // nullable

  const ProfileAvatarCard({
    super.key,
    required this.name,
    required this.email,
    this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: imageSize,
          width: imageSize,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: Colors.blue.shade100,
          ),
          clipBehavior: Clip.antiAlias,
          child: avatarUrl == null
              ? const Icon(Icons.person, size: 60)
              : Image.network(avatarUrl!, fit: BoxFit.cover),
        ),
        const SizedBox(height: 12),
        Text(
          name,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        Text(email, style: const TextStyle(color: Colors.blue)),
      ],
    );
  }
}
