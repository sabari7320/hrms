import 'package:flutter/material.dart';
import 'package:hrms/core/theme/app_images.dart';

class EmployeeDocuments extends StatelessWidget {
  const EmployeeDocuments({super.key});

  @override
  Widget build(BuildContext context) {
    final docs = const [
      _Doc('Offer Letter', 'offer_letter'),
      _Doc('Joining Letter', 'joining_letter'),
      _Doc('Pay Slips', 'pay_slips'),
      _Doc('Appraisal Letter', 'appraisal_letter'),
      _Doc('Loan Document', 'loan_document'),
    ];

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12,
              ),
              child: const Text(
                'Employee Documents',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 5),
            ...docs.map(
              (d) => ListTile(
                title: Text(d.title),
                trailing: Image.asset(
                  AppImages.download,
                  width: 30,
                  height: 30,
                ),
                onTap: () {
                  // context.read<DashboardBloc>().add(
                  //   DownloadDocumentRequested(
                  //     documentKey: d.key,
                  //     fileName: '${d.title}.pdf',
                  //   ),
                  // );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Doc {
  final String title;
  final String key;
  const _Doc(this.title, this.key);
}
