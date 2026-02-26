//------------สั่งอาหาร+ข้อมูลร้านอาหาร----------------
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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal.shade700),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey.shade50,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.teal.shade700,
          elevation: 4,
          centerTitle: true,
          titleTextStyle: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal.shade600,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/order': (context) => const FoodOrderPage(),
        '/info': (context) => const InfoPage(),
      },
    );
  }
}

// ---------------------- หน้าแรก ----------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // รูปภาพร้านอาหาร / โรงแรมด้านบน
          ClipRRect(
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
            child: Image.asset(
              'assets/images/restaurant_banner.jpg', // <-- เพิ่มรูป banner
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'ยินดีต้อนรับ 😊',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal.shade700,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'เลือกว่าจะทำอะไรดี?',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey.shade600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 50),
                  // ปุ่มสั่งอาหาร
                  SizedBox(
                    width: 250,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pushNamed(context, '/order'),
                      icon: const Icon(Icons.restaurant_menu, size: 28),
                      label: const Text('สั่งอาหาร'),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // ปุ่มข้อมูลเพิ่มเติม
                  SizedBox(
                    width: 250,
                    child: ElevatedButton.icon(
                      onPressed: () => Navigator.pushNamed(context, '/info'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber.shade700,
                      ),
                      icon: const Icon(Icons.info_outline, size: 28),
                      label: const Text('ข้อมูลเพิ่มเติม'),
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

// ---------------------- หน้าข้อมูลเพิ่มเติม ----------------------
class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<FoodItem> _menu = [
      FoodItem(name: 'ข้าวมันไก่', price: 50, imageUrl: 'assets/images/khao_mun_kai.jpg'),
      FoodItem(name: 'ผัดไทย', price: 60, imageUrl: 'assets/images/pad_thai.jpg'),
      FoodItem(name: 'ต้มยำกุ้ง', price: 80, imageUrl: 'assets/images/tom_yum_goong.jpg'),
      FoodItem(name: 'ส้มตำ', price: 40, imageUrl: 'assets/images/somtum.jpg'),
      FoodItem(name: 'ข้าวผัด', price: 45, imageUrl: 'assets/images/fried_rice.jpg'),
      FoodItem(name: 'ไก่ทอด', price: 70, imageUrl: 'assets/images/fried_chicken.jpg'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('ข้อมูลเพิ่มเติมและเมนู'),
        backgroundColor: Colors.amber.shade700,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'เกี่ยวกับร้านค้า',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.amber),
            ),
            const Divider(color: Colors.amber, thickness: 2),
            const SizedBox(height: 10),
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: const Text(
                  'ร้านอาหารของเราให้บริการอาหารไทยเลิศรสในบรรยากาศอบอุ่นและเป็นกันเอง '
                  'วัตถุดิบทุกอย่างคัดสรรมาอย่างดี เพื่อให้คุณได้รับประทานอาหารคุณภาพเยี่ยมในราคาที่เข้าถึงง่าย '
                  'แวะมาเติมความสุขให้มื้ออาหารของคุณกับเราสิ!',
                  style: TextStyle(fontSize: 16, height: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'เมนูของเรา',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal),
            ),
            const Divider(color: Colors.teal, thickness: 2),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _menu.length,
              itemBuilder: (context, index) {
                final item = _menu[index];
                return Card(
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(14),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        item.imageUrl,
                        width: 80,
                        height: 80,
                        fit: BoxFit.cover,
                      ),
                    ),
                    title: Text(
                      item.name,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    subtitle: Text('ราคา: ${item.price} บาท', style: const TextStyle(fontSize: 16)),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------- คลาสสำหรับเมนู ----------------------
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


// ---------------------- หน้าสั่งอาหาร ----------------------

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
        title: const Text('สั่งอาหารง่ายๆ 😋'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
              const Text(
                'เลือกเมนูอาหาร',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _menu.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final item = _menu[index];
                  final count = _orderCounts[index] ?? 0;
                  return Card(
                    elevation: 6,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                            child: Image.asset(
                              item.imageUrl,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.name,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text('ราคา: ${item.price} บาท', style: TextStyle(color: Colors.grey.shade700)),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle, color: Colors.red),
                                    onPressed: () => _decrement(index),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                  ),
                                  Text('$count', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle, color: Colors.green),
                                    onPressed: () => _increment(index),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 24),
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
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: _submitOrder,
                icon: const Icon(Icons.shopping_cart),
                label: const Text('ยืนยันการสั่งอาหาร'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}