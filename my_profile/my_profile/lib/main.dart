import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Kanit',
        primarySwatch: Colors.blue,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFB20000), 
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFD700), 
        title: const Text(
          'My Profile',
          style: TextStyle(
            color: Colors.black, 
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: const Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 120,
                backgroundImage: AssetImage('assets/images/118886.jpg'),
              ),
              SizedBox(height: 32),
              Text(
                'ชื่อ : นวพร สุขสวัสดิ์',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white, 
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 16),
              Text(
                'ที่อยู่ : นกฮูก2B ',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white, 
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                'เบอร์โทร : 0935818933',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white, 
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                'Gmail : nawaporn.suks@ku.th',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white, 
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
