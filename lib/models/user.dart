// lib/models/user.dart
import 'package:cloud_firestore/cloud_firestore.dart';

enum UserRole { alumni, ssd, dept } // Shortened to match your logic

extension UserRoleExtension on UserRole {
  String get name {
    switch (this) {
      case UserRole.alumni:
        return 'alumni';
      case UserRole.ssd:
        return 'ssd';
      case UserRole.dept:
        return 'dept';
    }
  }

  static UserRole fromString(String role) {
    switch (role) {
      case 'alumni':
        return UserRole.alumni;
      case 'ssd':
        return UserRole.ssd;
      case 'dept':
        return UserRole.dept;
      default:
        return UserRole.alumni; // Default safety
    }
  }
}

class UserModel {
  final String uid;
  final String email;
  final String displayName;
  final String? photoUrl;
  final String? sapId; // Added this from your screenshot
  final UserRole role;

  UserModel({
    required this.uid,
    required this.email,
    required this.displayName,
    this.photoUrl,
    this.sapId,
    required this.role,
  });

  factory UserModel.fromMap(String uid, Map<String, dynamic> data) {
    return UserModel(
      uid: uid,
      email: data['email']?.toString() ?? '',
      displayName: data['name']?.toString() ?? (data['displayName']?.toString() ?? ''),
      photoUrl: data['photoUrl']?.toString(),
      sapId: data['sap id']?.toString(), // Maps to "sap id" in your screenshot
      role: UserRoleExtension.fromString(data['role']?.toString() ?? 'alumni'),
    );
  }

  factory UserModel.fromSnapshot(DocumentSnapshot snap) {
    return UserModel.fromMap(snap.id, snap.data() as Map<String, dynamic>);
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': displayName, // Changed to "name" to match your Firestore screenshot
      if (photoUrl != null) 'photoUrl': photoUrl,
      if (sapId != null) 'sap id': sapId,
      'role': role.name,
    };
  }

  bool get isAlumni => role == UserRole.alumni;
  bool get isSSD => role == UserRole.ssd;
  bool get isDept => role == UserRole.dept;
}