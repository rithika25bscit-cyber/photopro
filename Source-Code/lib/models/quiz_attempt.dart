class QuizAttempt {
  const QuizAttempt({
    required this.score,
    required this.total,
    required this.bestStreak,
    required this.timestampIso,
  });

  final int score;
  final int total;
  final int bestStreak;
  final String timestampIso;

  int get percent => total == 0 ? 0 : (score / total * 100).round();

  Map<String, dynamic> toJson() => {
        'score': score,
        'total': total,
        'bestStreak': bestStreak,
        'timestampIso': timestampIso,
      };

  factory QuizAttempt.fromJson(Map<String, dynamic> json) => QuizAttempt(
        score: json['score'] as int? ?? 0,
        total: json['total'] as int? ?? 10,
        bestStreak: json['bestStreak'] as int? ?? 0,
        timestampIso: json['timestampIso'] as String? ?? '',
      );
}
