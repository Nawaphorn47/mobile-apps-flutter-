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
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.grey.shade100,
        appBarTheme: const AppBarTheme(
          color: Colors.blueGrey,
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blueGrey,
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
                radius: 70,
                backgroundColor: Colors.blueGrey,
                backgroundImage: AssetImage('assets/images/placeholder_profile.png'), // Replace with your image
              ),
              const SizedBox(height: 16),
              const Text(
                'Welcome, Student!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey,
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
              _buildMainButton(
                context,
                'Temperature Converter',
                const ConverterPage(),
                Icons.thermostat,
              ),
              const SizedBox(height: 20),
              _buildMainButton(
                context,
                'Student Profile',
                const ProfilePage(),
                Icons.person,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainButton(BuildContext context, String title, Widget page, IconData icon) {
    return ElevatedButton.icon(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
      icon: Icon(icon, size: 24),
      label: Text(title),
      style: ElevatedButton.styleFrom(
        minimumSize: const Size.fromHeight(50),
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
                    radius: 60,
                    backgroundColor: Colors.blueGrey,
                    backgroundImage: AssetImage('assets/images/placeholder_profile.png'), // Replace with your image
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
            color: Colors.blueGrey,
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
//           Temperature Converter Page
//     (The original code from the user)
// =============================================

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _valueController = TextEditingController();
  String? _fromUnit;
  String? _toUnit;
  String _result = '';

  final List<String> _temperatureUnits = ['Celsius', 'Fahrenheit', 'Kelvin'];

  void _convert() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        final double? value = double.tryParse(_valueController.text);
        if (value == null || _fromUnit == null || _toUnit == null) {
          _result = 'Invalid input';
          return;
        }

        double convertedValue = value;

        if (_fromUnit == 'Celsius' && _toUnit == 'Fahrenheit') {
          convertedValue = (value * 9 / 5) + 32;
        } else if (_fromUnit == 'Celsius' && _toUnit == 'Kelvin') {
          convertedValue = value + 273.15;
        } else if (_fromUnit == 'Fahrenheit' && _toUnit == 'Celsius') {
          convertedValue = (value - 32) * 5 / 9;
        } else if (_fromUnit == 'Fahrenheit' && _toUnit == 'Kelvin') {
          convertedValue = (value - 32) * 5 / 9 + 273.15;
        } else if (_fromUnit == 'Kelvin' && _toUnit == 'Celsius') {
          convertedValue = value - 273.15;
        } else if (_fromUnit == 'Kelvin' && _toUnit == 'Fahrenheit') {
          convertedValue = (value - 273.15) * 9 / 5 + 32;
        } else {
          convertedValue = value; // Same unit conversion
        }

        _result = convertedValue.toStringAsFixed(2);
      });
    }
  }

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Temperature Converter'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _buildInputRow(),
              const SizedBox(height: 20),
              _buildDropdown(
                'From Unit',
                _fromUnit,
                _temperatureUnits,
                (String? newValue) {
                  setState(() {
                    _fromUnit = newValue;
                    _result = '';
                  });
                },
              ),
              const SizedBox(height: 20),
              _buildDropdown(
                'To Unit',
                _toUnit,
                _temperatureUnits,
                (String? newValue) {
                  setState(() {
                    _toUnit = newValue;
                    _result = '';
                  });
                },
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _convert,
                child: const Text('Convert'),
              ),
              const SizedBox(height: 30),
              _buildResultBox(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(String hintText, String? value, List<String> items, ValueChanged<String?> onChanged) {
    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: hintText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      value: value,
      items: items.map<DropdownMenuItem<String>>((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(item),
        );
      }).toList(),
      onChanged: onChanged,
      validator: (value) {
        if (value == null) {
          return 'Please select a unit';
        }
        return null;
      },
    );
  }

  Widget _buildInputRow() {
    return TextFormField(
      controller: _valueController,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: const InputDecoration(
        labelText: 'Enter Value',
        prefixIcon: Icon(Icons.numbers),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter a value';
        }
        final number = double.tryParse(value);
        if (number == null) {
          return 'Please enter a valid number';
        }
        return null;
      },
    );
  }

  Widget _buildResultBox() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blueGrey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.blueGrey.shade200),
      ),
      child: Column(
        children: [
          const Text(
            'Converted Result',
            style: TextStyle(fontSize: 16, color: Colors.blueGrey, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            _result.isEmpty ? 'Waiting...' : _result,
            style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }
}