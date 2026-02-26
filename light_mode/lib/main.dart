import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// คีย์ที่ใช้เก็บค่า ThemeMode ใน SharedPreferences
const _kThemeModeKey = 'theme_mode'; // 'light' | 'dark' | 'system'

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = ThemeController();
  await controller.load(); // โหลดค่าธีมจาก SharedPreferences ก่อน runApp
  runApp(MyApp(controller: controller));
}

/// Controller ดูแลสถานะธีม และบันทึก/โหลดจาก SharedPreferences
class ThemeController extends ChangeNotifier {
  ThemeMode _mode = ThemeMode.system;
  ThemeMode get mode => _mode;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kThemeModeKey);
    switch (raw) {
      case 'light':
        _mode = ThemeMode.light;
      case 'dark':
        _mode = ThemeMode.dark;
      case 'system':
      default:
        _mode = ThemeMode.system;
    }
  }

  Future<void> setMode(ThemeMode newMode) async {
    _mode = newMode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    final value = switch (newMode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
    await prefs.setString(_kThemeModeKey, value);
  }

  /// toggle ระหว่าง Light/Dark (หากเป็น System จะสลับไป Light ก่อน)
  Future<void> toggle() async {
    if (_mode == ThemeMode.dark) {
      await setMode(ThemeMode.light);
    } else {
      await setMode(ThemeMode.dark);
    }
  }
}

class MyApp extends StatefulWidget {
  final ThemeController controller;
  const MyApp({super.key, required this.controller});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // ใช้ ListenableBuilder เพื่อรีแอคต่อการเปลี่ยนธีม
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        return MaterialApp(
          title: 'Theme Toggle Demo',
          debugShowCheckedModeBanner: false,
          themeMode: widget.controller.mode,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B86E5), brightness: Brightness.light),
          ),
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5B86E5), brightness: Brightness.dark),
          ),
          home: HomePage(controller: widget.controller),
        );
      },
    );
  }
}

class HomePage extends StatelessWidget {
  final ThemeController controller;
  const HomePage({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final isDarkNow = switch (controller.mode) {
      ThemeMode.dark => true,
      ThemeMode.light => false,
      ThemeMode.system => Theme.of(context).brightness == Brightness.dark,
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme Toggle Demo'),
        actions: [
          // ไอคอนสลับธีมแบบเร็วที่ AppBar
          IconButton(
            tooltip: isDarkNow ? 'สลับเป็น Light' : 'สลับเป็น Dark',
            onPressed: controller.toggle,
            icon: Icon(isDarkNow ? Icons.light_mode : Icons.dark_mode),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: SwitchListTile(
              title: const Text('Dark Mode'),
              subtitle: const Text('สลับระหว่าง Light/Dark แล้วบันทึกลง Shared Preferences'),
              value: isDarkNow,
              onChanged: (val) {
                controller.setMode(val ? ThemeMode.dark : ThemeMode.light);
              },
              secondary: Icon(isDarkNow ? Icons.dark_mode : Icons.light_mode),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              title: const Text('ตามระบบ (System)'),
              subtitle: const Text('ให้ธีมขึ้นกับการตั้งค่าระบบของเครื่อง'),
              trailing: Radio<ThemeMode>(
                value: ThemeMode.system,
                groupValue: controller.mode,
                onChanged: (v) => controller.setMode(v!),
              ),
              onTap: () => controller.setMode(ThemeMode.system),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'สถานะปัจจุบัน: ${controller.mode.name}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Text(
            'ปิดแอปแล้วเปิดใหม่ ธีมที่เลือกจะยังคงอยู่ (ทดลองได้เลย)',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
