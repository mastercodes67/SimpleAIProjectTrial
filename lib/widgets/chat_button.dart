import 'package:flutter/material.dart';

class ChatButton extends StatelessWidget {
  const ChatButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      onPressed: () {
        Navigator.pushNamed(context, '/chat');
      },
      icon: const Icon(Icons.chat_bubble_outline),
      label: const Text('AI ile Sohbet'),
      backgroundColor: Theme.of(context).primaryColor,
    );
  }
} 