import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 5,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('MY_RESUME',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
            backgroundColor: const Color.fromARGB(144, 46, 165, 52),
            centerTitle: true,
            bottom: const TabBar( 
              tabs: [
                Tab(icon: Icon(Icons.person), text: 'About Me'),
                Tab(icon: Icon(Icons.work), text: 'Projects'),
                Tab(icon: Icon(Icons.school), text: 'Education'),
                Tab(icon: Icon(Icons.contact_mail), text: 'Contact'),
                Tab(icon: Icon(Icons.favorite), text: 'Hobbies'),
              ],
            ),
          ),
          body: TabBarView
          (children: [
              tab1(),
              tab2(),
              tab3(), 
              tab4(),
              tab5()
            ],),
        ),
      ),
    );
  }
}

Widget tab1() {
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        CircleAvatar(
          radius: 100,
          backgroundImage: AssetImage('images/pro.jpg'),
        ),
        SizedBox(height: 20),
        Text(
          'ชื่อ: นวพร สุขสวัสดิ์',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10),
        Text(
          'อายุ: 21 ปี',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
        SizedBox(height: 10),
        Text(
          'อาชีพ: นักศึกษา',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16),
        ),
      ],
    ),
  );
}

Widget tab2() {
  return Center(
    child: ListView(
      children: const [
        ListTile(
          leading: Icon(Icons.code),
          title: Text('โปรเจกต์ 1: แอปพลิเคชันจัดการงาน'),
          subtitle: Text('แอปพลิเคชันสำหรับจัดการงานประจำวัน'),
        ),
        ListTile(
          leading: Icon(Icons.code),
          title: Text('โปรเจกต์ 2: เว็บไซต์ส่วนตัว'),
          subtitle: Text('เว็บไซต์สำหรับแสดงผลงานและข้อมูลส่วนตัว'),
        ),
        ListTile(
          leading: Icon(Icons.code),
          title: Text('โปรเจกต์ 3: เกมเล็กๆ'),
          subtitle: Text('เกมที่พัฒนาด้วย Flutter'),
        ),
        
      ],
    ),
  );
}

Widget tab3() {
  return Center(
    child: ListView(
      children: const [
        ListTile(
          leading: Icon(Icons.school),
          title: Text('ปริญญาตรี: วิทยาการคอมพิวเตอร์'),
          subtitle: Text('มหาวิทยาลัยเกษตรศาสตร์'),
        ),
        ListTile(
          leading: Icon(Icons.school),
          title: Text('มัธยมศึกษา: โรงเรียนสตรีวิทยา 2'),
          subtitle: Text('สายวิทย์-คณิต'),
        ),
      ],
    ),
  );
}

Widget tab4() {
  return Center(
    child: ListView(
      children: [
        ListTile(
          leading: Icon(Icons.email),
          title: Text('อีเมล:susawad2547@gmail.com'),
          subtitle: Text('ติดต่อผ่านอีเมลสำหรับข้อมูลเพิ่มเติม'),
        ),
        ListTile(
          leading: Icon(Icons.phone),
          title: Text('เบอร์โทรศัพท์: 098-765-****'),
          subtitle: Text('สามารถติดต่อได้ในเวลาทำการ'),
        ),
      ],
     
    ),
  );
}

Widget tab5() {
  return Center(
    child: ListView(
      children: const [
        ListTile(
          leading: Icon(Icons.sports_football),
          title: Text('เตะฟุตบอล'),
        ),
        ListTile(
          leading: Icon(Icons.games),
          title: Text('เล่นเกม'),
        ),
      ],
    ),
  );
}

