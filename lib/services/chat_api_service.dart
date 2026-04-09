import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:think_ai/model/chat_response_model.dart';

class ChatApiService {
  final String apiKey;

  ChatApiService({required this.apiKey});

  Future<ChatResponseModel> sendMessage({
    required String message,
    required List<Map<String, dynamic>> history,
  }) async {
    final url = Uri.parse(
      'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=$apiKey',
    );

    // Convert your app history into plain conversation text
    final historyText = history
        .map((e) => '${e['role']}: ${e['content']}')
        .join('\n');

    final prompt = '''
You are Think AI.

Always format your response in clean Markdown:
- Use short headings with ## when needed
- Use bullet points for lists
- Use numbered steps for processes
- Put code inside triple backticks with the correct language
- Keep paragraphs short
- Separate explanation and code clearly
- Never dump everything into one long paragraph

Conversation history:
$historyText

User: $message
''';

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {"text": prompt}
            ]
          }
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final reply =
          data['candidates']?[0]?['content']?['parts']?[0]?['text'] ??
              'No response found';

      return ChatResponseModel(reply: reply);
    } else {
      throw Exception('Failed: ${response.body}');
    }
  }
}