import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:quizapp/provider/progress_provider.dart'; // Import the ProgressProvider

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = context.watch<ProgressProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Progress')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Display the progress details
            Text(
              'Attempted: ${progress.attempted}',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Correct: ${progress.correct}',
              style: const TextStyle(fontSize: 18),
            ),
            Text(
              'Accuracy: ${progress.accuracy.toStringAsFixed(1)}%',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            // Pie chart displaying the progress (wrapped inside SizedBox to constrain its size)
            _buildPieChart(progress),
          ],
        ),
      ),
    );
  }

  // Function to build the pie chart using fl_chart
  Widget _buildPieChart(ProgressProvider progress) {
    return SizedBox(
      width: 200, // Specify the width of the chart
      height: 200, // Specify the height of the chart
      child: PieChart(
        PieChartData(
          sectionsSpace: 4,
          centerSpaceRadius: 40,
          sections: [
            // Correct answers section (green)
            PieChartSectionData(
              value: progress.correct.toDouble(),
              title: '${progress.correct}',
              color: Colors.green,
              radius: 50,
              titleStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            // Incorrect answers section (red)
            PieChartSectionData(
              value: progress.attempted - progress.correct.toDouble(),
              title: '${progress.attempted - progress.correct}',
              color: Colors.red,
              radius: 50,
              titleStyle: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
