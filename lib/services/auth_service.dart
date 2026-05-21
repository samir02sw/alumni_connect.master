// lib/services/auth_service.dart
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user.dart';

class AuthService {
  // Singleton pattern
  AuthService._privateConstructor();
  static final AuthService instance = AuthService._privateConstructor();

  final fb_auth.FirebaseAuth _auth = fb_auth.FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Register a new user and create a Firestore document with the selected role.
  /// Added [sapId] to match your Firestore 'sap id' requirements.
  Future<UserModel?> register({
    required String email,
    required String password,
    required String displayName,
    required UserRole role,
    String? sapId,
  }) async {
    try {
      // 1. Create the Auth user in Firebase
      final cred = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final uid = cred.user!.uid;

      // 2. Build the Model
      final newUser = UserModel(
        uid: uid,
        email: email,
        role: role,
        displayName: displayName,
        sapId: sapId,
      );

      // 3. Save to Firestore using the model's toMap()
      // This ensures keys like 'sap id' and 'name' match your screenshot exactly.
      await _db.collection('users').doc(uid).set(newUser.toMap());

      return newUser;
    } catch (e) {
      print("Registration Error: $e");
      rethrow;
    }
  }

  /// Sign‑in with identifier (Email OR SAP ID) and password.
  Future<UserModel?> signIn({
    required String identifier,
    required String password,
  }) async {
    try {
      String emailToSignIn = identifier;

      // Logic: If the identifier doesn't have an '@', it's a Roll Number.
      // We look up the associated email in Firestore first.
      if (!identifier.contains('@')) {
        final query = await _db
            .collection('users')
            .where('sap id', isEqualTo: identifier)
            .limit(1)
            .get();

        if (query.docs.isEmpty) {
          throw fb_auth.FirebaseAuthException(
            code: 'user-not-found',
            message: 'No user found with this Roll Number.',
          );
        }
        emailToSignIn = query.docs.first.get('email');
      }

      // Proceed with standard Firebase Email/Password Auth
      final cred = await _auth.signInWithEmailAndPassword(
        email: emailToSignIn,
        password: password,
      );

      final snap = await _db.collection('users').doc(cred.user!.uid).get();
      if (!snap.exists) return null;
      return UserModel.fromSnapshot(snap);
    } catch (e) {
      rethrow;
    }
  }

  /// Sends a password‑reset email.
  Future<void> sendPasswordReset(String email) async {
    await _auth.sendPasswordResetEmail(email: email);
  }

  /// Sign‑out the current user.
  Future<void> signOut() async {
    await _auth.signOut();
  }

  /// Helper to get the currently signed‑in user model (if any).
  Future<UserModel?> currentUser() async {
    final fbUser = _auth.currentUser;
    if (fbUser == null) return null;
    final snap = await _db.collection('users').doc(fbUser.uid).get();
    if (!snap.exists) return null;
    return UserModel.fromSnapshot(snap);
  }

  /// Stream of the current authenticated user model.
  Stream<UserModel?> get userStream {
    return _auth.authStateChanges().asyncMap((fbUser) async {
      if (fbUser == null) return null;
      final snap = await _db.collection('users').doc(fbUser.uid).get();
      if (!snap.exists) return null;
      return UserModel.fromSnapshot(snap);
    });
  }
}