import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String uid;
  final String email;
  String name;
  String? phone;
  DateTime? birthday;

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    this.phone,
    this.birthday,
  });

  /// แปลงข้อมูลจาก Firestore (Map) มาเป็น Object (UserModel)
  factory UserModel.fromFirestore(DocumentSnapshot<Map<String, dynamic>> snapshot) {
    final data = snapshot.data()!;
    return UserModel(
      uid: snapshot.id,
      email: data['email'] ?? '',
      name: data['name'] ?? '',
      phone: data['phone'], // อาจจะเป็น null
      // แปลง Timestamp ของ Firestore กลับมาเป็น DateTime
      birthday: (data['birthday'] as Timestamp?)?.toDate(),
    );
  }

  /// แปลงข้อมูลจาก Object (UserModel) ไปเป็น Map เพื่อบันทึกลง Firestore
  Map<String, dynamic> toFirestore() {
    return {
      
      'name': name,
      'phone': phone,
      'birthday': birthday, // Firestore จะแปลงเป็น Timestamp อัตโนมัติ
    };
  }
}