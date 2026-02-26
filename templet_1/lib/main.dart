//---------------- Custom Calculator + Profile App ----------------
import 'package:flutter/material.dart';

void main() {
  runApp(const CustomCalcApp());
}

class CustomCalcApp extends StatelessWidget {
  const CustomCalcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Custom Calculator',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

// ---------------- Home Page ----------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Custom App Title'),
        backgroundColor: const Color.fromARGB(255, 253, 233, 240),
        foregroundColor: Colors.black87,
        elevation: 1,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 160,
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                  image: const DecorationImage(
                    image: AssetImage('assets/images/sample_image.png'),
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Text(
                'แอปคำนวณง่ายๆ',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'ช่วยให้การคำนวณเป็นเรื่องง่ายสำหรับคุณ',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey.shade700),
              ),
              const SizedBox(height: 36),
              SizedBox(
                width: 250,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CalculationPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink.shade200,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  //width: 150,
                  child: const Text(
                    'ไปที่หน้าคำนวณ',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white, // ตัวอักษรขาวเด่นบนปุ่มชมพู
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: 250, //ความกว้างของปุ่ม
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ProfilePage()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: Colors.pink.shade300),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(
                    'เกี่ยวกับผู้พัฒนา',
                    style: TextStyle(fontSize: 16, color: Colors.pink.shade600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- Calculation Page ----------------
class CalculationPage extends StatefulWidget {
  const CalculationPage({super.key});

  @override
  State<CalculationPage> createState() => _CalculationPageState();
}

class _CalculationPageState extends State<CalculationPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _input1 = TextEditingController();
  final TextEditingController _input2 = TextEditingController();

  void _calculate() {
    if (_input1.text.isEmpty && _input2.text.isEmpty) {
      showDialog(
        context: context,
        builder:
            (context) => AlertDialog(
              title: const Text('แจ้งเตือน'),
              content: const Text('กรุณากรอกข้อมูลก่อนคำนวณ'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('ตกลง'),
                ),
              ],
            ),
      );
      return;
    }

    if (_formKey.currentState!.validate()) {
      final double value1 = double.parse(_input1.text);
      final double value2 = double.parse(_input2.text);
      final double result = value1 + value2;

      showDialog(
        context: context,
        builder:
            (context) => AlertDialog(
              title: const Text('ผลลัพธ์'),
              content: Text('ผลการคำนวณคือ: ${result.toStringAsFixed(2)}'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('ปิด'),
                ),
              ],
            ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คำนวณค่าต่าง ๆ')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(
                Icons.calculate_outlined,
                size: 100,
                color: Colors.pink,
              ),
              const SizedBox(height: 10),
              const Text(
                'เครื่องมือคำนวณ',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.pink,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'กรอกค่าต่าง ๆ แล้วกด "คำนวณ"',
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 30),
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _buildTextField(
                        controller: _input1,
                        label: 'ค่าที่ 1',
                        //icon: Icons.exposure_plus_1,
                      ),
                      const SizedBox(height: 16),
                      _buildTextField(
                        controller: _input2,
                        label: 'ค่าที่ 2',
                        //icon: Icons.exposure_plus_2,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: 150,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.check),
                  label: const Text('คำนวณ'),
                  onPressed: _calculate,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ✨ สร้าง widget สำหรับ TextField พร้อมตกแต่ง
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    //required IconData icon,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        //prefixIcon: Icon(icon, color: Colors.pink),
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.pink.shade50,
      ),
      validator: (value) {
        if (value == null || value.isEmpty || double.tryParse(value) == null) {
          return 'กรุณากรอกตัวเลข';
        }
        return null;
      },
    );
  }
}

// ---------------- Profile Page ----------------
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.pink.shade400),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ผู้พัฒนา')),
      body: Container(
        color: Colors.pink.shade50,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15.0),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: Column(
                  children: <Widget>[
                    const CircleAvatar(
                      radius: 80,
                      backgroundImage: AssetImage('assets/images/profile1.jpg'),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'ชื่อจริง นามสกุล',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'นักศึกษา',
                      style: TextStyle(color: Colors.grey.shade700),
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
                      title: 'เบอร์โทร',
                      subtitle: '081-234-5678',
                    ),
                    const Divider(indent: 20, endIndent: 20),
                    _buildInfoTile(
                      icon: Icons.email_outlined,
                      title: 'Email',
                      subtitle: 'your@email.com',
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
