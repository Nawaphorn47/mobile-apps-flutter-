import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'user_model.dart';

class AuthService {
  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  /// เข้าสู่ระบบด้วยอีเมลและรหัสผ่าน
  Future<User?> signInWithEmailAndPassword(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException {
      rethrow;
    }
  }

  /// สมัครสมาชิก (สร้างข้อมูลครั้งแรก)
  Future<User?> createUserWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = credential.user;
      if (user != null) {
        // สร้างข้อมูลเริ่มต้นใน Firestore โดยใช้ toFirestore() จาก Model
        // แต่เราจะส่งค่าพื้นฐานเข้าไปโดยตรง
        await _firestore.collection('users').doc(user.uid).set({
          'name': name,
          'email': email,
          'createdAt': FieldValue.serverTimestamp(),
          'phone': null, // ค่าเริ่มต้น
          'birthday': null, // ค่าเริ่มต้น
        });
      }
      return user;
    } on FirebaseAuthException {
      rethrow;
    }
  }
  
  /// ดึงข้อมูลโปรไฟล์ผู้ใช้ปัจจุบัน
  Future<UserModel?> getUserProfile() async {
    final user = _auth.currentUser;
    if (user == null) return null;

    try {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (doc.exists) {
        return UserModel.fromFirestore(doc as DocumentSnapshot<Map<String, dynamic>>);
      }
    } catch (e) {
      print('Error getting user profile: $e');
    }
    return null;
  }

  /// อัปเดตข้อมูลโปรไฟล์
  Future<void> updateUserProfile(UserModel userModel) async {
    try {
      // ใช้ toFirestore() จาก Model เพื่อแปลงเป็น Map ก่อนอัปเดต
      await _firestore.collection('users').doc(userModel.uid).update(userModel.toFirestore());
    } catch (e) {
      rethrow;
    }
  }

  /// ออกจากระบบ
  Future<void> signOut() async {
    await _auth.signOut();
  }
}