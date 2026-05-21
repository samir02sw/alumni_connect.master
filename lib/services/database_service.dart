// lib/services/database_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user.dart';

class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Creates a new transcript request for the given alumni user.
  Future<DocumentReference> createTranscriptRequest({
    required String alumniId,
    required Map<String, dynamic> data,
  }) async {
    final requestData = {
      'alumniId': alumniId,
      'createdAt': FieldValue.serverTimestamp(),
      ...data,
    };
    return await _db.collection('transcript_requests').add(requestData);
  }

  /// Creates a new event application for the given alumni user.
  Future<DocumentReference> createEventApplication({
    required String alumniId,
    required Map<String, dynamic> data,
  }) async {
    final appData = {
      'alumniId': alumniId,
      'createdAt': FieldValue.serverTimestamp(),
      ...data,
    };
    return await _db.collection('event_applications').add(appData);
  }

  /// Stream of transcript requests visible to the provided user based on role.
  Stream<QuerySnapshot> transcriptRequestsStream(UserModel user) {
    if (user.isSSD) {
      // SSD Coordinator sees all requests
      return _db.collection('transcript_requests').snapshots();
    } else if (user.isAlumni) {
      // Alumni sees only their own requests
      return _db
          .collection('transcript_requests')
          .where('alumniId', isEqualTo: user.uid)
          .snapshots();
    }
    // Department Coordinators should not have access; return empty stream.
    return const Stream.empty();
  }

  /// Stream of event applications visible to the provided user based on role.
  Stream<QuerySnapshot> eventApplicationsStream(UserModel user) {
    if (user.isDept) {
      return _db.collection('event_applications').snapshots();
    } else if (user.isAlumni) {
      return _db
          .collection('event_applications')
          .where('alumniId', isEqualTo: user.uid)
          .snapshots();
    }
    // SSD Coordinators should not see event applications.
    return const Stream.empty();
  }

  /// Creates a new event (Event, Lecture, Function).
  Future<DocumentReference> createEvent(Map<String, dynamic> data) async {
    final eventData = {
      'createdAt': FieldValue.serverTimestamp(),
      ...data,
    };
    return await _db.collection('events').add(eventData);
  }

  /// Stream of events visible to the user.
  Stream<QuerySnapshot> eventsStream(UserModel user) {
    if (user.isAlumni || user.isDept) {
      // Both Alumni and Dept Coordinators can see all events
      return _db.collection('events').orderBy('createdAt', descending: true).snapshots();
    }
    // SSD Coordinators don't need to see events.
    return const Stream.empty();
  }

  /// Stream of all alumni users for admin dashboards.
  Stream<QuerySnapshot> alumniUsersStream() {
    return _db.collection('users').where('role', isEqualTo: 'alumni').snapshots();
  }

  /// Stream of all transcript requests for SSD admin.
  Stream<QuerySnapshot> allTranscriptRequestsStream() {
    return _db.collection('transcript_requests').orderBy('createdAt', descending: true).snapshots();
  }

  /// Stream of all event applications for SSD admin.
  Stream<QuerySnapshot> allEventApplicationsStream() {
    return _db.collection('event_applications').orderBy('createdAt', descending: true).snapshots();
  }

  /// Register an alumni user for an event.
  Future<void> registerForEvent({
    required String eventId,
    required String userId,
    required String graduationYear,
  }) async {
    await _db
        .collection('events')
        .doc(eventId)
        .collection('registrations')
        .doc(userId)
        .set({
      'userId': userId,
      'graduationYear': graduationYear,
    });
  }

  /// Check if a user is registered for a specific event.
  Stream<DocumentSnapshot> isUserRegisteredForEvent(String eventId, String userId) {
    return _db
        .collection('events')
        .doc(eventId)
        .collection('registrations')
        .doc(userId)
        .snapshots();
  }

  /// Get all registrations for a specific event.
  Stream<QuerySnapshot> eventRegistrationsStream(String eventId) {
    return _db
        .collection('events')
        .doc(eventId)
        .collection('registrations')
        .snapshots();
  }
}
