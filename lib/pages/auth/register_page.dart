// lib/pages/auth/register_page.dart
import 'package:flutter/material.dart';
import '../../models/user.dart';
import '../../services/auth_service.dart';
import '../alumni/alumni_event_page.dart';
import '../department/department_page.dart';
import '../ssd_pages/ssd_admin_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _nameCtrl = TextEditingController();
  final _sapIdCtrl = TextEditingController(); // Added SAP ID Controller
  UserRole _selectedRole = UserRole.alumni;
  bool _isLoading = false;
  String? _errorMsg;

  Future<void> _register() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _isLoading = true;
      _errorMsg = null;
    });

    try {
      final user = await AuthService.instance.register(
        email: _emailCtrl.text.trim(),
        password: _passwordCtrl.text,
        displayName: _nameCtrl.text.trim(),
        sapId: _sapIdCtrl.text.trim(), // Passing the SAP ID
        role: _selectedRole,
      );

      if (user != null && mounted) {
        // Pop all routes back to the first route
        // AuthWrapper will detect the authenticated user and serve their respective dashboard
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    } catch (e) {
      setState(() => _errorMsg = e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _nameCtrl.dispose();
    _sapIdCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.iconTheme.color),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Full Name', border: OutlineInputBorder()),
                validator: (v) => (v?.isEmpty ?? true) ? 'Enter your name' : null,
              ),
              const SizedBox(height: 16),

              // Added SAP ID / Roll Number field
              TextFormField(
                controller: _sapIdCtrl,
                decoration: const InputDecoration(labelText: 'Roll Number (SAP ID)', hintText: 'e.g. 201X-ARID-XXXX', border: OutlineInputBorder()),
                validator: (v) => (v?.isEmpty ?? true) ? 'Enter your Roll Number' : null,
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
                keyboardType: TextInputType.emailAddress,
                validator: (v) => (v?.contains('@') ?? false) ? null : 'Enter a valid email',
              ),
              const SizedBox(height: 16),

              TextFormField(
                controller: _passwordCtrl,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
                validator: (v) => (v?.length ?? 0) < 6 ? 'Password must be ≥ 6 characters' : null,
              ),
              const SizedBox(height: 16),

              DropdownButtonFormField<UserRole>(
                value: _selectedRole,
                decoration: const InputDecoration(labelText: 'Role', border: OutlineInputBorder()),
                items: UserRole.values
                    .map((role) => DropdownMenuItem(value: role, child: Text(role.name.toUpperCase())))
                    .toList(),
                onChanged: (v) => setState(() => _selectedRole = v ?? UserRole.alumni),
              ),
              const SizedBox(height: 24),

              if (_errorMsg != null) ...[
                Text(_errorMsg!, style: const TextStyle(color: Colors.red), textAlign: TextAlign.center),
                const SizedBox(height: 12),
              ],

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
                onPressed: _isLoading ? null : _register,
                child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('Create Account', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}