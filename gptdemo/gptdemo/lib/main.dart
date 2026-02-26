import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// # App TODO List จดว่าควรทำอะไรบ้าง
/// # MODEL
class Task {
  String title;
  bool done;
  Task({required this.title, this.done = false});

  Map<String, dynamic> toJson() => {"title": title, "done": done};
  factory Task.fromJson(Map<String, dynamic> j) =>
      Task(title: j["title"], done: j["done"]);
}

/// # PROVIDER (State Management + SharedPreferences)
class TaskProvider extends ChangeNotifier {
  final _key = "tasks";
  List<Task> tasks = [];

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_key) ?? [];
    tasks = list.map((e) {
      final parts = e.split("::");
      return Task(title: parts[0], done: parts[1] == "1");
    }).toList();
    notifyListeners();
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        _key, tasks.map((t) => "${t.title}::${t.done ? 1 : 0}").toList());
  }

  void add(String title) {
    tasks.insert(0, Task(title: title));
    save();
    notifyListeners();
  }

  void toggle(int i) {
    tasks[i].done = !tasks[i].done;
    save();
    notifyListeners();
  }

  void remove(int i) {
    tasks.removeAt(i);
    save();
    notifyListeners();
  }
}

/// # MAIN APP + ROUTING
void main() {
  runApp(ChangeNotifierProvider(
      create: (_) => TaskProvider()..load(), child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
        routes: {
          "/": (_) => const HomePage(),
          "/add": (_) => const AddTaskPage(),
        },
      );
}

/// # HOME PAGE (Layout + Assets + Navigation)
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    final p = context.watch<TaskProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Tasks"),
        leading: Padding(
          padding: const EdgeInsets.all(8),
          child: Image.asset("assets/images/todo.png"), // # Assets
        ),
      ),
      body: p.tasks.isEmpty
          ? const Center(child: Text("ยังไม่มีงาน กด + เพื่อเพิ่ม"))
          : ListView.builder(
              itemCount: p.tasks.length,
              itemBuilder: (_, i) {
                final t = p.tasks[i];
                return Card(
                  child: ListTile(
                    leading: Checkbox(
                        value: t.done, onChanged: (_) => p.toggle(i)), // # Stateful
                    title: Text(t.title,
                        style: TextStyle(
                            decoration: t.done
                                ? TextDecoration.lineThrough
                                : null)),
                    trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => p.remove(i)),
                  ),
                );
              }),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, "/add"), // # Navigation
        icon: const Icon(Icons.add),
        label: const Text("เพิ่มงาน"),
      ),
    );
  }
}

/// # ADD TASK PAGE (Form + StatefulWidget)
class AddTaskPage extends StatefulWidget {
  const AddTaskPage({super.key});
  @override
  State<AddTaskPage> createState() => _AddTaskPageState();
}

class _AddTaskPageState extends State<AddTaskPage> {
  final _form = GlobalKey<FormState>();
  final _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text("Add Task")),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _form,
            child: Column(children: [
              TextFormField(
                controller: _ctrl,
                decoration: const InputDecoration(
                    labelText: "Task Title",
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.task_alt)),
                validator: (v) => v == null || v.isEmpty ? "กรอกงานก่อน" : null,
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                  onPressed: () {
                    if (_form.currentState!.validate()) {
                      context.read<TaskProvider>().add(_ctrl.text);
                      Navigator.pop(context);
                    }
                  },
                  icon: const Icon(Icons.save),
                  label: const Text("บันทึก"))
            ]),
          ),
        ),
      );
}