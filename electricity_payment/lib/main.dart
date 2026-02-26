import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:electricity_payment/ElectricityPaymentModel.dart';
import 'package:intl/intl.dart';
import 'databaseHelper.dart';
import 'paymentEntry.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Local Persistence',
      theme: ThemeData(
        useMaterial3: true,
        bottomAppBarTheme: BottomAppBarTheme(color: Colors.blue),
      ),
      home: MyHomePage(title: 'Electricity Payments'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<ElectricityPaymentModel> paymentItems = [];
  List<ElectricityPaymentModel> filteredPaymentItems = [];
  TextEditingController searchController = TextEditingController();
  bool isSearching = false;

  @override
  void initState() {
    super.initState();
    searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    searchController.removeListener(_onSearchChanged);
    searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    if (searchController.text.isEmpty) {
      setState(() {
        filteredPaymentItems = List.from(paymentItems);
      });
    } else {
      setState(() {
        filteredPaymentItems =
            paymentItems.where((payment) {
              return payment.month.toLowerCase().contains(
                    searchController.text.toLowerCase(),
                  ) ||
                  payment.paymentDate.toLowerCase().contains(
                    searchController.text.toLowerCase(),
                  ) ||
                  payment.note.toLowerCase().contains(
                    searchController.text.toLowerCase(),
                  ) ||
                  payment.unitsUsed.toString().contains(
                    searchController.text,
                  ) ||
                  payment.amountPaid.toString().contains(searchController.text);
            }).toList();
      });
    }
  }

  void _toggleSearch() {
    setState(() {
      isSearching = !isSearching;
      if (!isSearching) {
        searchController.clear();
        filteredPaymentItems = List.from(paymentItems);
      }
    });
  }

  Future<bool> _showDeleteConfirmationDialog(
    ElectricityPaymentModel payment,
  ) async {
    return await showDialog<bool>(
          context: context,
          barrierDismissible: false,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Row(
                children: [
                  Icon(Icons.warning, color: Colors.red, size: 24),
                  SizedBox(width: 8),
                  Text('ยืนยันการลบ'),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('คุณต้องการลบข้อมูลการชำระเงินนี้หรือไม่?'),
                  SizedBox(height: 12),
                  Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'เดือน: ${payment.month}',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text('วันที่ชำระ: ${payment.paymentDate}'),
                        Text('หน่วยที่ใช้: ${payment.unitsUsed} หน่วย'),
                        Text('จำนวนเงิน: ${payment.amountPaid} บาท'),
                        Text('ช่องทาง: ${payment.note}'),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  style: TextButton.styleFrom(foregroundColor: Colors.grey),
                  onPressed: () {
                    Navigator.of(context).pop(false);
                  },
                  child: Text('ยกเลิก'),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop(true);
                  },
                  child: Text('ลบ'),
                ),
              ],
            );
          },
        ) ??
        false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            isSearching
                ? TextField(
                  controller: searchController,
                  autofocus: true,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'ค้นหาข้อมูลการชำระเงิน...',
                    hintStyle: TextStyle(color: Colors.white70),
                    border: InputBorder.none,
                  ),
                )
                : Center(
                  child: Text(widget.title, style: TextStyle(fontSize: 18)),
                ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(isSearching ? Icons.close : Icons.search),
            onPressed: _toggleSearch,
          ),
        ],
      ),
      body: StreamBuilder(
        stream: DatabaseHelper().getStreamPayments(),
        builder: (BuildContext context, AsyncSnapshot<QuerySnapshot> snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.data!.docs.isEmpty) {
            return Center(child: Text('No payments found.'));
          }
          return _buildListView(snapshot);
        },
      ),
      bottomNavigationBar: BottomAppBar(
        shape: CircularNotchedRectangle(),
        child: Padding(padding: const EdgeInsets.all(24.0)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        shape: CircleBorder(),
        tooltip: 'Add Electricity Payment Entry',
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder:
                  (context) => PaymentEntry(
                    action: 'add',
                    payment: ElectricityPaymentModel(
                      userId: 'U001',
                      month: DateFormat('MMMM yyyy').format(DateTime.now()),
                      unitsUsed: 0,
                      amountPaid: 0.0,
                      paymentDate: DateFormat(
                        'dd MMMM yyyy',
                      ).format(DateTime.now()),
                      note: '',
                    ),
                  ),
            ),
          );
        },
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildListView(AsyncSnapshot snapshot) {
    paymentItems.clear();
    for (var doc in snapshot.data!.docs) {
      paymentItems.add(
        ElectricityPaymentModel(
          userId: doc.get('userId'),
          month: doc.get('month'),
          unitsUsed: doc.get('unitsUsed'),
          amountPaid: doc.get('amountPaid').toDouble(),
          paymentDate: doc.get('paymentDate'),
          note: doc.get('note'),
          referenceId: doc.id,
        ),
      );
    }

    // Sort the payment items by month
    paymentItems.sort((a, b) => a.month.compareTo(b.month));

    // Initialize filtered list if empty or apply search filter
    if (searchController.text.isEmpty) {
      filteredPaymentItems = List.from(paymentItems);
    } else {
      filteredPaymentItems =
          paymentItems.where((payment) {
            return payment.month.toLowerCase().contains(
                  searchController.text.toLowerCase(),
                ) ||
                payment.paymentDate.toLowerCase().contains(
                  searchController.text.toLowerCase(),
                ) ||
                payment.note.toLowerCase().contains(
                  searchController.text.toLowerCase(),
                ) ||
                payment.unitsUsed.toString().contains(searchController.text) ||
                payment.amountPaid.toString().contains(searchController.text);
          }).toList();
    }

    return ListView.separated(
      itemCount: filteredPaymentItems.length,
      itemBuilder: (BuildContext context, int index) {
        String titleDate = filteredPaymentItems[index].paymentDate;
        String subtitle =
            "หน่วยที่ใช้ ${filteredPaymentItems[index].unitsUsed} หน่วย, ${filteredPaymentItems[index].amountPaid} บาท\n${filteredPaymentItems[index].note}";

        return Dismissible(
          key: Key(filteredPaymentItems[index].referenceId ?? 'item_$index'),
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerLeft,
            padding: EdgeInsets.only(left: 16.0),
            child: Icon(Icons.delete, color: Colors.white),
          ),
          secondaryBackground: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.delete, color: Colors.white),
          ),
          confirmDismiss: (direction) async {
            return await _showDeleteConfirmationDialog(
              filteredPaymentItems[index],
            );
          },
          child: ListTile(
            leading: Column(
              children: <Widget>[
                Text(
                  filteredPaymentItems[index].month
                      .substring(0, 3)
                      .toUpperCase(),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16.0,
                    color: Colors.blue,
                  ),
                ),
                Icon(Icons.electric_bolt, color: Colors.orange, size: 18.0),
              ],
            ),
            title: Text(
              titleDate,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(subtitle),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => PaymentEntry(
                        action: 'edit',
                        payment: filteredPaymentItems[index],
                      ),
                ),
              );
            },
          ),
          onDismissed: (direction) {
            DatabaseHelper().deletePayment(
              filteredPaymentItems[index].referenceId!,
            );
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Payment deleted'),
                duration: Duration(seconds: 2),
              ),
            );
          },
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return Divider(color: Colors.grey);
      },
    );
  }
}
