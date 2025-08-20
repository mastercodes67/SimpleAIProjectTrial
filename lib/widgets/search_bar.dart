import 'package:flutter/material.dart';
import '../models/legal_qa.dart';

class SearchBarWidget extends StatelessWidget {
  const SearchBarWidget({Key? key}) : super(key: key);

  void _handleSearch(BuildContext context, String query) {
    if (query.isEmpty) return;

    // Find matching questions
    final matchingQuestions = legalQuestions.where((q) {
      final questionLower = q.question.toLowerCase();
      final queryLower = query.toLowerCase();
      return questionLower.contains(queryLower);
    }).toList();

    // If there's an exact match, navigate to chat with that question
    final exactMatch = matchingQuestions.firstWhere(
      (q) => q.question.toLowerCase() == query.toLowerCase(),
      orElse: () => matchingQuestions.isNotEmpty ? matchingQuestions.first : legalQuestions.first,
    );

    Navigator.pushNamed(context, '/chat', arguments: exactMatch);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: TextField(
        decoration: InputDecoration(
          hintText: 'Hukuki bilgi ara...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.grey[100],
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
        style: const TextStyle(fontSize: 16),
        onSubmitted: (value) => _handleSearch(context, value),
      ),
    );
  }
} 