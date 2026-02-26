import 'package:flutter/material.dart';
import 'poke_api_service.dart';

void main() {
  runApp(const PokeApp());
}

class PokeApp extends StatelessWidget {
  const PokeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final seed = const Color(0xFF5B86E5);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PokéAPI Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: seed),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.black87,
          titleTextStyle: TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
        ),
        cardTheme: CardThemeData(
          color: Colors.white.withOpacity(0.92),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white.withOpacity(0.95),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE6E9EF)),
          ),
        ),
      ),
      home: const PokeHomePage(),
    );
  }
}

class PokeHomePage extends StatefulWidget {
  const PokeHomePage({super.key});

  @override
  State<PokeHomePage> createState() => _PokeHomePageState();
}

class _PokeHomePageState extends State<PokeHomePage> {
  final _searchCtrl = TextEditingController();
  final _scroll = ScrollController();
  final _items = <PokemonListItem>[];

  bool _loadingList = false;
  int _offset = 0;
  static const _limit = 50;

  @override
  void initState() {
    super.initState();
    _loadPage();
    _scroll.addListener(() {
      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200 &&
          !_loadingList) {
        _loadPage();
      }
    });
  }

  Future<void> _loadPage() async {
    setState(() => _loadingList = true);
    try {
      final page = await PokeApiService.fetchPokemonPage(
        limit: _limit,
        offset: _offset,
      );
      setState(() {
        _items.addAll(page);
        _offset += _limit;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('โหลดรายการไม่สำเร็จ: $e')));
      }
    } finally {
      if (mounted) setState(() => _loadingList = false);
    }
  }

  Widget _background(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  cs.primary.withOpacity(0.10),
                  cs.tertiary.withOpacity(0.09),
                  Colors.white,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        Positioned(
          top: -60,
          right: -30,
          child: _softCircle(cs.primaryContainer.withOpacity(0.35), 180),
        ),
        Positioned(
          bottom: -50,
          left: -30,
          child: _softCircle(cs.secondaryContainer.withOpacity(0.35), 160),
        ),
      ],
    );
  }

  Widget _softCircle(Color c, double s) => Container(
    width: s,
    height: s,
    decoration: BoxDecoration(
      color: c,
      shape: BoxShape.circle,
      boxShadow: [
        BoxShadow(color: c.withOpacity(0.45), blurRadius: 60, spreadRadius: 10),
      ],
    ),
  );

  Future<void> _openDetail(String nameOrId) async {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => FutureBuilder<PokemonDetail>(
        future: PokeApiService.fetchPokemon(nameOrId.toLowerCase()),
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            );
          }
          if (snap.hasError) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: Text('ดึงรายละเอียดไม่สำเร็จ: ${snap.error}'),
              ),
            );
          }
          final p = snap.data!;
          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 4),
                ListTile(
                  leading: CircleAvatar(
                    radius: 28,
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.primaryContainer,
                    backgroundImage: p.spriteUrl != null
                        ? NetworkImage(p.spriteUrl!)
                        : null,
                    child: p.spriteUrl == null
                        ? const Icon(Icons.catching_pokemon)
                        : null,
                  ),
                  title: Text(
                    '#${p.id}  ${p.name.toUpperCase()}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  subtitle: Text('types: ${p.types.join(", ")}'),
                ),
                const Divider(),
                Row(
                  children: [
                    _statTile(
                      'Height',
                      '${p.height / 10} m',
                    ), // API หน่วยเดซิเมตร
                    const SizedBox(width: 12),
                    _statTile(
                      'Weight',
                      '${p.weight / 10} kg',
                    ), // API หน่วยเฮคโตกรัม
                  ],
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'แสดงผลลัพธ์แบบย่อ (ข้อมูลสำคัญเท่านั้น)',
                    style: TextStyle(color: Colors.black.withOpacity(0.6)),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _statTile(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.04),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(value, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('PokéAPI Demo')),
      body: Stack(
        children: [
          _background(context),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _searchCtrl,
                        decoration: const InputDecoration(
                          hintText: 'ค้นหา (เช่น pikachu หรือ 25)',
                          prefixIcon: Icon(Icons.search),
                        ),
                        onSubmitted: (v) {
                          if (v.trim().isNotEmpty) _openDetail(v.trim());
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: () {
                        final v = _searchCtrl.text.trim();
                        if (v.isNotEmpty) _openDetail(v);
                      },
                      child: const Text('ค้นหา'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    setState(() {
                      _items.clear();
                      _offset = 0;
                    });
                    await _loadPage();
                  },
                  child: ListView.builder(
                    controller: _scroll,
                    itemCount: _items.length + 1,
                    itemBuilder: (context, i) {
                      if (i == _items.length) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          child: Center(
                            child: _loadingList
                                ? const CircularProgressIndicator()
                                : Text('โหลดแล้ว ${_items.length} รายการ'),
                          ),
                        );
                      }
                      final item = _items[i];
                      return Card(
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: cs.primaryContainer,
                            child: const Icon(Icons.catching_pokemon),
                          ),
                          title: Text(
                            item.name.toUpperCase(),
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(item.url),
                          trailing: FilledButton.tonal(
                            onPressed: () => _openDetail(item.name),
                            child: const Text('ดู'),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
