import 'package:flutter/material.dart';

class LeaveDropdown<T> extends StatelessWidget {
  final String label;
  final String hint;
  final String? img;
  final IconData? icon;
  final T? value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?>? onChanged;

  const LeaveDropdown({
    super.key,
    required this.label,
    required this.hint,
    this.img,
    this.icon,
    required this.items,
    this.value,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label),
          const SizedBox(height: 6),
          DropdownButtonFormField<T>(
            initialValue: value,
            items: items,
            onChanged: onChanged,
            decoration: InputDecoration(
              prefixIcon: img != null
                  ? Padding(
                padding: const EdgeInsets.all(12.0),
                child: Image.asset(img!, width: 20, height: 20),
              )
                  : (icon != null ? Icon(icon) : null),
              hintText: hint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
