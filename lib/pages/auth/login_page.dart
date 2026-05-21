// lib/pages/auth/login_page.dart
import 'package:flutter/material.dart';
import '../../services/auth_service.dart';
import '../../models/user.dart';
import '../alumni/alumni_event_page.dart';
import '../department/department_page.dart';
import '../ssd_pages/ssd_admin_page.dart';
import 'forgot_password_page.dart';
import 'register_page.dart';
import 'role_selection_page.dart';
import 'ssd_register_page.dart';
import 'department_register_page.dart';

class LoginPage extends StatefulWidget {
  final String title;
  const LoginPage({super.key, this.title = 'Welcome Back'});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _identifierCtrl = TextEditingController(); // Added controller
  final _passwordCtrl = TextEditingController(); // Added controller
  bool _isPasswordObscured = true;
  bool _isLoading = false; // Added loading state
  String? _errorMessage; // Added error state

  void _showForgotPasswordDialog(BuildContext context) {
    final emailCtrl = TextEditingController(text: _identifierCtrl.text.contains('@') ? _identifierCtrl.text : '');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Password'),
        content: TextField(
          controller: emailCtrl,
          decoration: const InputDecoration(labelText: 'Enter your email'),
          keyboardType: TextInputType.emailAddress,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              final email = emailCtrl.text.trim();
              if (email.isNotEmpty) {
                Navigator.pop(context);
                try {
                  await AuthService.instance.sendPasswordReset(email);
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Password reset email sent!'), backgroundColor: Colors.green),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error: ${e.toString()}'), backgroundColor: Colors.red),
                    );
                  }
                }
              }
            },
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      UserModel? user = await AuthService.instance.signIn(
        identifier: _identifierCtrl.text.trim(),
        password: _passwordCtrl.text,
      );

      if (user != null && mounted) {
        // STRICT ROLE VALIDATION: Check if user's role matches the expected role for this login page
        UserRole expectedRole;
        if (widget.title == 'Alumni Login') {
          expectedRole = UserRole.alumni;
        } else if (widget.title == 'SSD Admin Login') {
          expectedRole = UserRole.ssd;
        } else if (widget.title == 'Department Login') {
          expectedRole = UserRole.dept;
        } else {
          expectedRole = UserRole.alumni; // Default fallback
        }

        if (user.role != expectedRole) {
          // Role mismatch - sign out and deny access
          await AuthService.instance.signOut();
          setState(() {
            _errorMessage = 'Access Denied: Please use the correct portal for your role.';
          });
          return;
        }

        // Role matches - proceed with routing
        Widget targetPage;
        if (user.isAlumni) {
          targetPage = const AlumniEventPage();
        } else if (user.isSSD) {
          targetPage = const SsdAdminPage();
        } else {
          targetPage = const DepartmentPage();
        }

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => targetPage),
        );
      }
    } catch (e) {
      setState(() => _errorMessage = e.toString());
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  void dispose() {
    _identifierCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final subTitle = widget.title == 'Alumni Login'
        ? 'Enter your credentials to access the alumni portal.'
        : widget.title == 'SSD Admin Login'
        ? 'Enter your credentials to access the SSD portal.'
        : 'Enter your credentials to access the department portal.';

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.iconTheme.color),
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const RoleSelectionPage()),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 20),
                        Hero(
                          tag: 'app_logo',
                          child: Align(
                            alignment: Alignment.center,
                            child: Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: theme.colorScheme.primary.withOpacity(0.15),
                                    blurRadius: 40,
                                    spreadRadius: 10,
                                  ),
                                ],
                              ),
                              child: Image.asset('assets/images/logo.png', height: 80, fit: BoxFit.contain),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          widget.title,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          subTitle,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.textTheme.bodyLarge?.color?.withOpacity(0.7),
                          ),
                        ),
                        const SizedBox(height: 40),

                        // Error Message Display
                        if (_errorMessage != null) ...[
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                            child: Text(_errorMessage!, style: const TextStyle(color: Colors.red), textAlign: TextAlign.center),
                          ),
                          const SizedBox(height: 16),
                        ],

                        Text('Roll Number/Email', style: TextStyle(fontWeight: FontWeight.bold, color: theme.textTheme.bodyLarge?.color)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _identifierCtrl, // Hooked up controller
                          style: TextStyle(color: theme.textTheme.bodyLarge?.color),
                          decoration: InputDecoration(
                            hintText: '201X-ARID-XXXX or email@example.com',
                            prefixIcon: Icon(Icons.person_outline, color: theme.iconTheme.color?.withOpacity(0.5)),
                            filled: true,
                            fillColor: isDark ? const Color(0xFF161B22) : const Color(0xFFF5F5F5),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16.0), borderSide: BorderSide.none),
                          ),
                          validator: (value) => (value == null || value.isEmpty) ? 'Please enter your roll number or email' : null,
                        ),
                        const SizedBox(height: 20),
                        Text('Password', style: TextStyle(fontWeight: FontWeight.bold, color: theme.textTheme.bodyLarge?.color)),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _passwordCtrl, // Hooked up controller
                          obscureText: _isPasswordObscured,
                          style: TextStyle(color: theme.textTheme.bodyLarge?.color),
                          decoration: InputDecoration(
                            hintText: 'Enter your password',
                            prefixIcon: Icon(Icons.lock_outline, color: theme.iconTheme.color?.withOpacity(0.5)),
                            suffixIcon: IconButton(
                              icon: Icon(_isPasswordObscured ? Icons.visibility_off : Icons.visibility, color: theme.iconTheme.color?.withOpacity(0.5)),
                              onPressed: () => setState(() => _isPasswordObscured = !_isPasswordObscured),
                            ),
                            filled: true,
                            fillColor: isDark ? const Color(0xFF161B22) : const Color(0xFFF5F5F5),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16.0), borderSide: BorderSide.none),
                          ),
                          validator: (value) => (value == null || value.isEmpty) ? 'Please enter your password' : null,
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {
                              if (widget.title == 'Alumni Login') {
                                Navigator.push(context, MaterialPageRoute(builder: (context) => const ForgotPasswordPage()));
                              } else {
                                _showForgotPasswordDialog(context);
                              }
                            },
                            child: Text('Forgot Password?', style: TextStyle(color: theme.colorScheme.secondary, fontWeight: FontWeight.bold)),
                          ),
                        ),
                        const SizedBox(height: 32),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.colorScheme.primary,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: _isLoading ? null : _handleLogin, // Trigger Firebase Auth
                          child: _isLoading
                              ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                              : const Text('Log In', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account?", style: TextStyle(color: theme.textTheme.bodyMedium?.color)),
                    TextButton(
                      onPressed: () {
                        Widget page = const RegisterPage();
                        if (widget.title == 'SSD Admin Login') {
                          page = const SsdRegisterPage();
                        } else if (widget.title == 'Department Login') {
                          page = const DepartmentRegisterPage();
                        }
                        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
                      },
                      child: Text('Register', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}