import 'package:flutter/material.dart';

enum ApplicationStatus { approved, rejected }

class StatusUpdatedPage extends StatelessWidget {
  final ApplicationStatus status;

  const StatusUpdatedPage({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final isApproved = status == ApplicationStatus.approved;
    final color = isApproved ? const Color(0xFF008080) : Colors.red.shade700;
    final icon = isApproved ? Icons.check_circle_outline : Icons.highlight_off_outlined;
    final title = isApproved ? 'Application Approved' : 'Application Rejected';

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      backgroundColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 60),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.black87),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                   Navigator.of(context).pop(); 
                   Navigator.of(context).pop();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                child: const Text('View Next Pending Application'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
