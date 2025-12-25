import 'package:flutter/material.dart';
import 'package:quizapp/model/mcq_model.dart';

class McqProvider with ChangeNotifier {
  final List<McqModel> _mcqs = [
    // ================= FLUTTER (10) =================
    McqModel(
      id: 'F1',
      category: 'Flutter',
      question: 'What is Flutter?',
      options: ['SDK', 'IDE', 'Language', 'Database'],
      correctIndex: 0,
    ),
    McqModel(
      id: 'F2',
      category: 'Flutter',
      question: 'Flutter uses which language?',
      options: ['Java', 'Kotlin', 'Dart', 'Swift'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'F3',
      category: 'Flutter',
      question: 'Who developed Flutter?',
      options: ['Apple', 'Google', 'Facebook', 'Microsoft'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'F4',
      category: 'Flutter',
      question: 'Which widget is immutable?',
      options: [
        'StatefulWidget',
        'StatelessWidget',
        'InheritedWidget',
        'StreamBuilder',
      ],
      correctIndex: 1,
    ),
    McqModel(
      id: 'F5',
      category: 'Flutter',
      question: 'Which widget handles scrolling?',
      options: ['Row', 'Column', 'ListView', 'Stack'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'F6',
      category: 'Flutter',
      question: 'Hot Reload does what?',
      options: ['Restarts app', 'Refreshes UI', 'Stops app', 'Clears cache'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'F7',
      category: 'Flutter',
      question: 'Entry point of Flutter app?',
      options: ['app.dart', 'home.dart', 'main.dart', 'index.dart'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'F8',
      category: 'Flutter',
      question: 'Which widget provides app structure?',
      options: ['Container', 'Scaffold', 'Text', 'Padding'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'F9',
      category: 'Flutter',
      question: 'Which package is used for state management?',
      options: ['path', 'provider', 'intl', 'http'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'F10',
      category: 'Flutter',
      question: 'Which widget is used for images?',
      options: ['Image', 'Photo', 'Icon', 'Picture'],
      correctIndex: 0,
    ),

    // ================= PYTHON (10) =================
    McqModel(
      id: 'P1',
      category: 'Python',
      question: 'Python is?',
      options: ['Compiled', 'Interpreted', 'Assembly', 'Machine'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'P2',
      category: 'Python',
      question: 'Who created Python?',
      options: [
        'James Gosling',
        'Guido van Rossum',
        'Dennis Ritchie',
        'Bjarne Stroustrup',
      ],
      correctIndex: 1,
    ),
    McqModel(
      id: 'P3',
      category: 'Python',
      question: 'File extension of Python?',
      options: ['.java', '.cpp', '.py', '.dart'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'P4',
      category: 'Python',
      question: 'Which is mutable?',
      options: ['Tuple', 'String', 'List', 'Int'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'P5',
      category: 'Python',
      question: 'Which keyword defines function?',
      options: ['func', 'define', 'def', 'method'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'P6',
      category: 'Python',
      question: 'Which loop is used in Python?',
      options: ['for', 'foreach', 'repeat', 'do-while'],
      correctIndex: 0,
    ),
    McqModel(
      id: 'P7',
      category: 'Python',
      question: 'Which symbol is used for comments?',
      options: ['//', '#', '/* */', '--'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'P8',
      category: 'Python',
      question: 'Python supports OOP?',
      options: ['Yes', 'No', 'Partially', 'Only functions'],
      correctIndex: 0,
    ),
    McqModel(
      id: 'P9',
      category: 'Python',
      question: 'Which is not a Python datatype?',
      options: ['List', 'Set', 'Map', 'Tuple'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'P10',
      category: 'Python',
      question: 'Which keyword handles exceptions?',
      options: ['catch', 'try', 'error', 'handle'],
      correctIndex: 1,
    ),

    // ================= JAVASCRIPT (10) =================
    McqModel(
      id: 'J1',
      category: 'JavaScript',
      question: 'JavaScript is used for?',
      options: ['Backend only', 'Frontend only', 'Both', 'None'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'J2',
      category: 'JavaScript',
      question: 'JavaScript runs in?',
      options: ['Browser', 'Compiler', 'OS', 'Hardware'],
      correctIndex: 0,
    ),
    McqModel(
      id: 'J3',
      category: 'JavaScript',
      question: 'Which keyword declares variable?',
      options: ['int', 'var', 'define', 'let'],
      correctIndex: 3,
    ),
    McqModel(
      id: 'J4',
      category: 'JavaScript',
      question: 'Which is NOT JS data type?',
      options: ['String', 'Boolean', 'Float', 'Object'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'J5',
      category: 'JavaScript',
      question: 'Which symbol is used for comments?',
      options: ['#', '//', '<!-- -->', '**'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'J6',
      category: 'JavaScript',
      question: 'Which company developed JS?',
      options: ['Google', 'Netscape', 'Microsoft', 'Apple'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'J7',
      category: 'JavaScript',
      question: 'JS file extension?',
      options: ['.java', '.js', '.json', '.jsx'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'J8',
      category: 'JavaScript',
      question: 'Which keyword creates constant?',
      options: ['var', 'let', 'const', 'static'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'J9',
      category: 'JavaScript',
      question: 'Which loop exists in JS?',
      options: ['foreach', 'repeat', 'for', 'do-until'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'J10',
      category: 'JavaScript',
      question: 'JavaScript is?',
      options: ['Compiled', 'Interpreted', 'Assembly', 'Binary'],
      correctIndex: 1,
    ),

    // ================= C++ (10) =================
    McqModel(
      id: 'C1',
      category: 'C++',
      question: 'C++ is?',
      options: ['Procedural', 'Object-Oriented', 'Functional', 'Markup'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'C2',
      category: 'C++',
      question: 'Who developed C++?',
      options: [
        'Dennis Ritchie',
        'Bjarne Stroustrup',
        'James Gosling',
        'Guido',
      ],
      correctIndex: 1,
    ),
    McqModel(
      id: 'C3',
      category: 'C++',
      question: 'C++ file extension?',
      options: ['.c', '.java', '.cpp', '.py'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'C4',
      category: 'C++',
      question: 'Which symbol is used for comments?',
      options: ['#', '//', '--', '**'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'C5',
      category: 'C++',
      question: 'Which feature supports polymorphism?',
      options: ['Inheritance', 'Encapsulation', 'Overloading', 'Abstraction'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'C6',
      category: 'C++',
      question: 'Which operator is scope resolution?',
      options: ['::', '==', '&&', '||'],
      correctIndex: 0,
    ),
    McqModel(
      id: 'C7',
      category: 'C++',
      question: 'Which is not a C++ keyword?',
      options: ['class', 'this', 'func', 'virtual'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'C8',
      category: 'C++',
      question: 'Which memory is dynamic?',
      options: ['Stack', 'Heap', 'Register', 'Cache'],
      correctIndex: 1,
    ),
    McqModel(
      id: 'C9',
      category: 'C++',
      question: 'Which loop exists in C++?',
      options: ['foreach', 'repeat', 'for', 'do-until'],
      correctIndex: 2,
    ),
    McqModel(
      id: 'C10',
      category: 'C++',
      question: 'C++ supports OOP?',
      options: ['Yes', 'No', 'Partially', 'Only classes'],
      correctIndex: 0,
    ),
  ];

  List<McqModel> get mcqs => _mcqs;

  /// Get MCQs by category
  List<McqModel> getByCategory(String category) {
    return _mcqs.where((q) => q.category == category).toList();
  }
}
