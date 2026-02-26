import 'package:flutter/material.dart';
import 'dart:async'; // เพิ่มเข้ามาเพื่อใช้ Future.delayed
import '../models/product_model.dart';
import '../widgets/product_card.dart';

class VendingMachineScreen extends StatefulWidget {
  const VendingMachineScreen({Key? key}) : super(key: key);

  @override
  _VendingMachineScreenState createState() => _VendingMachineScreenState();
}

class _VendingMachineScreenState extends State<VendingMachineScreen> {
  // --- ข้อมูลสินค้า (Hardcode) ---
  final List<Product> _products = [
    Product(id: 'd001', name: 'อาหารเม็ดสุนัข', price: 45.00, imageUrl: 'images/อาหารเม็ดสุนัข ซองเล็ก.jpg'),
    Product(id: 'd002', name: 'อาหารเปียกสุนัข', price: 25.00, imageUrl: 'images/อาหารเปียกสุนัข.jpg'),
    Product(id: 'c001', name: 'อาหารเม็ดแมว', price: 40.00, imageUrl: 'images/อาหารแมว ซองเล็ก.jpg'),
    Product(id: 'c002', name: 'ขนมแมวเลีย', price: 15.00, imageUrl: 'images/แมวเลีย.jpg'),
    Product(id: 'p001', name: 'ทิชชู่เปียก', price: 50.00, imageUrl: 'images/ทิชชู่เปียก.jpg'),
    Product(id: 'p002', name: 'ถุงเก็บมูลสัตว์', price: 30.00, imageUrl: 'images/poo.jpg'),
  ];

  Product? _selectedProduct;

  void _onProductSelected(Product product) {
    setState(() {
      _selectedProduct = product;
    });
  }

  // --- 🌟 [ปรับปรุง] ฟังก์ชันแสดงตัวเลือกการชำระเงิน ---
  void _showPaymentMethodSelection() {
    if (_selectedProduct == null) return;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('เลือกวิธีการชำระเงิน'),
        content: Text('สินค้า: ${_selectedProduct!.name}\nราคา: ${_selectedProduct!.price.toStringAsFixed(2)} บาท'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // ปิดหน้าต่างนี้
              _showPaymentDialog('scan'); // เปิดหน้าต่างสแกน
            },
            child: Text('สแกน QR'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // ปิดหน้าต่างนี้
              _showPaymentDialog('cash'); // เปิดหน้าต่างเงินสด
            },
            child: Text('เงินสด'),
          ),
        ],
      ),
    );
  }

  // --- 🌟 [ปรับปรุง] ฟังก์ชันแสดงหน้าต่างชำระเงินตามวิธีที่เลือก ---
  void _showPaymentDialog(String method) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(method == 'scan' ? 'สแกน QR เพื่อชำระเงิน' : 'ชำระด้วยเงินสด'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (method == 'scan')
                const Icon(Icons.qr_code_scanner, size: 100, color: Colors.blueAccent)
              else
                const Icon(Icons.money, size: 100, color: Colors.green),
              const SizedBox(height: 16),
              if (method == 'cash')
                Text('กรุณาใส่เงินให้พอดีกับราคาสินค้า', textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text(
                '${_selectedProduct!.name}',
                style: const TextStyle(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              Text(
                'ราคา ${_selectedProduct!.price.toStringAsFixed(2)} บาท',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('ยกเลิก'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop(); // ปิดหน้าต่างชำระเงิน
                _processDispensing(); // เริ่มกระบวนการรอของ
              },
              child: const Text('ชำระเงินสำเร็จ'),
            ),
          ],
        );
      },
    );
  }

  // --- 🌟 [ฟังก์ชันใหม่] กระบวนการรอสินค้าและแสดงผล ---
  Future<void> _processDispensing() async {
    // 1. แสดง Dialog ว่ากำลังรอสินค้า
    showDialog(
      context: context,
      barrierDismissible: false, // ไม่ให้กดปิดเอง
      builder: (context) => const AlertDialog(
        content: Row(
          children: [
            CircularProgressIndicator(),
            SizedBox(width: 20),
            Text("กำลังนำสินค้าลง..."),
          ],
        ),
      ),
    );

    // 2. หน่วงเวลา 3 วินาที (จำลองการรอของ)
    await Future.delayed(const Duration(seconds: 3));

    // 3. ปิด Dialog ที่กำลังรอ
    Navigator.of(context).pop();

    // 4. แสดง SnackBar ว่าได้รับของแล้ว
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('ขอบคุณที่ใช้บริการ! รับ ${_selectedProduct!.name} ได้เลย'),
        backgroundColor: Colors.green,
      ),
    );

    // 5. เคลียร์ค่าสินค้าที่เลือก
    setState(() {
      _selectedProduct = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pet Vending Machine 🐾'),
        backgroundColor: Colors.deepOrangeAccent,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.75,
                ),
                itemCount: _products.length,
                itemBuilder: (context, index) {
                  final product = _products[index];
                  return ProductCard(
                    product: product,
                    onTap: () => _onProductSelected(product),
                  );
                },
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: _selectedProduct == null
                ? const Text('กรุณาเลือกสินค้า...', style: TextStyle(fontSize: 18, color: Colors.grey))
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _selectedProduct!.name,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              'ราคา: ${_selectedProduct!.price.toStringAsFixed(2)} บาท',
                              style: const TextStyle(fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton.icon(
                        // --- 🌟 [ปรับปรุง] เปลี่ยนให้เรียกฟังก์ชันเลือกวิธีชำระเงิน ---
                        onPressed: _showPaymentMethodSelection,
                        icon: const Icon(Icons.payment),
                        label: const Text('ชำระเงิน'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                          textStyle: const TextStyle(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
} 