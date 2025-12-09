import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'auth_preferences.dart';
import 'auth_role.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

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
      await _db.collection('users').doc(user.uid).set({
        'email': user.email,
        'role': role.name,
        'updatedAt': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));

      await AuthPreferences.saveLogin(
        uid: user.uid,
        email: user.email ?? email,
        role: role.name,
      );
    }

    return user;
  }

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

  Future<void> signOut() async {
    await AuthPreferences.clear();
    await _auth.signOut();
  }

  Future<String?> fetchRoleFromServer(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (doc.exists) return doc.data()?['role'] as String?;
    return null;
  }
}
