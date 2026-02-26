
/// This file previously handled geo-location.
/// For the flower-search app, we repurpose it as a tiny helper to normalize queries.
/// - Translate a few common Thai flower names to English keywords
/// - Trim/clean user input
class QueryHelper {
  static final Map<String, String> _thToEn = {
    'กุหลาบ': 'rose',
    'ทิวลิป': 'tulip',
    'กล้วยไม้': 'orchid',
    'บัว': 'lotus',
    'ทานตะวัน': 'sunflower',
    'มะลิ': 'jasmine',
    'คาร์เนชั่น': 'carnation',
    'เดซี่': 'daisy',
    'ไฮเดรนเยีย': 'hydrangea',
    'ลิลลี่': 'lily',
  };

  /// Convert Thai common names to an English keyword that the API is likely to recognize.
  /// If there is no mapping, just return the original.
  static String normalize(String input) {
    final t = input.trim();
    if (t.isEmpty) return '';
    final key = t.replaceAll(' ', '').toLowerCase();
    // Try exact match without spaces
    for (final entry in _thToEn.entries) {
      final k = entry.key.replaceAll(' ', '').toLowerCase();
      if (key == k) return entry.value;
    }
    // Fallback: if contains a known Thai word, use its mapped EN
    for (final entry in _thToEn.entries) {
      if (t.contains(entry.key)) return entry.value;
    }
    return t;
  }
}
