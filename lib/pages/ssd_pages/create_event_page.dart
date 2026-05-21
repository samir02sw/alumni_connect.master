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

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTextField(label: 'Event Title', hint: 'Enter the event title', icon: Icons.title, controller: _titleCtrl),
              _buildDateTimeField(),
              _buildTextField(label: 'Location', hint: 'Enter the event location or URL', icon: Icons.location_on, controller: _locationCtrl),
              _buildTextField(
                label: 'Description',
                hint: 'Enter the event description',
                maxLines: 5,
                icon: Icons.description,
                controller: _descCtrl,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _publishEvent,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF008080),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  child: _isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Publish Event'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDateTimeField() {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Date & Time', style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
          const SizedBox(height: 8),
          TextFormField(
            controller: _dateController,
            readOnly: true,
            style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
            decoration: InputDecoration(
              hintText: 'Select date and time',
              hintStyle: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey.shade500),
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
              prefixIcon: const Icon(Icons.calendar_today, color: Color(0xFF008080)),
              suffixIcon: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  IconButton(
                    icon: const Icon(Icons.calendar_today_outlined, color: Color(0xFF008080)),
                    onPressed: () => _selectDate(context),
                  ),
                  IconButton(
                    icon: const Icon(Icons.access_time_outlined, color: Color(0xFF008080)),
                    onPressed: () => _selectTime(context),
                  ),
                ],
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please select a date and time';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    int? maxLines,
    IconData? icon,
  }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontWeight: FontWeight.bold, color: isDarkMode ? Colors.white : Colors.black87)),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: isDarkMode ? const Color(0xFF161B22) : Colors.white,
              borderRadius: BorderRadius.circular(12.0),
              border: Border.all(color: isDarkMode ? Colors.white10 : Colors.grey.shade300),
            ),
            child: Row(
              crossAxisAlignment: (maxLines != null && maxLines > 1)
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                if (icon != null)
                  Padding(
                    padding: EdgeInsets.only(
                      left: 12.0,
                      right: 8.0,
                      top: (maxLines != null && maxLines > 1) ? 12.0 : 0,
                    ),
                    child: Icon(icon, color: const Color(0xFF008080)),
                  ),
                Expanded(
                  child: TextFormField(
                    controller: controller,
                    style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
                    maxLines: maxLines,
                    decoration: InputDecoration(
                      hintText: hint,
                      hintStyle: TextStyle(color: isDarkMode ? Colors.white38 : Colors.grey.shade500),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a value';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
