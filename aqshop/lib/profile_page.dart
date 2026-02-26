import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // ใช้สำหรับ format วันที่
import 'auth_service.dart';
import 'user_model.dart';

class ProfilePage extends StatefulWidget {
  static const routeName = '/profile';
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _authService = AuthService();
  final _formKey = GlobalKey<FormState>();

  UserModel? _userModel;
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _birthdayCtrl = TextEditingController();

  DateTime? _selectedDate;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    _userModel = await _authService.getUserProfile();
    if (_userModel != null && mounted) {
      setState(() {
        _nameCtrl.text = _userModel!.name;
        _phoneCtrl.text = _userModel!.phone ?? '';
        _selectedDate = _userModel!.birthday;
        if (_selectedDate != null) {
          _birthdayCtrl.text = DateFormat('dd/MM/yyyy').format(_selectedDate!);
        }
        _isLoading = false;
      });
    } else if (mounted) {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _updateProfile() async {
    if (!_formKey.currentState!.validate() || _userModel == null) return;
    setState(() => _isLoading = true);

    try {
      _userModel!.name = _nameCtrl.text.trim();
      _userModel!.phone = _phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim();
      _userModel!.birthday = _selectedDate;

      await _authService.updateUserProfile(_userModel!);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('บันทึกข้อมูลโปรไฟล์สำเร็จ'), backgroundColor: Colors.green),
      );
      Navigator.pop(context);

    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('เกิดข้อผิดพลาด: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        _birthdayCtrl.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _birthdayCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 204, 204, 204),
      appBar: AppBar(title: const Text('แก้ไขข้อมูลส่วนตัว')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _userModel == null
              ? const Center(child: Text('ไม่พบข้อมูลผู้ใช้'))
              : Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 480),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Form(
                        key: _formKey,
                        child: ListView(
                          children: [
                            const Icon(Icons.account_circle, size: 80, color: Colors.deepPurple),
                            const SizedBox(height: 16),
                            TextFormField(
                              readOnly: true,
                              initialValue: _userModel!.email,
                              decoration: const InputDecoration(
                                labelText: 'อีเมล',
                                prefixIcon: Icon(Icons.email_outlined),
                                filled: false,
                                border: InputBorder.none,
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _nameCtrl,
                              decoration: const InputDecoration(labelText: 'ชื่อ-นามสกุล', prefixIcon: Icon(Icons.person_outline)),
                              validator: (v) => (v == null || v.trim().isEmpty) ? 'กรุณากรอกชื่อ-นามสกุล' : null,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _phoneCtrl,
                              keyboardType: TextInputType.phone,
                              decoration: const InputDecoration(labelText: 'เบอร์โทรศัพท์', prefixIcon: Icon(Icons.phone_outlined)),
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _birthdayCtrl,
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: 'วันเกิด',
                                prefixIcon: const Icon(Icons.cake_outlined),
                                suffixIcon: IconButton(
                                  icon: const Icon(Icons.calendar_month),
                                  onPressed: () => _selectDate(context),
                                ),
                              ),
                              onTap: () => _selectDate(context),
                            ),
                            const SizedBox(height: 24),
                            SizedBox(
                              height: 48,
                              child: FilledButton.icon(
                                onPressed: _isLoading ? null : _updateProfile,
                                icon: _isLoading ? const SizedBox.shrink() : const Icon(Icons.save_alt_rounded),
                                label: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('บันทึกข้อมูล'),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
    );
  }
}