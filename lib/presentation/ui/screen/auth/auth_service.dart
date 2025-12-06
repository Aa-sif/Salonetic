// lib/presentation/auth/auth_service.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_preferences.dart';
import 'auth_role.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// Sign in using Firebase Auth and persist role in Firestore + SharedPreferences.
  /// Returns the Firebase User on success.
  Future<User?> signIn({
    required String email,
    required String password,
    required AuthRole role,
  }) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = cred.user;
    if (user != null) {
      // write role & email into Firestore users collection (merge to not overwrite other fields)
      await _db.collection('users').doc(user.uid).set({
        'email': user.email,
        'role': role.name,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      // persist locally
      await AuthPreferences.saveLogin(
        uid: user.uid,
        email: user.email ?? email,
        role: role.name,
      );
    }

    return user;
  }

  /// Sign up (optional). If you use sign-up, call this to also set the role.
  Future<User?> signUp({
    required String email,
    required String password,
    required AuthRole role,
  }) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final user = cred.user;
    if (user != null) {
      await _db.collection('users').doc(user.uid).set({
        'email': user.email,
        'role': role.name,
        'createdAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      await AuthPreferences.saveLogin(
        uid: user.uid,
        email: user.email ?? email,
        role: role.name,
      );
    }
    return user;
  }

  /// Sign out: clears local prefs and signs out from Firebase Auth.
  Future<void> signOut() async {
    await AuthPreferences.clear();
    await _auth.signOut();
  }

  /// Optional: fetch the user's current role from Firestore (fresh)
  Future<String?> fetchRoleFromServer(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (doc.exists) return doc.data()?['role'] as String?;
    return null;
  }
}
