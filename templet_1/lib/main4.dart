//--------------สั่งอาหาร----------------
import 'package:flutter/material.dart';

void main() {
  runApp(const FoodOrderApp());
}

class FoodOrderApp extends StatelessWidget {
  const FoodOrderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ร้านอาหารสั่งอาหาร',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const FoodOrderPage(),
    );
  }
}

class FoodItem {
  final String name;
  final int price;
  final String imageUrl;

  FoodItem({
    required this.name,
    required this.price,
    required this.imageUrl,
  });
}

class FoodOrderPage extends StatefulWidget {
  const FoodOrderPage({super.key});

  @override
  State<FoodOrderPage> createState() => _FoodOrderPageState();
}

class _FoodOrderPageState extends State<FoodOrderPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _customerNameController = TextEditingController();
  final TextEditingController _noteController = TextEditingController();

  final List<FoodItem> _menu = [
    FoodItem(
      name: 'ข้าวมันไก่',
      price: 50,
      imageUrl: 'assets/images/khao_mun_kai.jpg',
    ),
    FoodItem(
      name: 'ผัดไทย',
      price: 60,
      imageUrl: 'assets/images/pad_thai.jpg',
    ),
    FoodItem(
      name: 'ต้มยำกุ้ง',
      price: 80,
      imageUrl: 'assets/images/tom_yum_goong.jpg',
    ),
    FoodItem(
      name: 'ส้มตำ',
      price: 40,
      imageUrl: 'assets/images/somtum.jpg',
    ),
    FoodItem(
      name: 'ข้าวผัด',
      price: 45,
      imageUrl: 'assets/images/fried_rice.jpg',
    ),
    FoodItem(
      name: 'ไก่ทอด',
      price: 70,
      imageUrl: 'assets/images/fried_chicken.jpg',
    ),
  ];

  final Map<int, int> _orderCounts = {};

  int get _totalPrice {
    int total = 0;
    _orderCounts.forEach((index, count) {
      if (count > 0) {
        total += _menu[index].price * count;
      }
    });
    return total;
  }

  void _increment(int index) {
    setState(() {
      _orderCounts[index] = (_orderCounts[index] ?? 0) + 1;
    });
  }

  void _decrement(int index) {
    setState(() {
      if ((_orderCounts[index] ?? 0) > 0) {
        _orderCounts[index] = _orderCounts[index]! - 1;
      }
    });
  }

  void _submitOrder() {
    if (_formKey.currentState!.validate()) {
      bool hasSelectedFood = _orderCounts.values.any((count) => count > 0);
      if (!hasSelectedFood) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('กรุณาเลือกอาหารอย่างน้อย 1 เมนู 🍽️')),
        );
        return;
      }

      String orderSummary = '';
      _orderCounts.forEach((index, count) {
        if (count > 0) {
          orderSummary +=
              '${_menu[index].name} x $count = ${_menu[index].price * count} บาท\n';
        }
      });

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('สรุปคำสั่งซื้อ ✅'),
          content: SingleChildScrollView(
            child: Text(
              'ชื่อลูกค้า: ${_customerNameController.text}\n\n'
                  'รายการอาหาร:\n$orderSummary\n'
                  'รวมทั้งหมด: $_totalPrice บาท\n\n'
                  'หมายเหตุถึงแม่ค้า:\n${_noteController.text.isEmpty ? "ไม่มี" : _noteController.text}',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('ปิด'),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    _customerNameController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('สั่งอาหารง่ายๆ 😋', style: TextStyle(color: Colors.white)),
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // ชื่อผู้สั่งอาหาร
              TextFormField(
                controller: _customerNameController,
                decoration: InputDecoration(
                  labelText: 'ชื่อผู้สั่งอาหาร',
                  hintText: 'กรุณากรอกชื่อของคุณ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'กรุณากรอกชื่อผู้สั่งอาหาร';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // หัวข้อเมนูอาหาร
              const Text(
                'เลือกเมนูอาหาร',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // เมนูอาหารเป็น Grid 3 คอลัมน์
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _menu.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3, // 3 เมนูต่อแถว
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.7, // ความสูงต่อกว้างของ card
                ),
                itemBuilder: (context, index) {
                  final item = _menu[index];
                  final count = _orderCounts[index] ?? 0;
                  return Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.asset(
                                item.imageUrl,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text('ราคา: ${item.price} บาท'),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircleAvatar(
                                radius: 15,
                                backgroundColor: Theme.of(context).colorScheme.primary,
                                child: IconButton(
                                  icon: const Icon(Icons.remove, size: 16, color: Colors.white),
                                  onPressed: () => _decrement(index),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text('$count', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              const SizedBox(width: 8),
                              CircleAvatar(
                                radius: 15,
                                backgroundColor: Theme.of(context).colorScheme.primary,
                                child: IconButton(
                                  icon: const Icon(Icons.add, size: 16, color: Colors.white),
                                  onPressed: () => _increment(index),
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 24),

              // ช่องหมายเหตุ
              TextFormField(
                controller: _noteController,
                decoration: InputDecoration(
                  labelText: 'เขียนเพิ่มเติมถึงแม่ค้า (ถ้ามี)',
                  hintText: 'ตัวอย่าง: ไม่ใส่พริก, ขอช้อนส้อม 2 ชุด',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  prefixIcon: const Icon(Icons.note),
                ),
                maxLines: 2,
              ),

              const SizedBox(height: 24),

              // สรุปราคาทั้งหมด
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Theme.of(context).colorScheme.primary),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'รวมทั้งหมด:',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '$_totalPrice บาท',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // ปุ่มสั่งอาหาร
              ElevatedButton.icon(
                onPressed: _submitOrder,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
                icon: const Icon(Icons.shopping_cart),
                label: const Text(
                  'ยืนยันการสั่งอาหาร',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}