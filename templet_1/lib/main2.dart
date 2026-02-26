//--------------Input Form Elements in Flutter-----------------
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Input Form Demo',
      home: const InputFormPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class InputFormPage extends StatefulWidget {
  const InputFormPage({super.key});

  @override
  State<InputFormPage> createState() => _InputFormPageState();
}

class _InputFormPageState extends State<InputFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _dateController = TextEditingController();
  final TextEditingController _timeController = TextEditingController(); 

  // State
  bool _isChecked = false;
  String _gender = 'ชาย';
  String? _selectedProvince;

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('ข้อมูลที่กรอก'),
          content: Text(
            'ชื่อ: ${_nameController.text}\n'
            'เพศ: $_gender\n'
            'จังหวัด: $_selectedProvince\n'
            'วันเกิด: ${_dateController.text}\n'
            'เวลาโปรด: ${_timeController.text}\n'
            'ยอมรับเงื่อนไข: ${_isChecked ? "ใช่" : "ไม่"}',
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

  void _resetForm() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _passwordController.clear();
    _dateController.clear();
    _timeController.clear(); 
    setState(() {
      _isChecked = false;
      _gender = 'ชาย';
      _selectedProvince = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Input Form Elements')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              /// Text Field
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'ชื่อของคุณ',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'กรุณากรอกชื่อ' : null,
              ),
              const SizedBox(height: 16),

              /// Password Field
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'รหัสผ่าน',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.lock),
                ),
                validator: (value) =>
                    value == null || value.length < 6
                        ? 'รหัสผ่านต้องมากกว่า 6 ตัวอักษร'
                        : null,
              ),
              const SizedBox(height: 16),

              /// Radio Buttons
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('เพศ'),
                  RadioListTile(
                    title: const Text('ชาย'),
                    value: 'ชาย',
                    groupValue: _gender,
                    onChanged: (value) {
                      setState(() {
                        _gender = value!;
                      });
                    },
                  ),
                  RadioListTile(
                    title: const Text('หญิง'),
                    value: 'หญิง',
                    groupValue: _gender,
                    onChanged: (value) {
                      setState(() {
                        _gender = value!;
                      });
                    },
                  ),
                ],
              ),

              /// Dropdown
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(
                  labelText: 'จังหวัด',
                  border: OutlineInputBorder(),
                ),
                value: _selectedProvince,
                items: ['กรุงเทพฯ', 'เชียงใหม่', 'ขอนแก่น']
                    .map((item) => DropdownMenuItem(
                          value: item,
                          child: Text(item),
                        ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedProvince = value!;
                  });
                },
                validator: (value) =>
                    value == null ? 'กรุณาเลือกจังหวัด' : null,
              ),
              const SizedBox(height: 16),

              /// Date Picker
              TextFormField(
                controller: _dateController,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: 'วันเกิด',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.calendar_today),
                ),
                onTap: () async {
                  final DateTime? picked = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(1950),
                    lastDate: DateTime(2100),
                  );
                  if (picked != null) {
                    setState(() {
                      _dateController.text =
                          '${picked.day}/${picked.month}/${picked.year}';
                    });
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? 'กรุณาเลือกวันเกิด' : null,
              ),
              const SizedBox(height: 16),

              /// Time Picker 
              TextFormField(
                controller: _timeController,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: 'เวลาโปรด',
                  border: OutlineInputBorder(),
                  suffixIcon: Icon(Icons.access_time),
                ),
                onTap: () async {
                  final TimeOfDay? pickedTime = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (pickedTime != null) {
                    setState(() {
                      _timeController.text = pickedTime.format(context);
                    });
                  }
                },
                validator: (value) =>
                    value == null || value.isEmpty ? 'กรุณาเลือกเวลา' : null,
              ),
              const SizedBox(height: 16),

              /// Checkbox
              CheckboxListTile(
                title: const Text('ยอมรับเงื่อนไขการใช้งาน'),
                value: _isChecked,
                onChanged: (value) {
                  setState(() {
                    _isChecked = value!;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              const SizedBox(height: 16),

              /// Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    onPressed: _submitForm,
                    child: const Text('ส่งข้อมูล'),
                  ),
                  OutlinedButton(
                    onPressed: _resetForm,
                    child: const Text('ล้างข้อมูล'),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
