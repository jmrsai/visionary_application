import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:visionary_app/services/ai_service.dart';
import 'package:visionary_app/models/user_profile.dart';

class AISymptomCheckerScreen extends StatefulWidget {
  @override
  _AISymptomCheckerScreenState createState() => _AISymptomCheckerScreenState();
}

class _AISymptomCheckerScreenState extends State<AISymptomCheckerScreen> {
  final TextEditingController _controller = TextEditingController();
  final AIService _aiService = AIService();
  final List<Map<String, String>> _conversation = [];
  bool _isLoading = false;

  Future<void> _analyzeSymptoms() async {
    final symptoms = _controller.text.trim();
    if (symptoms.isEmpty) return;

    setState(() {
      _isLoading = true;
      _conversation.add({'role': 'user', 'content': symptoms});
      _controller.clear();
    });

    final userProfile = Provider.of<UserProfileProvider>(context, listen: false).profile;
    final userType = userProfile?.userType.toString().split('.').last ?? 'general';
    
    final response = await _aiService.analyzeSymptoms(symptoms, userType);
    
    setState(() {
      _conversation.add({'role': 'assistant', 'content': response});
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AI Symptom Checker'),
        backgroundColor: Colors.green.shade700,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: _conversation.length,
              itemBuilder: (context, index) {
                final message = _conversation[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 12),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: message['role'] == 'user'
                        ? Colors.blue.shade100
                        : Colors.green.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message['role'] == 'user' ? 'You' : 'Visionary AI',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: message['role'] == 'user'
                              ? Colors.blue.shade800
                              : Colors.green.shade800,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(message['content']!),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey.shade300)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Describe your eye symptoms...',
                      border: OutlineInputBorder(),
                    ),
                    maxLines: 3,
                    onSubmitted: (_) => _analyzeSymptoms(),
                  ),
                ),
                SizedBox(width: 8),
                _isLoading
                    ? CircularProgressIndicator()
                    : IconButton(
                        icon: Icon(Icons.send, color: Colors.blue),
                        onPressed: _analyzeSymptoms,
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
