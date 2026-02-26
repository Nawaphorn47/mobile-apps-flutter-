//-------------- Hotel App + Info Page ----------------
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const HotelBookingApp());
}

class HotelBookingApp extends StatelessWidget {
  const HotelBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hotel Booking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        //fontFamily: 'Kanit',
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal.shade600),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

// ---------------- หน้าแรก ----------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // รูปโรงแรมด้านบน
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
            child: Image.asset(
              "assets/images/hotel.jpg",
              height: 250,
              width: 200,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 20),

          // ชื่อโรงแรม
          Text(
            "โรงแรมริมทะเล 🏖️",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.teal.shade700,
                ),
          ),
          const SizedBox(height: 10),
          const Text(
            "พักผ่อนในบรรยากาศสบาย ๆ ติดชายหาด",
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),

          const SizedBox(height: 40),

          // ปุ่มกด
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ปุ่มจองโรงแรม
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const BookingPage()),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          vertical: 18, horizontal: 60),
                      backgroundColor: Colors.teal.shade600,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      elevation: 6,
                    ),
                    icon: const Icon(Icons.calendar_month, size: 28),
                    label: const Text(
                      "จองโรงแรม",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ปุ่มดูข้อมูลโรงแรม
                  OutlinedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const HotelInfoPage()),
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          vertical: 18, horizontal: 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      side: BorderSide(color: Colors.teal.shade600, width: 2),
                      foregroundColor: Colors.teal.shade600,
                    ),
                    icon: const Icon(Icons.info_outline, size: 28),
                    label: const Text(
                      "ดูข้อมูลโรงแรม",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------- หน้า Booking ----------------
class BookingPage extends StatefulWidget {
  const BookingPage({super.key});
  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _checkInController = TextEditingController();
  final TextEditingController _checkOutController = TextEditingController();

  int _guests = 1;
  String? _roomType;

  DateTime? _checkInDate;
  DateTime? _checkOutDate;

  final DateFormat _formatter = DateFormat('dd/MM/yyyy');

  Future<void> _pickDate(BuildContext context, TextEditingController controller, bool isCheckIn) async {
    final DateTime initialDate = isCheckIn ? DateTime.now() : (_checkInDate ?? DateTime.now()).add(const Duration(days: 1));
    final DateTime firstDate = isCheckIn ? DateTime.now() : (_checkInDate ?? DateTime.now()).add(const Duration(days: 1));

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null) {
      setState(() {
        controller.text = _formatter.format(picked);
        if (isCheckIn) {
          _checkInDate = picked;
          if (_checkOutDate != null && !_checkOutDate!.isAfter(picked)) {
            _checkOutDate = null;
            _checkOutController.text = '';
          }
        } else {
          _checkOutDate = picked;
        }
      });
    }
  }

  int _calculateNights() {
    if (_checkInDate != null && _checkOutDate != null) {
      return _checkOutDate!.difference(_checkInDate!).inDays;
    }
    return 0;
  }

  double _roomPricePerNight() {
    switch (_roomType) {
      case 'Standard':
        return 1000;
      case 'Deluxe':
        return 2000;
      case 'Suite':
        return 3500;
      default:
        return 0;
    }
  }

  void _submitBooking() {
    if (_formKey.currentState!.validate()) {
      int nights = _calculateNights();

      if (nights <= 0) {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('ข้อผิดพลาด 🚫'),
            content: const Text('วันที่เช็คเอาท์ต้องมากกว่าวันที่เช็คอิน'),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text('ตกลง')),
            ],
          ),
        );
        return;
      }

      double totalPrice = nights * _roomPricePerNight();

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('ยืนยันการจอง ✅'),
          content: Text(
            'ชื่อผู้จอง: ${_nameController.text}\n'
            'เช็คอิน: ${_checkInController.text}\n'
            'เช็คเอาท์: ${_checkOutController.text}\n'
            'จำนวนคืน: $nights คืน\n'
            'จำนวนผู้เข้าพัก: $_guests\n'
            'ประเภทห้อง: $_roomType\n'
            'ราคารวม: ${totalPrice.toStringAsFixed(2)} บาท',
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('ตกลง')),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _checkInController.dispose();
    _checkOutController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('จองโรงแรม 🏨', style: TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'ชื่อผู้จอง',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) => value == null || value.isEmpty ? 'กรุณากรอกชื่อ' : null,
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _checkInController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: 'เช็คอิน',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        suffixIcon: const Icon(Icons.calendar_today),
                      ),
                      onTap: () => _pickDate(context, _checkInController, true),
                      validator: (value) => value == null || value.isEmpty ? 'เลือกวันที่' : null,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextFormField(
                      controller: _checkOutController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: 'เช็คเอาท์',
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        suffixIcon: const Icon(Icons.calendar_today),
                      ),
                      onTap: () => _pickDate(context, _checkOutController, false),
                      validator: (value) => value == null || value.isEmpty ? 'เลือกวันที่' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<int>(
                decoration: InputDecoration(
                  labelText: 'จำนวนผู้เข้าพัก',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.group),
                ),
                value: _guests,
                items: List.generate(10, (i) => i + 1)
                    .map((e) => DropdownMenuItem(value: e, child: Text('$e ท่าน')))
                    .toList(),
                onChanged: (value) => setState(() => _guests = value!),
              ),
              const SizedBox(height: 20),

              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: 'ประเภทห้องพัก',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.king_bed),
                ),
                value: _roomType,
                items: ['Standard', 'Deluxe', 'Suite']
                    .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                    .toList(),
                onChanged: (value) => setState(() => _roomType = value),
                validator: (value) => value == null ? 'กรุณาเลือกประเภทห้องพัก' : null,
              ),
              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: _submitBooking,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  elevation: 5,
                ),
                icon: const Icon(Icons.check_circle_outline),
                label: const Text("จองห้องพัก", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- หน้า Hotel Info ----------------
class HotelInfoPage extends StatelessWidget {
  const HotelInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ข้อมูลโรงแรม ℹ️", style: TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              "assets/images/hotel.jpg",
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),

          Text("โรงแรมริมทะเล สุดน่ารัก 🌊", style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text("โรงแรมสุดหรูติดชายหาด บรรยากาศอบอุ่น เหมาะสำหรับคู่รัก ครอบครัว และการพักผ่อน", style: TextStyle(fontSize: 16)),

          const SizedBox(height: 20),
          const Divider(),

          // สิ่งอำนวยความสะดวก
          const Text("สิ่งอำนวยความสะดวก", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Wrap(
            spacing: 20,
            runSpacing: 10,
            children: const [
              Chip(label: Text("🏊‍♂️ สระว่ายน้ำ")),
              Chip(label: Text("🍽️ ห้องอาหาร")),
              Chip(label: Text("💻 ฟรี Wi-Fi")),
              Chip(label: Text("🛏️ ห้องพักหรู")),
              Chip(label: Text("🚗 ที่จอดรถ")),
            ],
          ),

          const SizedBox(height: 20),
          const Divider(),

          const Text("ที่ตั้ง 📍", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text("123 ถนนสุขุมวิท กรุงเทพฯ", style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
