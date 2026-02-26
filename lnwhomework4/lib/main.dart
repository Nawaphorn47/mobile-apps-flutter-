import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Homework 4 - Drag & Drop Sum',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      home: const DragDropSumPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DragDropSumPage extends StatefulWidget {
  const DragDropSumPage({super.key});

  @override
  State<DragDropSumPage> createState() => _DragDropSumPageState();
}

class _DragDropSumPageState extends State<DragDropSumPage> {
  final List<int> values = [10, 20, 50, 100, 150];
  int sum = 0;
  String lastAction = '';
  final List<String> history = [];

  void _applyAdd(int v) {
    setState(() {
      sum += v;
      lastAction = '+$v';
      history.insert(0, lastAction);
    });
  }

  void _applySubtract(int v) {
    setState(() {
      sum -= v;
      lastAction = '-$v';
      history.insert(0, lastAction);
    });
  }

  Widget _buildDraggable(int v) {
    return Draggable<int>(
      data: v,
      feedback: Material(
        color: Colors.transparent,
        child: _valueChip(v, isFeedback: true),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: _valueChip(v)),
      child: _valueChip(v),
    );
  }

  Widget _valueChip(int v, {bool isFeedback = false}) {
    return Container(
      width: 72,
      height: 72,
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: isFeedback ? Colors.purple.shade200 : Colors.purple.shade50,
        borderRadius: BorderRadius.circular(12),
        boxShadow: isFeedback
            ? [BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 4))]
            : [],
        border: Border.all(color: Colors.purple.shade200),
      ),
      alignment: Alignment.center,
      child: Text(
        '$v',
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildTarget({required String label, required Color color, required void Function(int) onAccept}) {
    return DragTarget<int>(
      onWillAccept: (data) => true,
      onAccept: (data) => onAccept(data),
      builder: (context, candidateData, rejectedData) {
        final isActive = candidateData.isNotEmpty;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 140,
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isActive ? color.withOpacity(0.9) : color.withOpacity(0.7),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: color),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Icon(isActive ? Icons.touch_app : Icons.arrow_downward, size: 28),
              if (isActive) const SizedBox(height: 6),
              if (isActive)
                const Text('วางที่นี่', style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic)),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('การบ้าน #4 — Drag & Drop (Add / Subtract)'),
        actions: [
          IconButton(
            tooltip: 'รีเซ็ต',
            onPressed: () {
              setState(() {
                sum = 0;
                lastAction = '';
                history.clear();
              });
            },
            icon: const Icon(Icons.refresh),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Draggable values row
            SizedBox(
              height: 110,
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: values.map((v) => _buildDraggable(v)).toList(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Targets: Subtract and Add
            Expanded(
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        _buildTarget(
                          label: 'ลบจากผลรวม (Subtract)',
                          color: Colors.redAccent,
                          onAccept: _applySubtract,
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: Card(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text('ผลรวมปัจจุบัน', style: TextStyle(fontSize: 16)),
                                  const SizedBox(height: 8),
                                  Text(
                                    '$sum',
                                    style: TextStyle(
                                        fontSize: 44,
                                        fontWeight: FontWeight.bold,
                                        color: sum >= 0 ? Colors.green.shade700 : Colors.red.shade700),
                                  ),
                                  const SizedBox(height: 8),
                                  if (lastAction.isNotEmpty)
                                    Text('ล่าสุด: $lastAction', style: const TextStyle(fontSize: 14, fontStyle: FontStyle.italic)),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      children: [
                        _buildTarget(
                          label: 'บวกกับผลรวม (Add)',
                          color: Colors.green,
                          onAccept: _applyAdd,
                        ),

                        const SizedBox(height: 8),
                        Expanded(
                          child: Card(
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  const Text('ประวัติการกระทำ', style: TextStyle(fontSize: 16)),
                                  const SizedBox(height: 8),
                                  Expanded(
                                    child: history.isEmpty
                                        ? const Center(child: Text('ยังไม่มีการลาก-วาง'))
                                        : ListView.builder(
                                            itemCount: history.length,
                                            itemBuilder: (context, index) {
                                              final h = history[index];
                                              final isAdd = h.startsWith('+');
                                              return ListTile(
                                                dense: true,
                                                leading: CircleAvatar(
                                                  backgroundColor: isAdd ? Colors.green.shade200 : Colors.red.shade200,
                                                  child: Text(h),
                                                ),
                                                title: Text(h),
                                              );
                                            },
                                          ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Footer / hint
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                'ลากตัวเลขด้านบนไปวางที่กล่องสีแดงเพื่อ "ลบ" หรือวางที่กล่องสีเขียวเพื่อ "บวก" ผลรวมจะอัปเดตทันที',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13, color: Colors.black54),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
