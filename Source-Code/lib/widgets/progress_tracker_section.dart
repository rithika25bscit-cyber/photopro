import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/quiz_attempt.dart';
import '../theme/app_theme.dart';
import 'glass_surface.dart';
import 'gradient_card.dart';

class ProgressTrackerSection extends StatelessWidget {
  const ProgressTrackerSection({
    super.key,
    required this.completedLessons,
    required this.quizHistory,
    required this.highScore,
    required this.onClearQuizHistory,
  });

  final Set<String> completedLessons;
  final List<QuizAttempt> quizHistory;
  final int highScore;
  final VoidCallback onClearQuizHistory;

  String _formatDate(String iso) {
    final dt = DateTime.tryParse(iso);
    if (dt == null) return 'Recent';
    final day = dt.day.toString().padLeft(2, '0');
    final month = dt.month.toString().padLeft(2, '0');
    final hour = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$day/$month/${dt.year} • $hour:$min';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final totalLessons = PhotoraData.lawTopics.length;
    final doneLessons = completedLessons.length.clamp(0, totalLessons);
    final progress = totalLessons == 0 ? 0.0 : doneLessons / totalLessons;
    final percent = (progress * 100).round();
    final rankLabel = percent >= 80
        ? 'Legal Awareness Pro'
        : percent >= 40
            ? 'Growing Explorer'
            : 'Getting Started';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [PhotoraColors.electricPurple, PhotoraColors.sunsetOrange],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.trending_up_rounded, color: Colors.white, size: 17),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Progress Tracker',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          'Track your completed lessons and past quiz attempts offline.',
          style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        GradientCard(
          colors: const [
            PhotoraColors.electricPurple,
            PhotoraColors.oceanBlue,
          ],
          borderRadius: 22,
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      rankLabel.toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '$percent%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                '$doneLessons of $totalLessons lessons completed',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: Colors.white.withValues(alpha: 0.22),
                  valueColor: const AlwaysStoppedAnimation<Color>(PhotoraColors.marigold),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: GlassSurface(
                borderRadius: 18,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                child: Column(
                  children: [
                    Text(
                      '$doneLessons/$totalLessons',
                      style: const TextStyle(
                        color: PhotoraColors.emeraldSafe,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text('Lessons', style: textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: GlassSurface(
                borderRadius: 18,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                child: Column(
                  children: [
                    Text(
                      '${quizHistory.length}',
                      style: const TextStyle(
                        color: PhotoraColors.neonPink,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text('Quizzes', style: textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: GlassSurface(
                borderRadius: 18,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                child: Column(
                  children: [
                    Text(
                      '$highScore/${PhotoraData.quizQuestions.length}',
                      style: const TextStyle(
                        color: PhotoraColors.sunsetOrange,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text('Best Score', style: textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Text(
              'Quiz History',
              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
            ),
            const Spacer(),
            if (quizHistory.isNotEmpty)
              TextButton(
                onPressed: onClearQuizHistory,
                child: const Text('Clear'),
              ),
          ],
        ),
        const SizedBox(height: 6),
        if (quizHistory.isEmpty)
          GlassSurface(
            borderRadius: 18,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(Icons.quiz_outlined, color: colorScheme.outline),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'No quiz attempts yet. Complete the Legal Quiz to log your scores here!',
                    style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                  ),
                ),
              ],
            ),
          )
        else
          ...quizHistory.take(5).map((attempt) {
            final badgeColor = attempt.percent >= 80
                ? PhotoraColors.emeraldSafe
                : attempt.percent >= 50
                    ? PhotoraColors.amberCaution
                    : PhotoraColors.crimsonRestricted;

            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: GlassSurface(
                borderRadius: 18,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: badgeColor.withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${attempt.percent}%',
                        style: TextStyle(
                          color: badgeColor,
                          fontWeight: FontWeight.w900,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Score: ${attempt.score}/${attempt.total} • Streak: ${attempt.bestStreak}',
                            style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _formatDate(attempt.timestampIso),
                            style: textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
      ],
    );
  }
}
