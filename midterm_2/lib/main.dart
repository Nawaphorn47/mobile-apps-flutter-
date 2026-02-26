import 'package:flutter/material.dart';

void main() {
  runApp(const CaloriesCalcApp());
}

class CaloriesCalcApp extends StatelessWidget {
  const CaloriesCalcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calories Calculator',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

//----------------หน้าแรก----------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calories น่ารู้')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                'assets/images/calories_image.png',
                width: 250,
                height: 250,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              const Text(
                'คำนวณแคลอรี่ง่ายๆ แค่ปลายนิ้ว!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.pink,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'เครื่องมือที่จะช่วยให้คุณวางแผนโภชนาการได้ดียิ่งขึ้น',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 250,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CalculationPage(),// นำทางไปยังหน้า CalculationPage
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('คำนวณแคลอรี่'),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: 250,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DeveloperPage(), // นำทางไปยังหน้า DeveloperPage
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink.shade50,
                    foregroundColor: Colors.pink,
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: const BorderSide(color: Colors.pink),
                    ),
                  ),
                  child: const Text('เกี่ยวกับผู้พัฒนา'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//----------------หน้าคำนวณแคลอรี่----------------
class CalculationPage extends StatefulWidget {
  const CalculationPage({super.key});

  @override
  State<CalculationPage> createState() => _CalculationPageState();
}

class _CalculationPageState extends State<CalculationPage> {
  // สร้าง GlobalKey เพื่ออ้างอิงและควบคุมสถานะของ Form
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _proteinController = TextEditingController();
  final TextEditingController _fatController = TextEditingController();
  final TextEditingController _carbsController = TextEditingController();
  final TextEditingController _servingsController = TextEditingController(
    text: '1',
  );

  void _calculateCalories() {
    // ตรวจสอบความถูกต้องของ Form ทั้งหมด
    // ถ้าข้อมูลถูกต้องทั้งหมด (_formKey.currentState!.validate() เป็น true)
    if (_formKey.currentState!.validate()) {
      // ใช้ double.parse() ได้อย่างปลอดภัย เพราะผ่านการตรวจสอบมาแล้ว
      final double protein = double.parse(_proteinController.text);
      final double fat = double.parse(_fatController.text);
      final double carbs = double.parse(_carbsController.text);
      final double servings = double.parse(_servingsController.text);

      final double caloriesPerServing = (carbs * 4) + (protein * 4) + (fat * 9);
      final double totalCalories = caloriesPerServing * servings;

      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('ผลการคำนวณ'),
            content: Text(
              'ค่าพลังงานรวมที่ได้รับ $servings หน่วยบริโภค เท่ากับ ${totalCalories.toStringAsFixed(2)} แคลอรี่',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('ปิด'),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calories Calculation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        // ห่อ Column ด้วย Form Widget เพื่อใช้การจัดการ Form และ Validation
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              const Icon(Icons.calculate, size: 80, color: Colors.pink),
              const Text(
                'Kcal',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              // ใช้ TextFormField แทน TextField
              TextFormField(
                controller: _proteinController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'น้ำหนักโปรตีน (กรัม)',
                  border: OutlineInputBorder(),
                ),
                // เพิ่ม validator เพื่อตรวจสอบข้อมูล
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกน้ำหนักโปรตีน';
                  }
                  if (double.tryParse(value) == null) {
                    return 'กรุณากรอกเฉพาะตัวเลข';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _fatController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'น้ำหนักไขมัน (กรัม)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกน้ำหนักไขมัน';
                  }
                  if (double.tryParse(value) == null) {
                    return 'กรุณากรอกเฉพาะตัวเลข';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _carbsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'น้ำหนักคาร์โบไฮเดรต (กรัม)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกน้ำหนักคาร์โบไฮเดรต';
                  }
                  if (double.tryParse(value) == null) {
                    return 'กรุณากรอกเฉพาะตัวเลข';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _servingsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'จำนวนที่บริโภค (หน่วย)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกจำนวนที่บริโภค';
                  }
                  if (double.tryParse(value) == null) {
                    return 'กรุณากรอกเฉพาะตัวเลข';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _calculateCalories,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: const Text('คำนวณ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//----------------หน้าProfile----------------
class DeveloperPage extends StatelessWidget {
  const DeveloperPage({super.key});

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.pink.shade400, size: 30),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.grey.shade600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(fontSize: 16, color: Colors.grey.shade800),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Developer')),
      body: Container(
        color: Colors.pink.shade50,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: Column(
                  children: <Widget>[
                    const CircleAvatar(
                      radius: 60,
                      backgroundImage: AssetImage('assets/developer_photo.jpg'),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'ชื่อจริง นามสกุลจริง',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'นักศึกษา',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const Divider(indent: 20, endIndent: 20),
                    _buildInfoTile(
                      icon: Icons.perm_identity,
                      title: 'รหัสนิสิต',
                      subtitle: '12345678',
                    ),
                    const Divider(indent: 20, endIndent: 20),
                    _buildInfoTile(
                      icon: Icons.phone_android,
                      title: 'เบอร์โทรศัพท์',
                      subtitle: '081-234-5678',
                    ),
                    const Divider(indent: 20, endIndent: 20),
                    _buildInfoTile(
                      icon: Icons.email_outlined,
                      title: 'Email',
                      subtitle: 'your.email@example.com',
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}