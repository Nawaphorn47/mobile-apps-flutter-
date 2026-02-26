import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PatientListDashboardScreen extends StatefulWidget {
  const PatientListDashboardScreen({super.key});

  @override
  State<PatientListDashboardScreen> createState() => _PatientListDashboardScreenState();
}

class _PatientListDashboardScreenState extends State<PatientListDashboardScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายชื่อผู้ป่วย', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        actions: [
          IconButton(
            icon: const Icon(Icons.add, color: Colors.blue),
            onPressed: () {
              // เรียกเมธอด _showAddPatientDialog() เมื่อกดปุ่ม
              _showAddPatientDialog(context);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'ค้นหาผู้ป่วย',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey[200],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.filter_list),
                const SizedBox(width: 8),
                const Icon(Icons.sort),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _firestore.collection('patients').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text('ไม่พบข้อมูลผู้ป่วย'));
                }

                final patients = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: patients.length,
                  itemBuilder: (context, index) {
                    final patientDoc = patients[index];
                    final patientData = patientDoc.data() as Map<String, dynamic>;
                    return _buildPatientListItem(
                      context,
                      patientDocId: patientDoc.id,
                      name: patientData['name'] ?? 'ไม่มีชื่อ',
                      detail: patientData['detail'] ?? '',
                      status: patientData['status'] ?? 'ปกติ',
                      isUrgent: patientData['isUrgent'] ?? false,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientListItem(BuildContext context, {required String patientDocId, required String name, required String detail, required String status, bool isUrgent = false}) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: isUrgent ? const BorderSide(color: Colors.red, width: 2) : BorderSide.none,
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.grey[300],
          child: const Icon(Icons.person, color: Colors.grey),
        ),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(detail),
        trailing: isUrgent
            ? const Chip(
                label: Text('เรื่องด่วน', style: TextStyle(color: Colors.white)),
                backgroundColor: Colors.red,
              )
            : Text(status),
        onTap: () {
          // TODO: Navigate to patient detail screen
        },
        onLongPress: () {
          _showDeleteConfirmationDialog(context, patientDocId, name);
        },
      ),
    );
  }

  void _showAddPatientDialog(BuildContext context) {
    final nameController = TextEditingController();
    final detailController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('เพิ่มผู้ป่วยใหม่'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'ชื่อ-นามสกุล'),
              ),
              TextField(
                controller: detailController,
                decoration: const InputDecoration(labelText: 'รายละเอียด'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('ยกเลิก'),
            ),
            ElevatedButton(
              onPressed: () async {
                final patientName = nameController.text;
                final patientDetail = detailController.text;
                if (patientName.isNotEmpty) {
                  try {
                    await _firestore.collection('patients').add({
                      'name': patientName,
                      'detail': patientDetail,
                      'status': 'ปกติ',
                      'isUrgent': false,
                      'createdAt': FieldValue.serverTimestamp(),
                    });
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('เพิ่มข้อมูลผู้ป่วยสำเร็จ')),
                      );
                      Navigator.of(context).pop();
                    }
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('เกิดข้อผิดพลาด: $e')),
                      );
                    }
                  }
                }
              },
              child: const Text('บันทึก'),
            ),
          ],
        );
      },
    );
  }

  void _showDeleteConfirmationDialog(BuildContext context, String patientDocId, String patientName) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('ยืนยันการลบ'),
          content: Text('คุณแน่ใจหรือไม่ที่จะลบผู้ป่วย "$patientName"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('ยกเลิก'),
            ),
            TextButton(
              onPressed: () async {
                try {
                  await _firestore.collection('patients').doc(patientDocId).delete();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('ลบข้อมูลผู้ป่วยสำเร็จ')),
                    );
                    Navigator.of(context).pop();
                  }
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('เกิดข้อผิดพลาดในการลบ: $e')),
                    );
                    Navigator.of(context).pop();
                  }
                }
              },
              child: const Text('ยืนยัน'),
            ),
          ],
        );
      },
    );
  }
}