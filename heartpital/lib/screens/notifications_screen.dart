import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for notifications
    final List<Map<String, dynamic>> notifications = [
      {'title': 'การให้ยา - ด่วน', 'message': 'ผู้ป่วย สมชาย ใจดี (ห้อง 302) ถึงเวลาให้ยาแล้ว', 'color': Colors.red},
      {'title': 'อาการเปลี่ยนแปลง', 'message': 'ผู้ป่วย สมหญิง มีศรี (ห้อง 105) มีอัตราการเต้นของหัวใจผิดปกติ', 'color': Colors.orange},
      {'title': 'นัดหมายใกล้เข้ามา', 'message': 'นัดหมายตรวจสุขภาพกับคุณหมอวิชัย เวลา 14:00 น.', 'color': Colors.blue},
      {'title': 'ผลตรวจออกแล้ว', 'message': 'ผลตรวจเลือดของผู้ป่วย สมศักดิ์ สามารถดูได้แล้ว', 'color': Colors.green},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('การแจ้งเตือน', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notif = notifications[index];
                return _buildNotificationItem(
                  title: notif['title'],
                  message: notif['message'],
                  color: notif['color'],
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                // TODO: Logic to mark all as read
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[200],
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text('ทำเครื่องหมายว่าอ่านแล้วทั้งหมด'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationItem({required String title, required String message, required Color color}) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(Icons.info, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(message),
        trailing: const Icon(Icons.more_vert),
        onTap: () {
          // TODO: Show more details
        },
      ),
    );
  }
}