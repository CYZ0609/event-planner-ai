import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  static const String firebaseAIApiUrl = "https://generatetext-csh2c2ndva-uc.a.run.app";

  static Future<Map<String, dynamic>> generateSuggestion(String prompt) async {
    try {
      final response = await http.post(
        Uri.parse(firebaseAIApiUrl),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"prompt": "Return JSON for event planning: $prompt"}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final cleanJson = data['result'].toString().replaceAll('```json', '').replaceAll('```', '').trim();
        return jsonDecode(cleanJson);
      } else {
        return _getFallbackData();
      }
    } catch (e) {
      return _getFallbackData();
    }
  }

  static Map<String, dynamic> _getFallbackData() {
    return {
      "title": "AI Event Plan (Fallback)",
      "schedule": [
        "09:00 AM - Registration & Welcome",
        "10:30 AM - Main Event Activities",
        "01:00 PM - Closing & Networking"
      ],
      "marketing": [
        "Social media teasers",
        "Campus digital posters",
      ],
      "checklist": [
        "Confirm venue and AV setup",
        "Prepare budget and catering",
      ]
    };
  }
}