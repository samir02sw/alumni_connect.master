// lib/routes/role_router.dart
import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

// Importing your actual pages based on your login_page imports
import '../pages/alumni/alumni_event_page.dart';
import '../pages/ssd_pages/ssd_admin_page.dart';
import '../pages/department/department_page.dart';
import '../pages/auth/role_selection_page.dart';

/// Returns the appropriate dashboard widget for a given [UserRole].
Widget getDashboardForRole(UserRole role) {
  switch (role) {
    case UserRole.alumni:
      return const AlumniEventPage();
    case UserRole.ssd: // Updated from ssdCoordinator
      return const SsdAdminPage();
    case UserRole.dept: // Updated from departmentCoordinator
      return const DepartmentPage();

  }
}

/// The AuthWrapper acts as the root of your application.
/// It listens to the Firebase Auth state and routes the user automatically.
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<UserModel?>(
      stream: AuthService.instance.userStream,
      builder: (context, snapshot) {
        // 1. While waiting for Firebase to check the login state
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        // 2. If an error occurs (e.g., no internet)
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: Text('Error: ${snapshot.error}'),
            ),
          );
        }

        // 3. If a user IS logged in, send them to their specific dashboard
        if (snapshot.hasData && snapshot.data != null) {
          return getDashboardForRole(snapshot.data!.role);
        }

        // 4. If NO user is logged in, show the Role Selection / Login flow
        return const RoleSelectionPage();
      },
    );
  }
}