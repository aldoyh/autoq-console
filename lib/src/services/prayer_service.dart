import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/prayer_time.dart';

class PrayerService {
  final String _apiUrl =
      'http://api.aladhan.com/v1/timingsByCity?city=Manama&country=Bahrain&method=4';

  Future<PrayerTimes> fetchPrayerTimes() async {
    final response = await http.get(Uri.parse(_apiUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return PrayerTimes.fromMap(data['data']['timings']);
    } else {
      throw Exception('Failed to load prayer times');
    }
  }
}
