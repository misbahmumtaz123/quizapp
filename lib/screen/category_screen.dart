import 'package:flutter/material.dart';
import 'package:quizapp/provider/mcq_provider.dart'; // Assuming this has the MCQ data model
import 'practice_screen.dart'; // Practice screen to attempt questions

class CategoryScreen extends StatelessWidget {
  final String category;

  const CategoryScreen({required this.category, super.key});

  @override
  Widget build(BuildContext context) {
    // Get the MCQ provider and fetch the questions for the selected category
    final mcqProvider = McqProvider();
    final mcqs = mcqProvider.getByCategory(category);

    return Scaffold(
      appBar: AppBar(
        title: Text(category), // Set the title as the selected category
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: mcqs.isEmpty
            ? const Center(
                child: Text(
                  'No questions available for this category.',
                  style: TextStyle(fontSize: 18),
                ),
              )
            : ListView.builder(
                itemCount: mcqs.length,
                itemBuilder: (context, index) {
                  final mcq = mcqs[index];
                  return ListTile(
                    title: Text(mcq.question),
                    subtitle: Text('Tap to attempt'),
                    onTap: () {
                      // Navigate to the Practice screen for this question
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PracticeScreen(mcq: mcq),
                        ),
                      );
                    },
                  );
                },
              ),
      ),
    );
  }
}
