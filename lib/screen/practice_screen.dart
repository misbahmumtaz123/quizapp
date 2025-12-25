import 'package:flutter/material.dart';
import 'package:quizapp/model/mcq_model.dart';

class PracticeScreen extends StatefulWidget {
  final McqModel mcq;

  const PracticeScreen({required this.mcq, super.key});

  @override
  _PracticeScreenState createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  int? _selectedOption;
  bool _isAnswered = false;

  // Function to check the answer
  void _checkAnswer() {
    setState(() {
      _isAnswered = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final mcq = widget.mcq;

    return Scaffold(
      appBar: AppBar(title: Text('Question: ${mcq.question}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(mcq.question, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            ...List.generate(
              mcq.options.length,
              (index) => RadioListTile<int>(
                title: Text(mcq.options[index]),
                value: index,
                groupValue: _selectedOption,
                onChanged: _isAnswered
                    ? null
                    : (value) {
                        setState(() {
                          _selectedOption = value;
                        });
                      },
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isAnswered
                  ? null
                  : () {
                      _checkAnswer();
                    },
              child: const Text('Submit'),
            ),
            if (_isAnswered)
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Text(
                  _selectedOption == mcq.correctIndex
                      ? 'Correct Answer!'
                      : 'Incorrect Answer. The correct answer was: ${mcq.options[mcq.correctIndex]}',
                  style: TextStyle(
                    color: _selectedOption == mcq.correctIndex
                        ? Colors.green
                        : Colors.red,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
