import 'package:flutter/material.dart';
import 'package:quizapp/model/mcq_model.dart';

class McqCard extends StatefulWidget {
  final McqModel mcq;
  final Function(bool) onAnswered;

  const McqCard({super.key, required this.mcq, required this.onAnswered});

  @override
  State<McqCard> createState() => _McqCardState();
}

class _McqCardState extends State<McqCard> {
  int? selected;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(20), // Increase margin around the card
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15), // Rounded corners for the card
      ),
      elevation: 15, // Increase elevation to make the card stand out more
      child: Padding(
        padding: const EdgeInsets.all(20), // Increased padding inside the card
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.mcq.question,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ), // Increase font size for the question
            ),
            const SizedBox(
              height: 20,
            ), // Increased space between the question and options
            ...List.generate(widget.mcq.options.length, (i) {
              return RadioListTile<int>(
                value: i,
                groupValue: selected,
                title: Text(
                  widget.mcq.options[i],
                  style: const TextStyle(
                    fontSize: 18,
                  ), // Larger text for options
                ),
                onChanged: (val) {
                  setState(() => selected = val);
                  widget.onAnswered(val == widget.mcq.correctIndex);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}
