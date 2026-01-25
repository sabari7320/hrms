import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// class LeaveDateField extends StatelessWidget {
//   final String label;
//   final DateTime? selectedDate;
//   final ValueChanged<DateTime>? onDateSelected;

//   const LeaveDateField({
//     super.key,
//     required this.label,
//     this.selectedDate,
//     this.onDateSelected,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final controller = TextEditingController(
//       text: selectedDate != null
//           ? DateFormat('dd-MM-yyyy').format(selectedDate!)
//           : '',
//     );

//     return Padding(
//       padding: const EdgeInsets.only(bottom: 14),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(label),
//           const SizedBox(height: 6),
//           TextField(
//             controller: controller,
//             readOnly: true,
//             onTap: () async {
//               final picked = await showDatePicker(
//                 context: context,
//                 firstDate: DateTime(2000),
//                 lastDate: DateTime(2100),
//                 initialDate: selectedDate ?? DateTime.now(),
//               );

//               if (picked != null && onDateSelected != null) {
//                 print("Date picked: $picked");
//                 onDateSelected!(picked);
//               }
//             },
//             decoration: InputDecoration(
//               hintText: 'dd-mm-yyyy',
//               suffixIcon: const Icon(Icons.calendar_today),
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               contentPadding: const EdgeInsets.symmetric(
//                 horizontal: 12,
//                 vertical: 14,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class LeaveDateField extends StatefulWidget {
  final String label;
  final DateTime? selectedDate;
  final ValueChanged<DateTime>? onDateSelected;

  const LeaveDateField({
    super.key,
    required this.label,
    this.selectedDate,
    this.onDateSelected,
  });

  @override
  State<LeaveDateField> createState() => _LeaveDateFieldState();
}

class _LeaveDateFieldState extends State<LeaveDateField> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // Initialize controller with current date if available
    _controller = TextEditingController(
      text: widget.selectedDate != null
          ? DateFormat('dd-MM-yyyy').format(widget.selectedDate!)
          : '',
    );
  }

  @override
  void didUpdateWidget(covariant LeaveDateField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // CRITICAL: Update the text when the BLoC state changes
    if (widget.selectedDate != oldWidget.selectedDate) {
      _controller.text = widget.selectedDate != null
          ? DateFormat('dd-MM-yyyy').format(widget.selectedDate!)
          : '';
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.label),
          const SizedBox(height: 6),
          TextField(
            controller: _controller,
            readOnly: true,
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
                initialDate: widget.selectedDate ?? DateTime.now(),
              );

              if (picked != null && widget.onDateSelected != null) {
                widget.onDateSelected!(picked);
              }
            },
            decoration: InputDecoration(
              hintText: 'dd-mm-yyyy',
              suffixIcon: const Icon(Icons.calendar_today),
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
