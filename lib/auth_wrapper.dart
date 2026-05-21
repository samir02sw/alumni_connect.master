// lib/auth_wrapper.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/auth_service.dart';
import 'pages/auth/welcome.dart';
import 'pages/alumni/alumni_event_page.dart';
import 'pages/ssd_pages/ssd_admin_page.dart';
import 'pages/department/department_page.dart';
import 'models/user.dart';

/// Root widget that decides which UI portal to display based on the
/// authenticated user's role. It listens to `AuthService.userStream` – a
/// stream that emits a fresh `UserModel?` whenever the Firebase Auth state
/// changes (sign‑in, sign‑out, token refresh).
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Using StreamBuilder gives us realtime reaction to auth changes.
    return StreamBuilder<UserModel?>(
      stream: AuthService.instance.userStream,
      builder: (context, snapshot) {
        // While waiting for the first event, show a loading indicator.
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final user = snapshot.data;
        if (user == null) {
          // No user – show the welcome / login page.
          return const WelcomePage();
        }

        // Role‑based routing – each portal is a separate page.
        if (user.isAlumni) {
          return const AlumniEventPage();
        } else if (user.isSSD) {
          return const SsdAdminPage();
        } else if (user.isDept) {
          return const DepartmentPage();
        }
        // Fallback – shouldn't happen if roles are exhaustive.
        return const Scaffold(
          body: Center(child: Text('Unknown role')), 
        );
      },
    );
  }
}
