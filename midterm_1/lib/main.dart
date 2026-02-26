import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Page Demo',
      theme: ThemeData(primarySwatch: Colors.teal, useMaterial3: true),
      home: const HomePage(),
    );
  }
}

/// หน้า 1 - เมนูเล็กลง อยู่แถวเดียว
/// หน้า 1 - เมนูพอดี ๆ อยู่แถวเดียว
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {"title": "คำนวณ BMI", "icon": Icons.calculate, "page": const BmiPage()},
      {
        "title": "ข้อมูลส่วนตัว",
        "icon": Icons.person,
        "page": const ProfilePage(),
      },
      /*{
        "title": "หน้าว่าง",
        "icon": Icons.insert_drive_file,
        "page": const EmptyPage(),
      },*/
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Menu'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly, // กระจายเท่ากัน
          children:
              menuItems.map((item) {
                return GestureDetector(
                  onTap:
                      () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => item["page"] as Widget,
                        ),
                      ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(100), // ขนาดพอดี
                          child: Icon(
                            item["icon"] as IconData,
                            size: 70, // ใหญ่พอเหมาะ
                            color: Colors.teal,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item["title"] as String,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
        ),
      ),
    );
  }
}

/// หน้า 2 - คำนวณ BMI
class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  String result = "";

  void calculateBmi() {
    final h = double.tryParse(heightController.text);
    final w = double.tryParse(weightController.text);
    if (h == null || w == null || h <= 0) {
      setState(() => result = "กรุณากรอกข้อมูลให้ถูกต้อง");
      return;
    }
    final bmi = w / ((h / 100) * (h / 100));
    setState(() => result = "ค่า BMI ของคุณคือ ${bmi.toStringAsFixed(2)}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณ BMI')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "ส่วนสูง (cm)",
                prefixIcon: Icon(Icons.height),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "น้ำหนัก (kg)",
                prefixIcon: Icon(Icons.monitor_weight),
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: calculateBmi,
              icon: const Icon(Icons.calculate),
              label: const Text("คำนวณ"),
            ),
            const SizedBox(height: 20),
            Text(result, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ข้อมูลส่วนตัว')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            elevation: 6,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // รูปโปรไฟล์ใหญ่ขึ้น
                      const CircleAvatar(
                        radius: 60,
                        backgroundImage: AssetImage(
                          'assets/images/profile.jpg',
                        ),
                      ),
                      const SizedBox(width: 20),
                      // ชื่อ + ตำแหน่ง
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              "สมชาย ใจดี",
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Developer",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  // ข้อมูลอื่น ๆ
                  Column(
                    children: const [
                      ProfileInfoRow(
                        icon: Icons.cake,
                        label: "อายุ",
                        value: "20 ปี",
                      ),
                      Divider(),
                      ProfileInfoRow(
                        icon: Icons.phone,
                        label: "เบอร์โทร",
                        value: "081-234-5678",
                      ),
                      Divider(),
                      ProfileInfoRow(
                        icon: Icons.email,
                        label: "อีเมล",
                        value: "somchai@email.com",
                      ),
                      Divider(),
                      ProfileInfoRow(
                        icon: Icons.location_on,
                        label: "ที่อยู่",
                        value: "กรุงเทพมหานคร",
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileInfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ProfileInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.teal),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        Text(value, style: const TextStyle(fontSize: 16, color: Colors.grey)),
      ],
    );
  }
}

/// หน้า 4 - ว่าง
/*class EmptyPage extends StatelessWidget {
  const EmptyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('หน้าว่าง')),
      body: const Center(
        child: Icon(Icons.hourglass_empty, size: 80, color: Colors.grey),
      ),
    );
  }
}*/
