import 'package:flutter/material.dart';

void main() {
  runApp(const ResistorCalcApp());
}

class ResistorCalcApp extends StatelessWidget {
  const ResistorCalcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Resistor Calculator',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Resistor for LED')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Image.asset(
                'assets/images/resistor_diagram.png',
                width: 250,
                height: 250,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              const Text(
                'คำนวณค่าตัวต้านทานสำหรับ LED',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'เครื่องมือสำหรับคำนวณค่า R และ Watt ที่เหมาะสม',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: 250,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const CalculationPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text('คำนวณ'),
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
                        builder: (context) => const DeveloperPage(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade50,
                    foregroundColor: Colors.blue,
                    minimumSize: const Size.fromHeight(50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: const BorderSide(color: Colors.blue),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.person_outline, size: 24),
                      SizedBox(width: 8),
                      Text('ผู้พัฒนา'),
                    ],
                  ),
                  //child: const Text('ผู้พํฒนา'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CalculationPage extends StatefulWidget {
  const CalculationPage({super.key});

  @override
  State<CalculationPage> createState() => _CalculationPageState();
}

class _CalculationPageState extends State<CalculationPage> {
  // GlobalKey สำหรับอ้างอิงสถานะของ Form
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _vsController = TextEditingController();
  final TextEditingController _vlController = TextEditingController();
  final TextEditingController _iController = TextEditingController();

  void _calculateResistor() {
    // ตรวจสอบว่า Form ถูกต้องตามกฎ validator ที่กำหนดไว้หรือไม่
    if (_formKey.currentState!.validate()) {
      // ใช้ double.parse() ได้อย่างปลอดภัย เพราะผ่านการตรวจสอบมาแล้ว
      final double vs = double.parse(_vsController.text);
      final double vl = double.parse(_vlController.text);
      final double i = double.parse(_iController.text);

      // ตรวจสอบค่า Vs และ Vl ก่อนคำนวณ
      if (vs <= vl) {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('ข้อผิดพลาด'),
              content: const Text('ค่าแรงดันแหล่งจ่ายไฟ (Vs) ต้องมากกว่าค่าแรงดัน LED (Vl)'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('ตกลง'),
                ),
              ],
            );
          },
        );
        return;
      }

      // ตรวจสอบค่ากระแส I
      if (i <= 0) {
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: const Text('ข้อผิดพลาด'),
              content: const Text('ค่ากระแส LED (I) ต้องมากกว่าศูนย์'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('ตกลง'),
                ),
              ],
            );
          },
        );
        return;
      }

      final double resistor = (vs - vl) / i;
      final double wattage = (vs - vl) * i; // แก้ไขสูตรคำนวณ Wattage เป็น P = V*I

      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text('ผลการคำนวณ'),
            content: Text(
              'ค่าความต้านทานที่ต้องการเท่ากับ ${resistor.toStringAsFixed(2)} โอห์ม และค่าวัตต์ที่ต้องการเท่ากับ ${wattage.toStringAsFixed(2)} วัตต์',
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
      appBar: AppBar(title: const Text('Resistor Calculation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        // ห่อ Column ด้วย Form Widget และกำหนด key
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              const Icon(Icons.calculate, size: 80, color: Colors.blue),
              const Text(
                'R = (Vs - Vl) / I',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              // ใช้ TextFormField และเพิ่ม validator
              TextFormField(
                controller: _vsController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'ค่าแรงดันแหล่งจ่ายไฟ (Vs) - โวลต์',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกค่าแรงดันแหล่งจ่ายไฟ';
                  }
                  if (double.tryParse(value) == null) {
                    return 'กรุณากรอกเฉพาะตัวเลข';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _vlController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'ค่าแรงดัน LED (Vl) - โวลต์',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกค่าแรงดัน LED';
                  }
                  if (double.tryParse(value) == null) {
                    return 'กรุณากรอกเฉพาะตัวเลข';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _iController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'ค่ากระแส LED (I) - แอมป์ (A)',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'กรุณากรอกค่ากระแส LED';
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
                  onPressed: _calculateResistor,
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

class DeveloperPage extends StatelessWidget {
  const DeveloperPage({super.key});

  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue.shade400, size: 30),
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
      appBar: AppBar(title: const Text('ผู้พัฒนา')),
      body: Container(
        color: Colors.blue.shade50,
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
                      backgroundImage: AssetImage(
                        'assets/developer_photo.jpg',
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'ชื่อจริง นามสกุลจริง',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'นักศึกษา',
                      style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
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