import 'package:flutter/material.dart';

class LeaveTextField extends StatelessWidget {
  final String label;
  final String? hint;
  final String? value;
  final bool enabled;
  final int maxLines;
  final ValueChanged<String>? onChanged;

  const LeaveTextField({
    super.key,
    required this.label,
    this.hint,
    this.value,
    this.enabled = true,
    this.maxLines = 1,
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
          TextFormField(
            initialValue: value,
            enabled: enabled,
            maxLines: maxLines,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: hint,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
