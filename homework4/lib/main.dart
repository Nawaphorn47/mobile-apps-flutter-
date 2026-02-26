import 'package:flutter/material.dart';

void main() => runApp(const InkWellDemoApp());

class InkWellDemoApp extends StatelessWidget {
  const InkWellDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InkWell Fixed Demo',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<ItemModel> items = const [
    ItemModel(name: 'ก๋วยเตี๋ยว', assetPath: 'images/noodle.webp'),
    ItemModel(name: 'ผัดไท', assetPath: 'images/padthai.webp'),
    ItemModel(name: 'พิซซ่า', assetPath: 'images/pizza.webp'),
  ];

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ink.image Demo'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final it = items[index];
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Material(
              borderRadius: BorderRadius.circular(12),
              clipBehavior: Clip.antiAlias,
              elevation: 4,
              child: InkWell(
                onTap: () => _showItemDialog(context, it),
                child: Ink.image(
                  image: AssetImage(it.assetPath),
                  fit: BoxFit.cover,
                  height: 150,
                  width: double.infinity,
                  child: const SizedBox.expand(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void _showItemDialog(BuildContext context, ItemModel item) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(item.name),
        content: Image.asset(item.assetPath, fit: BoxFit.cover),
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

class ItemModel {
  final String name;
  final String assetPath;
  const ItemModel({required this.name, required this.assetPath});
}
