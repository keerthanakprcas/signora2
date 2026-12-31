import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  FirestoreService._();
  static final FirestoreService instance = FirestoreService._();

  FirebaseFirestore get _db => FirebaseFirestore.instance;

  Future<void> saveUserProfile({
    required String uid,
    required String name,
    required String email,
  }) async {
    await _db.collection('users').doc(uid).set({
      'name': name,
      'email': email,
      'updatedAt': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));
  }

  Future<void> saveBookmark({
    required String uid,
    required String bookmarkId,
    required String title,
    required String subtitle,
    required String category,
  }) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('bookmarks')
        .doc(bookmarkId)
        .set({
      'title': title,
      'subtitle': subtitle,
      'category': category,
      'savedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> removeBookmark({
    required String uid,
    required String bookmarkId,
  }) async {
    await _db
        .collection('users')
        .doc(uid)
        .collection('bookmarks')
        .doc(bookmarkId)
        .delete();
  }

  Future<void> saveQuizResult({
    required String uid,
    required int score,
    required int total,
  }) async {
    await _db.collection('users').doc(uid).collection('quiz_results').add({
      'score': score,
      'total': total,
      'completedAt': FieldValue.serverTimestamp(),
    });
  }
}
