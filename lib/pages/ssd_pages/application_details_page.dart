
import 'status_updated_page.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ApplicationDetailsPage extends StatelessWidget {
  final String applicantName;
  final String applicationType;
  final String? docId;
  final Map<String, dynamic>? data;

  const ApplicationDetailsPage({
    super.key,
    required this.applicantName,
    required this.applicationType,
    this.docId,
    this.data,
  });

  Future<void> _updateStatus(BuildContext context, String newStatus) async {
    if (docId == null) return;
    try {
      await FirebaseFirestore.instance
          .collection('transcript_requests')
          .doc(docId)
          .update({'status': newStatus});
      if (!context.mounted) return;
      Navigator.of(context).pop(); // Back to list
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Request $newStatus'), backgroundColor: Colors.green),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;
    final status = data?['status']?.toString() ?? 'Pending';
    final sapId = data?['sapId']?.toString() ?? (data?['sap id']?.toString() ?? 'N/A');
    final regNo = data?['registrationNo']?.toString() ?? 'N/A';
    final reason = data?['reason']?.toString() ?? 'No reason provided';
    final docType = data?['documentType']?.toString() ?? applicationType;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Application Details',
          style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              applicationType,
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87), 
            ),
            const SizedBox(height: 8),
            Chip(
              label: const Text('Pending Review', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold, fontSize: 12)), 
              backgroundColor: Colors.orange.withAlpha(26),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), 
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.calendar_today_outlined, size: 14, color: isDarkMode ? Colors.white38 : Colors.grey[600]), 
                const SizedBox(width: 8),
                Text('ID: 78431 / 12 Aug 2024', style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey[600], fontSize: 12)), 
              ],
            ),
            const SizedBox(height: 24),
            _buildInfoCard(
              context: context,
              title: 'Applicant Information',
              details: {
                'Full Name': applicantName,
                'Alumni/Student ID': sapId,
                'Registration No': regNo,
              },
            ),
            const SizedBox(height: 24),
            _buildSubmissionDetailsCard(context, docType, reason),
            const SizedBox(height: 24),
            // _buildAttachmentsCard(context), // Mock for now
            const SizedBox(height: 24),
            TextField(
              maxLines: 3,
               style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontSize: 14), 
              decoration: InputDecoration(
                hintText: 'Add comments or reason for decision...',
                 hintStyle: TextStyle(color: isDarkMode ? Colors.white30 : Colors.grey.shade500, fontSize: 14), 
                filled: true,
                fillColor: isDarkMode ? const Color(0xFF161B22) : Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade300),
                ),
                 enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                  borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade300),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _updateStatus(context, 'Rejected'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red.shade700,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14), 
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                       textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    child: const Text('Reject'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _updateStatus(context, 'Approved'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF008080),
                      foregroundColor: Colors.white,
                       padding: const EdgeInsets.symmetric(vertical: 14), 
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                       textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    child: const Text('Approve'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                   padding: const EdgeInsets.symmetric(vertical: 14), 
                   side: BorderSide(color: isDarkMode ? Colors.white24 : Colors.grey.shade300),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.0),
                      ),
                ),
                child: Text('Request More Information', style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black87, fontWeight: FontWeight.bold, fontSize: 14)), 
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
      {required BuildContext context, required String title, required Map<String, String> details}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isDarkMode ? const BorderSide(color: Colors.white10) : BorderSide.none,
      ),
      color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDarkMode ? Colors.white : Colors.black87)),
            Divider(height: 24, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
            ...details.entries.map((entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(entry.key, style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey[600], fontSize: 14)), 
                      Text(entry.value, style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontWeight: FontWeight.w500, fontSize: 14)), 
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmissionDetailsCard(BuildContext context, String docType, String reason) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: isDarkMode ? const BorderSide(color: Colors.white10) : BorderSide.none,
        ),
        color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Submission Details', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDarkMode ? Colors.white : Colors.black87)),
              Divider(height: 24, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
              Text('Requested Document', style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey[600], fontSize: 14)), 
              const SizedBox(height: 4),
              Text(docType, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black, fontSize: 14)), 
              const SizedBox(height: 16),
              Text('Reason for Request', style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey[600], fontSize: 14)), 
               const SizedBox(height: 4),
              Text(
                reason,
                 style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.black87, height: 1.5, fontSize: 14), 
              ),
            ],
          ),
        ));
  }

  Widget _buildAttachmentsCard(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isDarkMode ? const BorderSide(color: Colors.white10) : BorderSide.none,
      ),
      color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Attachments', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: isDarkMode ? Colors.white : Colors.black87)),
            Divider(height: 24, color: isDarkMode ? Colors.white10 : Colors.grey[200]),
             ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.description_outlined, color: Color(0xFF008080)),
              title: Text('student_id_card.pdf', style: TextStyle(color: isDarkMode ? Colors.white : Colors.black, fontWeight: FontWeight.w500, fontSize: 14)), 
              subtitle: Text('128 KB', style: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey, fontSize: 12)), 
              trailing: Icon(Icons.download_for_offline_outlined, color: isDarkMode ? Colors.white24 : Colors.grey[400]),
            ),
          ],
        ),
      ),
    );
  }
}
