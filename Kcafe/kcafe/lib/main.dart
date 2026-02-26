import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          title: const Text('Kcafe'),
          backgroundColor: Colors.green,
          centerTitle: true,
        ),
        body: GridView.count(
          padding: const EdgeInsets.all(20),
          crossAxisCount: 2,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
          children: const [
            MenuSection(image: 'images/coffee.jpg', title: 'Coffee', prize: 50),
            MenuSection(
              image: 'images/greentea.jpg',
              title: 'Green Tea',
              prize: 55,
            ),
            MenuSection(
              image: 'images/peachtea.jpg',
              title: 'Peach Tea',
              prize: 55,
            ),
            MenuSection(
              image: 'images/thaitea.jpg',
              title: 'Thai Tea',
              prize: 50,
            ),
            MenuSection(
              image: 'images/tiramisu.jpg',
              title: 'Tiramisu',
              prize: 80,
            ),
            MenuSection(
              image: 'images/yuzutea.jpg',
              title: 'Yuzu Tea',
              prize: 40,
            ),
          ],
        ),
      ),
    );
  }
}

class MenuSection extends StatelessWidget {
  const MenuSection({
    super.key,
    required this.image,
    required this.title,
    required this.prize,
  });

  final String image;
  final String title;
  final int prize;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Image.asset(image, fit: BoxFit.fill, width: double.infinity),
        ),
        const SizedBox(height: 4),
        Text(title, style: const TextStyle(fontSize: 16)),
        const SizedBox(height: 4),
        Text(
          prize.toString(),
          style: const TextStyle(fontSize: 16, color: Colors.green),
        ),
        const SizedBox(height: 8),
        ElevatedButton(
          onPressed: () {
            // Action when button is pressed
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green, // Button color
            foregroundColor: Colors.white, // Text color
          ),
          child: const Text('Order Now'),
        ),
      ],
    );
  }
}
