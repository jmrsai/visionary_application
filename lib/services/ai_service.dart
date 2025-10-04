import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  static const String _baseUrl = 'https://oi-server.onrender.com/chat/completions';
  static const Map<String, String> _headers = {
    'CustomerId': '',
    'Content-Type': 'application/json',
    'Authorization': 'Bearer xxx',
  };

  Future<String> analyzeSymptoms(String symptoms, String userType) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: _headers,
        body: json.encode({
          'model': 'openrouter/claude-sonnet-4',
          'messages': [
            {
              'role': 'system',
              'content': 'You are an AI eye health specialist. Analyze these symptoms for a $userType user. '
                  'Provide specific advice tailored to their profile. Always recommend professional consultation.',
            },
            {
              'role': 'user',
              'content': symptoms,
            }
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['choices'][0]['message']['content'];
      } else {
        throw Exception('AI service error: ${response.statusCode}');
      }
    } catch (e) {
      return 'Sorry, I encountered an error. Please try again later. Error: ${e.toString()}';
    }
  }

  Future<String> analyzeVisionTestResults(Map<String, dynamic> results) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: _headers,
        body: json.encode({
          'model': 'openrouter/claude-sonnet-4',
          'messages': [
            {
              'role': 'system',
              'content': 'Analyze these vision test results and provide a professional assessment. '
                  'Include recommendations and when to see an optometrist.',
            },
            {
              'role': 'user',
              'content': json.encode(results),
            }
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return data['choices'][0]['message']['content'];
      } else {
        throw Exception('AI analysis error: ${response.statusCode}');
      }
    } catch (e) {
      return 'Unable to analyze results at this time. Please try again.';
    }
  }
}
