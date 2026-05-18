import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:flutter/foundation.dart';

class GeminiService {
  // 🔴 PUT YOUR FULL REAL KEY HERE (NOT PARTIAL)
  static const String apiKey = "AIzaSyAhyhiIkI7Zbv0IBD176x3rprVRRlEmOXE";

  static final GenerativeModel _model = GenerativeModel(
    model: 'gemini-1.5-flash',
    apiKey: apiKey,
  );

  static Future<String> getResponse(String prompt) async {
    try {
      final response = await _model.generateContent([
        Content.text(prompt),
      ]);

      final text = response.text;

      if (text == null || text.trim().isEmpty) {
        return "No response from AI";
      }

      return text;
    } catch (e) {
      debugPrint("Gemini Error: $e");
      return "AI error occurred (check API key / internet)";
    }
  }
}