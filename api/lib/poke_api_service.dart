// TODO Implement this library.
import 'dart:convert';
import 'package:http/http.dart' as http;

class PokemonListItem {
  final String name;
  final String url; // ลิงก์ไปยังรายละเอียด
  PokemonListItem({required this.name, required this.url});
}

class PokemonDetail {
  final int id;
  final String name;
  final List<String> types;
  final int height; // เดซิเมตร (จาก API)
  final int weight; // เฮคโตกรัม (จาก API)
  final String? spriteUrl;

  PokemonDetail({
    required this.id,
    required this.name,
    required this.types,
    required this.height,
    required this.weight,
    required this.spriteUrl,
  });
}

class PokeApiService {
  static const String base = 'https://pokeapi.co/api/v2';

  /// ดึงรายชื่อ pokemon แบบแบ่งหน้า (สำคัญ: limit/offset)
  static Future<List<PokemonListItem>> fetchPokemonPage({int limit = 50, int offset = 0}) async {
    final uri = Uri.parse('$base/pokemon?limit=$limit&offset=$offset');
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Failed to load pokemon list (${res.statusCode})');
    }
    final data = json.decode(res.body) as Map<String, dynamic>;
    final List results = data['results'] as List;
    return results.map((e) => PokemonListItem(name: e['name'], url: e['url'])).toList();
  }

  /// ค้นหาหรือดึงตัวเดียวด้วยชื่อหรือ id (เช่น pikachu หรือ 25)
  static Future<PokemonDetail> fetchPokemon(String nameOrId) async {
    final uri = Uri.parse('$base/pokemon/$nameOrId');
    final res = await http.get(uri);
    if (res.statusCode != 200) {
      throw Exception('Not found: $nameOrId');
    }
    final data = json.decode(res.body) as Map<String, dynamic>;
    final types = (data['types'] as List)
        .map((t) => (t['type'] as Map<String, dynamic>)['name'] as String)
        .toList();

    return PokemonDetail(
      id: data['id'] as int,
      name: data['name'] as String,
      types: types,
      height: data['height'] as int,
      weight: data['weight'] as int,
      spriteUrl: ((data['sprites'] ?? {}) as Map<String, dynamic>)['front_default'] as String?,
    );
  }
}
