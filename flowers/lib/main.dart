import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flower Info',
      theme: ThemeData(primarySwatch: Colors.green),
      home: const FlowerHomePage(),
    );
  }
}

class FlowerHomePage extends StatefulWidget {
  const FlowerHomePage({super.key});

  @override
  _FlowerHomePageState createState() => _FlowerHomePageState();
}

class _FlowerHomePageState extends State<FlowerHomePage> {
  List<dynamic> flowers = [];
  Map<String, dynamic>? selectedFlower;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadFlowers();
  }

  Future<void> loadFlowers() async {
    final String jsonString = await rootBundle.loadString('assets/flowers.json');
    final List<dynamic> data = json.decode(jsonString);
    setState(() {
      flowers = data;
    });
  }

  void searchFlower(String name) {
    final flower = flowers.firstWhere(
      (f) => f['name'].toString().toLowerCase() == name.toLowerCase(),
      orElse: () => {},
    );
    setState(() {
      selectedFlower = flower.isNotEmpty ? flower : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flower Information')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter flower name (e.g., Rose)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                searchFlower(_controller.text.trim());
              },
              child: const Text('Search'),
            ),
            const SizedBox(height: 20),
            if (selectedFlower != null)
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(selectedFlower!['image'], height: 150),
                      const SizedBox(height: 10),
                      Text('Name: ${selectedFlower!['name']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text('Scientific Name: ${selectedFlower!['scientificName']}'),
                      Text('Family: ${selectedFlower!['family']}'),
                      Text('Origin: ${selectedFlower!['origin']}'),
                    ],
                  ),
                ),
              )
            else
              const Text('No flower found'),
          ],
        ),
      ),
    );
  }
}
