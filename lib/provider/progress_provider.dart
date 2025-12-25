import 'package:flutter/material.dart';

class ProgressProvider with ChangeNotifier {
  int attempted = 0;
  int correct = 0;

  void update(bool isCorrect) {
    attempted++;
    if (isCorrect) correct++;
    notifyListeners();
  }

  double get accuracy => attempted == 0 ? 0 : (correct / attempted) * 100;
}
