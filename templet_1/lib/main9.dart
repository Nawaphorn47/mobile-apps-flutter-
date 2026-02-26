//--------------Main App with Navigation----------------
//--------------Main App with Navigation----------------
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Navigation App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 223, 223),
        appBarTheme: AppBarTheme(
          color: Colors.teal.shade700,
          titleTextStyle: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        cardTheme: CardTheme(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 4,
        ),
        useMaterial3: true,
      ),
      home: const MainPage(),
    );
  }
}

// =============================================
//               Main Navigation Page
// =============================================

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Main Menu'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 90,
                //backgroundColor: Colors.teal,
                backgroundImage: AssetImage('assets/images/placeholder_profile.png'), // Replace with your image
              ),
              const SizedBox(height: 16),
              const Text(
                'Welcome, Student!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'รหัส 2739342',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DiscountCalculatorPage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                child: const Text('Discount Calculator'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ProfilePage()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
                child: const Text('Student Profile'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// =============================================
//            Student Profile Page
// =============================================

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Profile'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 90,
                    backgroundImage: AssetImage('assets/images/placeholder_profile.png'),
                  ),
                  const SizedBox(height: 24),
                  _buildProfileInfo('Student ID:', '2739342'),
                  const SizedBox(height: 12),
                  _buildProfileInfo('Name:', 'นิสิตชาย'),
                  const SizedBox(height: 12),
                  _buildProfileInfo('Email:', 'male.student@gmail.com'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileInfo(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.teal,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}

// =============================================
//           Discount Calculator Page
// =============================================

class FoodItem {
  final String name;
  final double price;
  final String imageUrl;

  FoodItem({
    required this.name,
    required this.price,
    required this.imageUrl,
  });
}

class DiscountCalculatorPage extends StatefulWidget {
  const DiscountCalculatorPage({super.key});

  @override
  State<DiscountCalculatorPage> createState() => _DiscountCalculatorPageState();
}

class _DiscountCalculatorPageState extends State<DiscountCalculatorPage> {
  final List<FoodItem> _menu = [
    FoodItem(name: 'ข้าวมันไก่', price: 50.0, imageUrl: 'assets/images/khao_mun_kai.jpg'),
    FoodItem(name: 'ผัดไทย', price: 60.0, imageUrl: 'assets/images/pad_thai.jpg'),
    FoodItem(name: 'ต้มยำกุ้ง', price: 80.0, imageUrl: 'assets/images/tom_yum_goong.jpg'),
    FoodItem(name: 'ส้มตำ', price: 40.0, imageUrl: 'assets/images/somtum.jpg'),
    FoodItem(name: 'ข้าวผัด', price: 45.0, imageUrl: 'assets/images/fried_rice.jpg'),
    FoodItem(name: 'ไก่ทอด', price: 70.0, imageUrl: 'assets/images/fried_chicken.jpg'),
  ];

  final Map<int, int> _orderCounts = {};
  bool _isMember = false;

  double _totalPrice = 0.0;
  double _discount = 0.0;
  double _netPrice = 0.0;

  @override
  void initState() {
    super.initState();
    _calculateTotal();
  }

  void _calculateTotal() {
    double tempTotal = 0.0;
    double tempDiscount = 0.0;
    List<double> selectedPrices = [];

    _orderCounts.forEach((index, count) {
      if (count > 0) {
        final itemPrice = _menu[index].price;
        tempTotal += itemPrice * count;
        for (int i = 0; i < count; i++) {
          selectedPrices.add(itemPrice);
        }
      }
    });

    if (tempTotal > 500) {
      tempDiscount += tempTotal * 0.10;
    }

    double netPriceAfterRules = tempTotal - tempDiscount;

    if (_isMember) {
      tempDiscount += netPriceAfterRules * 0.05;
    }

    setState(() {
      _totalPrice = tempTotal;
      _discount = tempDiscount;
      _netPrice = tempTotal - _discount;
    });
  }

  void _increment(int index) {
    setState(() {
      _orderCounts[index] = (_orderCounts[index] ?? 0) + 1;
      _calculateTotal();
    });
  }

  void _decrement(int index) {
    setState(() {
      if ((_orderCounts[index] ?? 0) > 0) {
        _orderCounts[index] = _orderCounts[index]! - 1;
        _calculateTotal();
      }
    });
  }

  void _showOrderSummary() {
    String orderSummary = '';
    _orderCounts.forEach((index, count) {
      if (count > 0) {
        final item = _menu[index];
        orderSummary += '${item.name} x $count = ${(item.price * count).toStringAsFixed(2)} Baht\n';
      }
    });

    if (orderSummary.isEmpty) {
      orderSummary = 'Please select at least one item.';
    }

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Order Summary', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Your order items:\n$orderSummary',
                  style: const TextStyle(fontSize: 16),
                ),
                const Divider(),
                _buildSummaryRow('Total Price:', '${_totalPrice.toStringAsFixed(2)} Baht'),
                _buildSummaryRow('Discount:', '${_discount.toStringAsFixed(2)} Baht', color: Colors.red),
                _buildSummaryRow('Member Status:', _isMember ? 'Yes' : 'No', color: _isMember ? Colors.green : Colors.red),
                const Divider(height: 20, thickness: 2),
                _buildSummaryRow('Net Price:', '${_netPrice.toStringAsFixed(2)} Baht', isBold: true, fontSize: 22),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('OK', style: TextStyle(color: Colors.teal)),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Discount Calculator'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ..._menu.asMap().entries.map((entry) {
                    int index = entry.key;
                    FoodItem item = entry.value;
                    int count = _orderCounts[index] ?? 0;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              CircleAvatar(
                                backgroundImage: AssetImage(item.imageUrl),
                                radius: 30,
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                                    const SizedBox(height: 4),
                                    Text('Price: ${item.price.toStringAsFixed(2)} Baht', style: TextStyle(color: Colors.grey.shade700)),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle, color: Color.fromARGB(255, 29, 29, 29)),
                                    onPressed: () => _decrement(index),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                  ),
                                  const SizedBox(width: 8),
                                  Text('$count', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                                  const SizedBox(width: 8),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle, color: Color.fromARGB(255, 29, 29, 29)),
                                    onPressed: () => _increment(index),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                  const SizedBox(height: 24),
                  _buildMemberSwitch(),
                ],
              ),
            ),
          ),
          _buildSummaryBox(),
        ],
      ),
    );
  }

  Widget _buildMemberSwitch() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Member (Get 5% off)',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Switch(
              value: _isMember,
              onChanged: (bool value) {
                setState(() {
                  _isMember = value;
                  _calculateTotal();
                });
              },
              activeColor: Colors.teal,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryBox() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _buildSummaryRow('Total Price:', '${_totalPrice.toStringAsFixed(2)} Baht'),
          const SizedBox(height: 8),
          _buildSummaryRow('Discount:', '${_discount.toStringAsFixed(2)} Baht', color: Colors.red),
          const Divider(thickness: 2, height: 20),
          _buildSummaryRow('Net Price:', '${_netPrice.toStringAsFixed(2)} Baht', isBold: true, fontSize: 24),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _showOrderSummary,
            child: const Text('Place Order'),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {Color? color, bool isBold = false, double fontSize = 18}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: Colors.grey.shade800,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: color ?? Colors.teal.shade800,
          ),
        ),
      ],
    );
  }
}