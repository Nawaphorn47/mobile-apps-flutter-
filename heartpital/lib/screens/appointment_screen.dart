import 'package:flutter/material.dart';

class AppointmentScreen extends StatelessWidget {
  const AppointmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data for appointments
    final List<Map<String, dynamic>> appointments = [
      {'time': '10:00 - 11:00', 'title': 'ตรวจสุขภาพประจำปี', 'patient': 'คุณสมศรี มีสุข', 'color': Colors.blue},
      {'time': '11:30 - 12:30', 'title': 'ทำกายภาพบำบัด', 'patient': 'คุณสมนะ จอคค', 'color': Colors.green},
      {'time': '14:00 - 15:00', 'title': 'ติดตามผลการรักษา', 'patient': 'คุณวิชัย รักสงบ', 'color': Colors.orange},
      {'time': '16:00 - 17:00', 'title': 'พังการฉุกเฉิน', 'patient': 'คุณสมหวัง ตั้งใจ', 'color': Colors.red},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ตารางนัดหมาย', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      body: Column(
        children: [
          // Date selector
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: () {},
                ),
                const Text(
                  'วันนี้, 15 มี.ค. 2024',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.arrow_forward_ios),
                  onPressed: () {},
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: appointments.length,
              itemBuilder: (context, index) {
                final appt = appointments[index];
                return _buildAppointmentItem(
                  time: appt['time'],
                  title: appt['title'],
                  patient: appt['patient'],
                  color: appt['color'],
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Logic to add a new appointment
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildAppointmentItem({required String time, required String title, required String patient, required Color color}) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Container(
              width: 5,
              height: 80,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    time,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.person, size: 16),
                      const SizedBox(width: 4),
                      Text(patient),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}