import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class OpenAIService {
  // Replace with your API key for testing.
  // Later we'll move this to secure storage.
  static const String apiKey = "";

  Future<String> explainVerse({
    required String sanskrit,
    required String translation,
    required int chapter,
    required int verse,
    String languageCode = 'en',
  }) async {
    const url = "https://api.openai.com/v1/chat/completions";

    final language = switch (languageCode) {
      'te' => 'Telugu',
      'hi' => 'Hindi',
      'sa' => 'Sanskrit',
      _ => 'English',
    };

    final prompt =
        """
You are an expert teacher of the Bhagavad Gita.

Explain Bhagavad Gita Chapter $chapter Verse $verse.

Sanskrit:
$sanskrit

Translation:
$translation

Use these section headings, translated into $language:

Simple Meaning

Life Lesson

Modern Example

Reflection

Write the explanation in $language using simple, inspiring language.
""";
    try {
      debugPrint("Calling OpenAI...");
      final response = await http.post(
        Uri.parse(url),
        headers: {
          "Authorization": "Bearer $apiKey",
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "model": "gpt-4.1-mini",
          "messages": [
            {"role": "user", "content": prompt},
          ],
          "temperature": 0.7,
        }),
      );
      debugPrint("Status Code: ${response.statusCode}");
      debugPrint(response.body);

      if (response.statusCode != 200) {
        throw Exception(response.body);
      }

      final data = jsonDecode(response.body);

      return data["choices"][0]["message"]["content"];
    } catch (e) {
      debugPrint("Error calling OpenAI: $e");
      rethrow;
    }
  }
}
