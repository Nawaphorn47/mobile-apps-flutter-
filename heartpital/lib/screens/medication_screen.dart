import 'package:flutter/material.dart';

class MedicationScreen extends StatelessWidget {
  final String patientName;
  final String patientHN;
  final String patientAN;

  const MedicationScreen({
    super.key,
    required this.patientName,
    required this.patientHN,
    required this.patientAN,
  });

  @override
  Widget build(BuildContext context) {
    // Dummy data for medication schedule
    final List<Map<String, dynamic>> medications = [
      {'time': '08:00 น.', 'name': 'ยาแอนไพริน 81 มก.', 'status': 'รอให้ยา'},
      {'time': '12:00 น.', 'name': 'พาราเซตามอล 500 มก.', 'status': 'รอให้ยา'},
      {'time': '18:00 น.', 'name': 'ยาปฏิชีวนะ', 'status': 'ให้แล้วเมื่อ 18:05 น.', 'isDone': true},
      {'time': '22:00 น.', 'name': 'ยานอนหลับ', 'status': 'รอให้ยา'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ตารางยา', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          _buildPatientHeader(),
          Expanded(
            child: ListView.builder(
              itemCount: medications.length,
              itemBuilder: (context, index) {
                final med = medications[index];
                return _buildMedicationItem(
                  time: med['time'],
                  name: med['name'],
                  status: med['status'],
                  isDone: med['isDone'] ?? false,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientHeader() {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ผู้ป่วย: $patientName',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.person),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('HN: $patientHN'),
                  Text('AN: $patientAN'),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMedicationItem({required String time, required String name, required String status, bool isDone = false}) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: isDone
            ? const Icon(Icons.check_circle, color: Colors.green)
            : const Icon(Icons.access_time),
        title: Text(time),
        subtitle: Text(name),
        trailing: Text(
          status,
          style: TextStyle(
            color: isDone ? Colors.green : Colors.blue,
            fontWeight: FontWeight.bold,
          ),
        ),
        onTap: () {
          // TODO: Logic to mark as given or show more details
        },
      ),
    );
  }
}