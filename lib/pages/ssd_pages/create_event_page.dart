import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CreateEventPage extends StatefulWidget {
  final VoidCallback? onEventPublished;
  const CreateEventPage({super.key, this.onEventPublished});

  @override
  State<CreateEventPage> createState() => _CreateEventPageState();
}

class _CreateEventPageState extends State<CreateEventPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  bool _isLoading = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _locationCtrl.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _updateDateText();
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
        _updateDateText();
      });
    }
  }

  void _updateDateText() {
    if (_selectedDate != null) {
      String dateText = '${_selectedDate!.toLocal()}'.split(' ')[0];
      if (_selectedTime != null) {
        dateText += ' ${_selectedTime!.format(context)}';
      }
      _dateController.text = dateText;
    }
  }

  Future<void> _publishEvent() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _isLoading = true);

    try {
      // Combine date and time into a single DateTime for Timestamp conversion
      final eventDateTime = _selectedDate != null
          ? DateTime(
              _selectedDate!.year,
              _selectedDate!.month,
              _selectedDate!.day,
              _selectedTime?.hour ?? 0,
              _selectedTime?.minute ?? 0,
            )
          : DateTime.now();

      final eventData = {
        'title': _titleCtrl.text.trim(),
        'description': _descCtrl.text.trim(),
        'date': Timestamp.fromDate(eventDateTime),
        'location': _locationCtrl.text.trim(),
        'organizer': 'SSD',
        'createdAt': FieldValue.serverTimestamp(),
      };

      await FirebaseFirestore.instance.collection('events').add(eventData);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Event published successfully!'),
          backgroundColor: Colors.green,
        ),
      );
      // Clear form
      _formKey.currentState?.reset();
      _titleCtrl.clear();
      _descCtrl.clear();
      _locationCtrl.clear();
      _dateController.clear();
      setState(() {
        _selectedDate = null;
        _selectedTime = null;
      });

      if (widget.onEventPublished != null) {
        widget.onEventPublished!();
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to publish event: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionHeader(context, 'General Information', Icons.info_outline_rounded),
            const SizedBox(height: 16),
            _buildFormCard(
              context,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildModernField(
                      label: 'Event Title', 
                      hint: 'e.g., Annual Tech Meetup', 
                      icon: Icons.title_rounded, 
                      controller: _titleCtrl
                    ),
                    const SizedBox(height: 20),
                    _buildModernDateTimeField(context),
                    const SizedBox(height: 20),
                    _buildModernField(
                      label: 'Location', 
                      hint: 'Physical address or Meeting URL', 
                      icon: Icons.location_on_rounded, 
                      controller: _locationCtrl
                    ),
                    const SizedBox(height: 20),
                    _buildModernField(
                      label: 'Description',
                      hint: 'What is this event about?',
                      maxLines: 5,
                      icon: Icons.description_rounded,
                      controller: _descCtrl,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            _buildPublishButton(context),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title, IconData icon) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF008080).withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: const Color(0xFF008080), size: 18),
        ),
        const SizedBox(width: 12),
        Text(title, 
            style: TextStyle(
                fontSize: 16, 
                fontWeight: FontWeight.w800, 
                color: isDarkMode ? Colors.white : Colors.black87)),
      ],
    );
  }

  Widget _buildFormCard(BuildContext context, {required Widget child}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: isDarkMode ? Colors.white.withOpacity(0.05) : Colors.grey.shade100),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDarkMode ? 0.3 : 0.04),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildModernField({
    required String label,
    required String hint,
    required TextEditingController controller,
    int? maxLines,
    IconData? icon,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: isDarkMode ? Colors.white60 : Colors.grey.shade700)),
        ),
        TextFormField(
          controller: controller,
          style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87, fontSize: 15),
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: isDarkMode ? Colors.white24 : Colors.grey.shade400, fontSize: 14),
            prefixIcon: icon != null ? Icon(icon, color: const Color(0xFF008080).withOpacity(0.6), size: 20) : null,
            filled: true,
            fillColor: isDarkMode ? Colors.black26 : Colors.grey.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: const BorderSide(color: Color(0xFF008080), width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
          validator: (value) => (value == null || value.isEmpty) ? 'Required' : null,
        ),
      ],
    );
  }

  Widget _buildModernDateTimeField(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text('Date & Time', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: isDarkMode ? Colors.white60 : Colors.grey.shade700)),
        ),
        TextFormField(
          controller: _dateController,
          readOnly: true,
          style: TextStyle(color: isDarkMode ? Colors.white : Colors.black87, fontSize: 15),
          decoration: InputDecoration(
            hintText: 'Select date and time',
            hintStyle: TextStyle(color: isDarkMode ? Colors.white24 : Colors.grey.shade400, fontSize: 14),
            prefixIcon: Icon(Icons.calendar_today_rounded, color: const Color(0xFF008080).withOpacity(0.6), size: 20),
            suffixIcon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.event_rounded, color: Color(0xFF008080), size: 20),
                  onPressed: () => _selectDate(context),
                ),
                IconButton(
                  icon: const Icon(Icons.access_time_rounded, color: Color(0xFF008080), size: 20),
                  onPressed: () => _selectTime(context),
                ),
              ],
            ),
            filled: true,
            fillColor: isDarkMode ? Colors.black26 : Colors.grey.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: BorderSide(color: isDarkMode ? Colors.white10 : Colors.grey.shade200),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16.0),
              borderSide: const BorderSide(color: Color(0xFF008080), width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          ),
          validator: (value) => (value == null || value.isEmpty) ? 'Required' : null,
        ),
      ],
    );
  }

  Widget _buildPublishButton(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF008080).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: _isLoading ? null : _publishEvent,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF008080),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          elevation: 0,
        ),
        child: _isLoading
            ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
            : const Text('Publish Event', 
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
      ),
    );
  }
}
