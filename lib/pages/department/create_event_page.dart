import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _selectedDepartment;
  bool _isLoading = false;

  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController();

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _locationCtrl.dispose();
    _dateController.dispose();
    _timeController.dispose();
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
        _dateController.text = DateFormat.yMMMd().format(_selectedDate!);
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
        _timeController.text = _selectedTime!.format(context);
      });
    }
  }

  Future<void> _publishEvent() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a date'), backgroundColor: Colors.red),
      );
      return;
    }
    setState(() => _isLoading = true);

    try {
      final eventDateTime = DateTime(
        _selectedDate!.year,
        _selectedDate!.month,
        _selectedDate!.day,
        _selectedTime?.hour ?? 0,
        _selectedTime?.minute ?? 0,
      );

      final eventData = {
        'title': _titleCtrl.text.trim(),
        'description': _descCtrl.text.trim(),
        'date': Timestamp.fromDate(eventDateTime),
        'location': _locationCtrl.text.trim(),
        'organizer': 'Department',
        'department': _selectedDepartment ?? 'General',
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
      _titleCtrl.clear();
      _descCtrl.clear();
      _locationCtrl.clear();
      _dateController.clear();
      _timeController.clear();
      setState(() {
        _selectedDate = null;
        _selectedTime = null;
        _selectedDepartment = null;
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
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(context, label: 'Event Title', controller: _titleCtrl),
            const SizedBox(height: 16),
            _buildTextField(context, label: 'Event Description', controller: _descCtrl, maxLines: 5),
            const SizedBox(height: 16),
            _buildDropdown(context),
            const SizedBox(height: 16),
            _buildTextField(context, label: 'Location', controller: _locationCtrl, icon: Icons.location_on_outlined),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildDateTimePicker(
                    context,
                    label: 'Date',
                    controller: _dateController,
                    onTap: () => _selectDate(context),
                    icon: Icons.calendar_today_outlined,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildDateTimePicker(
                    context,
                    label: 'Time',
                    controller: _timeController,
                    onTap: () => _selectTime(context),
                    icon: Icons.access_time_outlined,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF008080),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: _isLoading ? null : _publishEvent,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Publish Event'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(BuildContext context, {required String label, required TextEditingController controller, int? maxLines, IconData? icon}) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      controller: controller,
      style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey.shade500),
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
        suffixIcon: icon != null ? Icon(icon, color: isDarkMode ? Colors.white54 : Colors.grey.shade600) : null,
      ),
      validator: (value) => (value == null || value.isEmpty) ? 'This field is required' : null,
    );
  }

  Widget _buildDateTimePicker(
    BuildContext context, {
    required String label,
    required TextEditingController controller,
    required VoidCallback onTap,
    required IconData icon,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
      controller: controller,
      readOnly: true,
      onTap: onTap,
      style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey.shade500),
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
        suffixIcon: Icon(icon, color: isDarkMode ? Colors.white54 : Colors.grey.shade600),
      ),
    );
  }

  Widget _buildDropdown(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return DropdownButtonFormField<String>(
      value: _selectedDepartment,
      hint: Text('Select Department', style: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey)),
      decoration: InputDecoration(
        labelText: 'Select Department',
        labelStyle: TextStyle(color: isDarkMode ? Colors.white70 : Colors.grey.shade500),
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
      dropdownColor: isDarkMode ? const Color(0xFF0D1117) : Colors.white,
      items: ['Computer Science', 'Electrical Engineering', 'BBA'].map((String value) {
        return DropdownMenuItem<String>(
          value: value,
          child: Text(value, style: TextStyle(color: isDarkMode ? Colors.white : Colors.black)),
        );
      }).toList(),
      onChanged: (newValue) => setState(() => _selectedDepartment = newValue),
    );
  }
}
