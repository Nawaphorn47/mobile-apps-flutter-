import 'dart:convert';
import 'package:http/http.dart' as http;

/// ดาต้าโมเดลสำหรับดอกไม้
class Flower {
  final int id;
  final String name;
  final String? latinName;
  final String? description;
  final String? imageUrl;
  final String? origin;
  final String? careLevel;
  final Map<String, dynamic> raw;

  Flower({
    required this.id,
    required this.name,
    this.latinName,
    this.description,
    this.imageUrl,
    this.origin,
    this.careLevel,
    this.raw = const {},
  });

  factory Flower.fromJson(Map<String, dynamic> json) {
    // ดึงชื่อ
    String name = (json['common_name'] ??
            json['name'] ??
            json['title'] ??
            json['commonName'] ??
            'Unknown')
        .toString();

    // ชื่อวิทยาศาสตร์
    String? latin;
    if (json['scientific_name'] is List &&
        (json['scientific_name'] as List).isNotEmpty) {
      latin = (json['scientific_name'] as List).join(', ');
    } else {
      latin = json['scientific_name']?.toString();
    }

    // คำอธิบาย (บาง API ไม่มี)
    String? desc = json['description']?.toString();

    // รูป
    String? img;
    if (json['default_image'] is Map) {
      final m = json['default_image'] as Map;
      img = (m['original_url'] ??
              m['medium_url'] ??
              m['thumbnail'] ??
              m['small_url'])
          ?.toString();
    } else if (json['image_url'] != null) {
      img = json['image_url'].toString();
    }

    // origin (อาจเป็น string หรือ list)
    String? origin;
    if (json['origin'] is List) {
      origin = (json['origin'] as List).join(', ');
    } else {
      origin = json['origin']?.toString();
    }

    // care level
    String? careLevel = json['care_level']?.toString();

    return Flower(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()) ?? 0,
      name: name,
      latinName: latin,
      description: desc,
      imageUrl: (img != null && img.isNotEmpty) ? img : null,
      origin: origin,
      careLevel: careLevel,
      raw: json,
    );
  }
}

class ApiServices {
  static const String apiKey = 'sk-UJVr68b51af3d1cd312150';
  static const String baseUrl =
      'https://perenual.com/api/v2/species-list?key=$apiKey';

  final http.Client? client;

  const ApiServices({this.client});

  http.Client get _client => client ?? http.Client();

  /// ปลอดภัยเวลา decode JSON
  dynamic _safeDecode(String body) {
    try {
      return json.decode(body);
    } catch (e) {
      throw Exception('ไม่สามารถอ่านข้อมูล JSON ได้: $e\nResponse: $body');
    }
  }

  /// ค้นหาดอกไม้
  Future<List<Flower>> search(String query) async {
    final q = query.trim();
    if (q.isEmpty) return [];

    final uri = Uri.parse(baseUrl).replace(queryParameters: {
      'key': apiKey,
      'q': q,
      'per_page': '20',
    });

    final resp =
        await _client.get(uri).timeout(const Duration(seconds: 15));

    if (resp.statusCode != 200) {
      throw Exception('โหลดข้อมูลไม่สำเร็จ (HTTP ${resp.statusCode})');
    }

    final decoded = _safeDecode(utf8.decode(resp.bodyBytes));
    if (decoded is! Map || decoded['data'] is! List) {
      throw Exception('โครงสร้างข้อมูลไม่ถูกต้อง (คาดหวัง Map{data:List})');
    }

    final list = decoded['data'] as List;
    return list
        .map<Flower>((e) => Flower.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  /// ดึงรายละเอียดของดอกไม้แต่ละชนิด
  Future<Flower> fetchDetail(int id) async {
    final detailUrl =
        'https://perenual.com/api/v2/species/details/$id?key=$apiKey';
    final uri = Uri.parse(detailUrl);

    final resp =
        await _client.get(uri).timeout(const Duration(seconds: 15));

    if (resp.statusCode != 200) {
      throw Exception('โหลดข้อมูลไม่สำเร็จ (HTTP ${resp.statusCode})');
    }

    final decoded = _safeDecode(utf8.decode(resp.bodyBytes));
    if (decoded is! Map) {
      throw Exception('โครงสร้างข้อมูลไม่ถูกต้อง (คาดหวัง Map)');
    }

    return Flower.fromJson(decoded as Map<String, dynamic>);

  }
}


