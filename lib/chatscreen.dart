import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

const String apiKey = 'AIzaSyAWBdKUGfnVencS3LsCufkMkZ2kyDMC4SQ';
const String model = 'gemini-2.5-pro';
final String apiUrl =
    'https://generativelanguage.googleapis.com/v1beta/models/$model:generateContent?key=$apiKey';

// Fonction API
Future<String> getChatbotResponse(String query) async {
  try {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {"text": query},
            ],
          },
        ],
        "generationConfig": {"temperature": 0.9, "maxOutputTokens": 2048},
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final text = (data['candidates'] as List?)?.first['content']?['parts']?.first['text'];
      if (text != null && text.isNotEmpty) return text;
      throw Exception('Invalid response format from Gemini API');
    } else {
      throw Exception('Failed to load response from Gemini API');
    }
  } catch (e) {
    return 'Erreur API: $e';
  }
}

// Interface Chat
class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  _ChatPageState createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  List<Map<String, String>> messages = [];
  bool _isLoading = false;

  void _sendMessage() async {
    if (_controller.text.trim().isEmpty) return;
    final userText = _controller.text.trim();

    setState(() {
      messages.add({'text': userText, 'sender': 'user'});
      _isLoading = true;
    });

    _controller.clear();

    final response = await getChatbotResponse(userText);

    setState(() {
      messages.add({'text': response, 'sender': 'bot'});
      _isLoading = false;
    });

    // Scroll automatique vers le bas
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent + 60,
      duration: Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AI Chatbot (Gemini)')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              itemCount: messages.length,
              itemBuilder: (context, index) {
                final isUser = messages[index]['sender'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: isUser ? const Color.fromARGB(255, 66, 35, 240) : Colors.grey[300],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      messages[index]['text'] ?? "",
                      style: TextStyle(color: isUser ? Colors.white : Colors.black),
                    ),
                  ),
                );
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                "le bot écrit ...",
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Tape ton message...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                IconButton(icon: const Icon(Icons.send), onPressed: _sendMessage),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
