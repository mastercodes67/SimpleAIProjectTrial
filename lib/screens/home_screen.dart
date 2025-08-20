import 'package:flutter/material.dart';
import '../widgets/search_bar.dart';
import '../widgets/category_filter.dart';
import '../widgets/chat_button.dart';
import '../models/legal_qa.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'Tümü';

  final List<String> categories = [
    'Tümü',
    'Medeni Hukuk',
    'Ceza Hukuku',
    'Borçlar Hukuku',
    'İdare Hukuku',
    'Anayasa Hukuku',
    'Ticaret Hukuku',
    'İş Hukuku',
  ];

  /// Sabit kategori eşleme haritası
  final Map<String, String> categoryMap = {
    'Medeni Hukuk': 'civilLaw',
    'Ceza Hukuku': 'criminalLaw',
    'Ticaret Hukuku': 'commercialLaw',
    'Borçlar Hukuku': 'civilLaw', // borçlar hukuku medeni hukuk içinde
    'Anayasa Hukuku': 'constitutionalLaw',
    'İdare Hukuku': 'administrativeLaw',
    'İş Hukuku': 'laborLaw',
  };

  List<LegalQuestion> _getFilteredQuestions() {
    if (selectedCategory == 'Tümü') {
      return legalQuestions;
    }

    final mappedCategory = categoryMap[selectedCategory];

    // mappedCategory null dönerse boş liste dönmesi güvenli olur
    return legalQuestions.where((question) => question.category == mappedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredQuestions = _getFilteredQuestions();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Hukuki Yapay Zeka Asistanı',
          style: TextStyle(color: Colors.black87),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          const SearchBarWidget(),
          CategoryFilter(
            categories: categories,
            selectedCategory: selectedCategory,
            onCategorySelected: (category) {
              setState(() {
                selectedCategory = category;
              });
            },
          ),
          Expanded(
            child: filteredQuestions.isEmpty
                ? const Center(
              child: Text(
                'Bu kategoride soru bulunamadı.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: filteredQuestions.length,
              itemBuilder: (context, index) {
                return QuestionCard(
                  question: filteredQuestions[index],
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: const ChatButton(),
    );
  }
}

class QuestionCard extends StatelessWidget {
  final LegalQuestion question;

  const QuestionCard({Key? key, required this.question}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        title: Text(question.question),
        onTap: () {
          Navigator.pushNamed(context, '/chat', arguments: question);
        },
      ),
    );
  }
}
