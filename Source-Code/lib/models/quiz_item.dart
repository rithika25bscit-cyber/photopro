class QuizQuestion {
  const QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.citation,
  });

  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String citation;
}

class MythItem {
  const MythItem({
    required this.myth,
    required this.fact,
    required this.citation,
  });

  final String myth;
  final String fact;
  final String citation;
}
