import 'package:flutter/material.dart';
import '../models/legal_qa.dart';

class ChatScreen extends StatefulWidget {
  final LegalQuestion? initialQuestion;

  const ChatScreen({Key? key, this.initialQuestion}) : super(key: key);

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final List<ChatMessage> _messages = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    if (widget.initialQuestion != null) {
      _addMessage(widget.initialQuestion!.question, isUser: true);
      _addMessage(widget.initialQuestion!.answer, isUser: false);
    }
  }

  void _addMessage(String text, {required bool isUser}) {
    setState(() {
      _messages.add(ChatMessage(text: text, isUser: isUser));
    });
    _scrollToBottom();
  }

  void _handleSubmitted(String text) {
    if (text.trim().isEmpty) return;
    _messageController.clear();
    _addMessage(text, isUser: true);

    Future.delayed(const Duration(milliseconds: 500), () {
      final response = _generateResponse(text.trim());
      _addMessage(response, isUser: false);
    });
  }

  String _generateResponse(String input) {
    final question = input.toLowerCase();

    // Küçük sohbet - small talk
    if (question.contains("nasılsın") || question.contains("ne haber")) {
      return "Harikayım, teşekkür ederim! Size nasıl yardımcı olabilirim?";
    }
    if (question.contains("ne yapabilirim") || question.contains("yardım") || question.contains("nasıl çalışır")) {
      return "Bu ekranda hukuki sorularınızı yazabilir, örneğin:\n• 'Ceza hukuku nedir?'\n• 'Evlat edinme şartları nelerdir?'\nşeklinde sorular sorabilirsiniz.";
    }

    // Doğrudan eşleşme
    for (var qa in legalQuestions) {
      if (qa.question.toLowerCase() == question) {
        return qa.answer;
      }
    }

    // Anahtar kelime bazlı eşleşme
    for (var qa in legalQuestions) {
      if (question.contains("hukuk") && qa.question.toLowerCase().contains("hukuk")) return qa.answer;
      if (question.contains("boşanma") && qa.question.toLowerCase().contains("boşanma")) return qa.answer;
      if (question.contains("sözleşme") && qa.question.toLowerCase().contains("sözleşme")) return qa.answer;
    }

    // Tanınmayan input için varsayılan mesaj
    return "Bu konu hakkında daha detaylı bilgi için lütfen sorunuzu daha spesifik bir şekilde sorunuz. Örneğin:\n\n"
        "- 'Hukuk nedir?'\n"
        "- 'Ceza hukuku nedir?'\n"
        "- 'Borçlar hukuku nedir?'";
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 300), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Hukuk Asistanı', style: TextStyle(color: Colors.black87)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) => _messages[index],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  offset: const Offset(0, -2),
                  blurRadius: 4,
                  color: Colors.black.withOpacity(0.1),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      decoration: const InputDecoration(
                        hintText: 'Hukuki sorunuzu sorun...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                      ),
                      onSubmitted: _handleSubmitted,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () => _handleSubmitted(_messageController.text),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

class ChatMessage extends StatelessWidget {
  final String text;
  final bool isUser;

  const ChatMessage({Key? key, required this.text, required this.isUser}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        children: [
          if (!isUser)
            CircleAvatar(
              radius: 18,
              backgroundColor: Colors.blueAccent,
              child: const Icon(Icons.android, color: Colors.white, size: 16), // DEĞİŞTİRİLDİ!
            ),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: isUser ? Colors.blueAccent : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                text,
                style: TextStyle(
                  color: isUser ? Colors.white : Colors.black87,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          if (isUser)
            const CircleAvatar(
              radius: 18,
              backgroundColor: Colors.grey,
              child: Icon(Icons.person, color: Colors.white, size: 16),
            ),
        ],
      ),
    );
  }
}
