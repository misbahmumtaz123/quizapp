class McqModel {
  final String id;
  final String category;
  final String question;
  final List<String> options;
  final int correctIndex;

  McqModel({
    required this.id,
    required this.category,
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}
