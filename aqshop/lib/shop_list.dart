import 'package:flutter/material.dart';
import 'login.dart';
import 'auth_service.dart';
import 'profile_page.dart';

class Product {
  final String id;
  final String name;
  final String image;
  final int price;
  const Product({required this.id, required this.name, required this.image, required this.price});
}

class ShopListPage extends StatefulWidget {
  static const routeName = '/shop';
  const ShopListPage({super.key});

  @override
  State<ShopListPage> createState() => _ShopListPageState();
}

class _ShopListPageState extends State<ShopListPage> {
  final AuthService _authService = AuthService();
  final List<Product> _products = const [
    Product(id: 'p1', name: 'เสื้อยืดลายกราฟิก', image: 'assets/1.jpg', price: 299),
    Product(id: 'p2', name: 'แก้วน้ำสเตนเลส', image: 'assets/2.jpg', price: 399),
    Product(id: 'p3', name: 'หมวกทรงเบสบอล', image: 'assets/3.jpg', price: 259),
    Product(id: 'p4', name: 'กระเป๋าผ้าแคนวาส', image: 'assets/4.jpg', price: 199),
    Product(id: 'p5', name: 'รองเท้าผ้าใบ', image: 'assets/6.jpg', price: 799),
    Product(id: 'p6', name: 'กางเกงยีนส์ HARA', image: 'assets/10.jpg', price: 1000),
    Product(id: 'p7', name: 'เสื้อวงNIRVANA', image: 'assets/9.jpg', price: 569),
    Product(id: 'p8', name: 'เสื้อวงQUEEN', image: 'assets/8.jpg', price: 789),
    Product(id: 'p9', name: 'เสื้อCarnival', image: 'assets/7.jpg', price: 900),
    Product(id: 'p10', name: 'เสื้อเชิ้ตผู้ชาย', image: 'assets/12.jpg', price: 699),
    Product(id: 'p11', name: 'กางเกงยีนส์levis 501', image: 'assets/11.jpg', price: 1500),
    Product(id: 'p12', name: 'เสื้อวงmetallica', image: 'assets/13.jpg', price: 500),
  ];

  final Map<String, int> _cart = {};

  int _currentPage = 1;
  final int _itemsPerPage = 4;
  int get _totalPages => (_products.length / _itemsPerPage).ceil();
  List<Product> get _pagedProducts {
    final start = (_currentPage - 1) * _itemsPerPage;
    return _products.skip(start).take(_itemsPerPage).toList();
  }

  void _goPage(int page) {
    if (page < 1 || page > _totalPages) return;
    setState(() => _currentPage = page);
  }

  int get _total => _cart.entries.fold(0, (sum, e) {
        final p = _products.firstWhere((x) => x.id == e.key);
        return sum + p.price * e.value;
      });

  void _add(Product p) {
    setState(() => _cart.update(p.id, (q) => q + 1, ifAbsent: () => 1));
  }

  void _remove(Product p) {
    if (!_cart.containsKey(p.id)) return;
    setState(() {
      final q = _cart[p.id]!;
      if (q <= 1) {
        _cart.remove(p.id);
      } else {
        _cart[p.id] = q - 1;
      }
    });
  }

  void _logout() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('ออกจากระบบ'),
        content: const Text('ต้องการออกจากระบบหรือไม่?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('ยกเลิก')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('ออกจากระบบ')),
        ],
      ),
    );
    if (ok == true) {
      await _authService.signOut();
      if (!context.mounted) return;
      Navigator.pushNamedAndRemoveUntil(context, LoginPage.routeName, (route) => false);
    }
  }

  void _openCheckout() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: _cart.isEmpty
              ? const SizedBox(
                  height: 200,
                  child: Center(child: Text('ตะกร้าสินค้าว่าง')),
                )
              : _CheckoutSheet(
                  products: _products,
                  cart: _cart,
                  total: _total,
                  onClear: () => setState(() => _cart.clear()),
                ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isWide = MediaQuery.of(context).size.width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text('เลือกซื้อสินค้า'),
        actions: [
          IconButton(
            tooltip: 'โปรไฟล์ของฉัน',
            onPressed: () {
              Navigator.pushNamed(context, ProfilePage.routeName);
            },
            icon: const Icon(Icons.account_circle_outlined),
          ),
          IconButton(
            tooltip: 'ออกจากระบบ',
            onPressed: _logout,
            icon: const Icon(Icons.power_settings_new_rounded),
          ),
          Stack(
            alignment: Alignment.topRight,
            children: [
              IconButton(
                tooltip: 'ดูตะกร้า',
                onPressed: _openCheckout,
                icon: const Icon(Icons.shopping_cart_outlined),
              ),
              if (_cart.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(color: cs.error, shape: BoxShape.circle),
                    child: Text(
                      '${_cart.values.fold<int>(0, (a, b) => a + b)}',
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  ),
                ),
            ],
          )
        ],
      ),
      body: GridView.builder(
        key: ValueKey(_currentPage),
        padding: const EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: isWide ? 4 : 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: .75,
        ),
        itemCount: _pagedProducts.length,
        itemBuilder: (_, i) {
          final p = _pagedProducts[i];
          final qty = _cart[p.id] ?? 0;
          return Card(
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  const SizedBox(height: 4),
                  Expanded(child: _ProductImage(imagePath: p.image)),
                  const SizedBox(height: 8),
                  Text(
                    p.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text('${p.price} บาท'),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () => _remove(p),
                        icon: const Icon(Icons.remove_circle_outline),
                      ),
                      Expanded(
                        child: Center(
                          child: Text(qty.toString(), style: const TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ),
                      IconButton(
                        onPressed: () => _add(p),
                        icon: const Icon(Icons.add_circle_outline),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => _add(p),
                      icon: const Icon(Icons.add_shopping_cart_rounded),
                      label: const Text('หยิบใส่ตะกร้า'),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _PageNumberBar(
                totalPages: _totalPages,
                currentPage: _currentPage,
                onTap: _goPage,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Text('รวมทั้งหมด: $_total บาท',
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
                  ),
                  FilledButton.icon(
                    onPressed: _cart.isEmpty ? null : _openCheckout,
                    icon: const Icon(Icons.payment_rounded),
                    label: const Text('ชำระเงิน'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  final String imagePath;
  const _ProductImage({required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      imagePath,
      fit: BoxFit.contain,
      errorBuilder: (_, __, ___) => const Center(
        child: Icon(Icons.image_not_supported_outlined, size: 72),
      ),
    );
  }
}

class _PageNumberBar extends StatelessWidget {
  final int totalPages;
  final int currentPage;
  final ValueChanged<int> onTap;

  const _PageNumberBar({
    required this.totalPages,
    required this.currentPage,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          tooltip: 'ก่อนหน้า',
          onPressed: currentPage > 1 ? () => onTap(currentPage - 1) : null,
          icon: const Icon(Icons.chevron_left),
        ),
        Wrap(
          spacing: 8,
          children: List.generate(totalPages, (i) {
            final page = i + 1;
            final selected = page == currentPage;
            return InkWell(
              onTap: () => onTap(page),
              borderRadius: BorderRadius.circular(8),
              child: Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: selected ? cs.primary : Colors.transparent,
                  border: Border.all(color: cs.outlineVariant),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$page',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: selected ? cs.onPrimary : cs.onSurface,
                  ),
                ),
              ),
            );
          }),
        ),
        IconButton(
          tooltip: 'ถัดไป',
          onPressed: currentPage < totalPages ? () => onTap(currentPage + 1) : null,
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }
}

class _CheckoutSheet extends StatefulWidget {
  final List<Product> products;
  final Map<String, int> cart;
  final int total;
  final VoidCallback onClear;

  const _CheckoutSheet({
    required this.products,
    required this.cart,
    required this.total,
    required this.onClear,
  });

  @override
  State<_CheckoutSheet> createState() => _CheckoutSheetState();
}

class _CheckoutSheetState extends State<_CheckoutSheet> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    super.dispose();
  }

  String _genOrderId() {
    final now = DateTime.now();
    return 'ORD${now.millisecondsSinceEpoch}';
  }

  void _showOrderPreview({
    required String orderId,
    required int amount,
    required Map<String, dynamic> payload,
  }) {
    String? cartFirstImage;
    if (widget.cart.isNotEmpty) {
      final firstId = widget.cart.keys.first;
      final product = widget.products.firstWhere((p) => p.id == firstId, orElse: () => widget.products.first);
      cartFirstImage = product.image;
    }
    const fallbackImage = 'assets/5.jpg';
    final previewPath = (cartFirstImage != null && cartFirstImage.isNotEmpty) ? cartFirstImage : fallbackImage;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) {
        final cs = Theme.of(context).colorScheme;
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('ตรวจสอบคำสั่งซื้อ', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text('รหัส: $orderId'),
              const SizedBox(height: 6),
              Text('ยอดชำระ: $amount บาท', style: const TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: cs.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: cs.outlineVariant),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    previewPath,
                    height: 320,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const SizedBox(height: 320, child: Center(child: Icon(Icons.image_outlined, size: 72))),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                      label: const Text('ปิด'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        _showQrPayment(orderId: orderId, amount: amount, payload: payload);
                      },
                      icon: const Icon(Icons.qr_code_rounded),
                      label: const Text('ไปชำระเงิน (QR)'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  void _showQrPayment({
    required String orderId,
    required int amount,
    required Map<String, dynamic> payload,
  }) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => _QrPaymentSheet(
        orderId: orderId,
        amount: amount,
        qrDataString: payload.toString(),
        onPaid: () {
          Navigator.pop(context);
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('บันทึกคำสั่งซื้อแล้ว')));
          widget.onClear();
        },
      ),
    );
  }

  void _placeOrder() {
    if (!_formKey.currentState!.validate()) return;

    final orderId = _genOrderId();

    final items = widget.cart.entries.map((e) {
      final p = widget.products.firstWhere((x) => x.id == e.key);
      return {'name': p.name, 'productId': p.id, 'qty': e.value, 'price': p.price, 'total': p.price * e.value};
    }).toList();

    final payload = {'orderId': orderId, 'amount': widget.total, 'name': _nameCtrl.text.trim(), 'phone': _phoneCtrl.text.trim(), 'address': _addressCtrl.text.trim(), 'items': items};

    _showOrderPreview(orderId: orderId, amount: widget.total, payload: payload);
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.cart.entries.map((e) {
      final p = widget.products.firstWhere((x) => x.id == e.key);
      return {'name': p.name, 'qty': e.value, 'total': p.price * e.value};
    }).toList();

    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('สรุปคำสั่งซื้อ', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          ...items.map((m) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text('${m['name']} x ${m['qty']}'),
                trailing: Text('${m['total']} บาท'),
              )),
          const Divider(),
          Align(
            alignment: Alignment.centerRight,
            child: Text('รวมทั้งสิ้น: ${widget.total} บาท', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          const SizedBox(height: 12),
          Form(
            key: _formKey,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameCtrl,
                  textInputAction: TextInputAction.next,
                  decoration: const InputDecoration(labelText: 'ชื่อ-นามสกุล'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'กรอกชื่อ-นามสกุล' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _phoneCtrl,
                  textInputAction: TextInputAction.next,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'เบอร์โทร'),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) return 'กรอกเบอร์โทร';
                    final ok = RegExp(r'^[0-9+\-\s]{8,15}$').hasMatch(v.trim());
                    if (!ok) return 'รูปแบบเบอร์ไม่ถูกต้อง';
                    return null;
                  },
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: _addressCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'ที่อยู่สำหรับจัดส่ง'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'กรอกที่อยู่' : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.chevron_left_rounded),
                  label: const Text('กลับไปเลือกสินค้า'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: _placeOrder,
                  icon: const Icon(Icons.qr_code_rounded),
                  label: const Text('สั่งซื้อ/ออก QR'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _QrPaymentSheet extends StatelessWidget {
  final String orderId;
  final int amount;
  final String qrDataString;
  final VoidCallback onPaid;

  const _QrPaymentSheet({
    required this.orderId,
    required this.amount,
    required this.qrDataString,
    required this.onPaid,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('ชำระเงินด้วย QR', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Text('รหัสคำสั่งซื้อ: $orderId'),
          const SizedBox(height: 6),
          Text('ยอดชำระ: $amount บาท', style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: cs.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: cs.outlineVariant),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/5.jpg',
                height: 260,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const SizedBox(height: 260, child: Center(child: Icon(Icons.image_outlined, size: 72))),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text('หลังชำระเงินแล้ว กดปุ่มด้านล่างเพื่อยืนยัน', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                  label: const Text('ปิด'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: onPaid,
                  icon: const Icon(Icons.check_circle_rounded),
                  label: const Text('ชำระเงินแล้ว'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}