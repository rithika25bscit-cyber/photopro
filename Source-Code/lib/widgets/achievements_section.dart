import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/quiz_attempt.dart';
import '../theme/app_theme.dart';
import 'glass_surface.dart';
import 'gradient_card.dart';

class _BadgeInfo {
  const _BadgeInfo({
    required this.title,
    required this.requirement,
    required this.xp,
    required this.unlocked,
    required this.icon,
    required this.colors,
  });

  final String title;
  final String requirement;
  final int xp;
  final bool unlocked;
  final IconData icon;
  final List<Color> colors;
}

class AchievementsSection extends StatelessWidget {
  const AchievementsSection({
    super.key,
    required this.completedLessonsCount,
    required this.bookmarksCount,
    required this.savedChecksCount,
    required this.quizHistory,
    required this.highScore,
  });

  final int completedLessonsCount;
  final int bookmarksCount;
  final int savedChecksCount;
  final List<QuizAttempt> quizHistory;
  final int highScore;

  List<_BadgeInfo> _buildBadges() {
    final totalLessons = PhotoraData.lawTopics.length;
    return [
      _BadgeInfo(
        title: 'First Lesson',
        requirement: 'Complete 1 law lesson',
        xp: 50,
        unlocked: completedLessonsCount >= 1,
        icon: Icons.auto_stories_rounded,
        colors: const [PhotoraColors.emeraldSafe, PhotoraColors.peacockTeal],
      ),
      _BadgeInfo(
        title: 'Bookworm',
        requirement: 'Bookmark 3+ legal guides',
        xp: 75,
        unlocked: bookmarksCount >= 3,
        icon: Icons.bookmark_added_rounded,
        colors: const [PhotoraColors.sunsetOrange, PhotoraColors.marigold],
      ),
      _BadgeInfo(
        title: 'Field Scout',
        requirement: 'Save 1+ scenario check',
        xp: 75,
        unlocked: savedChecksCount >= 1,
        icon: Icons.fact_check_rounded,
        colors: const [PhotoraColors.oceanBlue, PhotoraColors.peacockTeal],
      ),
      _BadgeInfo(
        title: 'Quiz Starter',
        requirement: 'Complete 1 Legal Quiz',
        xp: 100,
        unlocked: quizHistory.isNotEmpty,
        icon: Icons.quiz_rounded,
        colors: const [PhotoraColors.electricPurple, PhotoraColors.neonPink],
      ),
      _BadgeInfo(
        title: 'High Scorer',
        requirement: 'Score 8+ on the Legal Quiz',
        xp: 150,
        unlocked: highScore >= 8,
        icon: Icons.emoji_events_rounded,
        colors: const [PhotoraColors.marigold, PhotoraColors.sunsetOrange],
      ),
      _BadgeInfo(
        title: 'Halfway Hero',
        requirement: 'Complete 5 law lessons',
        xp: 150,
        unlocked: completedLessonsCount >= 5,
        icon: Icons.workspace_premium_rounded,
        colors: const [PhotoraColors.neonPink, PhotoraColors.electricPurple],
      ),
      _BadgeInfo(
        title: 'Quiz Veteran',
        requirement: 'Finish 3+ quiz attempts',
        xp: 125,
        unlocked: quizHistory.length >= 3,
        icon: Icons.local_fire_department_rounded,
        colors: const [PhotoraColors.crimsonRestricted, PhotoraColors.sunsetOrange],
      ),
      _BadgeInfo(
        title: 'Law Master',
        requirement: 'Complete all $totalLessons lessons',
        xp: 300,
        unlocked: completedLessonsCount >= totalLessons,
        icon: Icons.military_tech_rounded,
        colors: PhotoraColors.heroGradient,
      ),
    ];
  }

  void _showBadgePopup(BuildContext context, _BadgeInfo badge) {
    showDialog<void>(
      context: context,
      builder: (ctx) {
        final textTheme = Theme.of(ctx).textTheme;
        return Dialog(
          backgroundColor: Theme.of(ctx).colorScheme.surface,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.5, end: 1.0),
                  duration: const Duration(milliseconds: 420),
                  curve: Curves.elasticOut,
                  builder: (context, scale, child) => Transform.scale(
                    scale: scale,
                    child: child,
                  ),
                  child: Container(
                    width: 78,
                    height: 78,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: badge.unlocked
                          ? LinearGradient(
                              colors: badge.colors,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : null,
                      color: badge.unlocked ? null : Colors.grey.withValues(alpha: 0.2),
                      boxShadow: badge.unlocked
                          ? [
                              BoxShadow(
                                color: badge.colors.first.withValues(alpha: 0.4),
                                blurRadius: 20,
                                offset: const Offset(0, 8),
                              ),
                            ]
                          : null,
                    ),
                    child: Icon(
                      badge.unlocked ? badge.icon : Icons.lock_rounded,
                      color: badge.unlocked ? Colors.white : Colors.grey,
                      size: 38,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  badge.title,
                  style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: (badge.unlocked
                            ? PhotoraColors.emeraldSafe
                            : PhotoraColors.electricPurple)
                        .withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    badge.unlocked ? 'UNLOCKED • +${badge.xp} XP' : 'LOCKED • +${badge.xp} XP',
                    style: TextStyle(
                      color: badge.unlocked
                          ? PhotoraColors.emeraldSafe
                          : PhotoraColors.electricPurple,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  badge.requirement,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium?.copyWith(
                    color: Theme.of(ctx).colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 18),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.pop(ctx),
                    style: FilledButton.styleFrom(
                      backgroundColor: PhotoraColors.electricPurple,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Awesome!', style: TextStyle(fontWeight: FontWeight.w800)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final badges = _buildBadges();
    final unlockedCount = badges.where((b) => b.unlocked).length;
    final totalXp = badges.where((b) => b.unlocked).fold<int>(0, (sum, b) => sum + b.xp);
    final maxXp = badges.fold<int>(0, (sum, b) => sum + b.xp);
    final tier = totalXp >= 700
        ? 'Photora Master'
        : totalXp >= 350
            ? 'Rights Guardian'
            : totalXp >= 100
                ? 'Active Explorer'
                : 'Rookie Lens';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [PhotoraColors.marigold, PhotoraColors.sunsetOrange],
                ),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: const Icon(Icons.emoji_events_rounded, color: Colors.white, size: 17),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Badges & Rewards',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: PhotoraColors.marigold.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '$unlockedCount/${badges.length}',
                style: const TextStyle(
                  color: PhotoraColors.sunsetOrange,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        GradientCard(
          colors: const [
            PhotoraColors.neonPink,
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
                  Text(
                    tier,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '$totalXp XP',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: maxXp == 0 ? 0 : totalXp / maxXp),
                  duration: const Duration(milliseconds: 650),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, _) => LinearProgressIndicator(
                    value: value,
                    minHeight: 8,
                    backgroundColor: Colors.white.withValues(alpha: 0.22),
                    valueColor: const AlwaysStoppedAnimation<Color>(PhotoraColors.marigold),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Unlock badges by completing lessons, quizzes, bookmarks & shoot checks.',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: badges.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.55,
          ),
          itemBuilder: (context, index) {
            final badge = badges[index];
            return TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0.88, end: 1.0),
              duration: Duration(milliseconds: 280 + index * 45),
              curve: Curves.easeOutBack,
              builder: (context, scale, child) => Transform.scale(
                scale: scale,
                child: child,
              ),
              child: GlassSurface(
                borderRadius: 18,
                padding: const EdgeInsets.all(12),
                borderColor: badge.unlocked
                    ? badge.colors.first.withValues(alpha: 0.55)
                    : colorScheme.outlineVariant.withValues(alpha: 0.45),
                onTap: () => _showBadgePopup(context, badge),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: badge.unlocked
                                ? LinearGradient(colors: badge.colors)
                                : null,
                            color: badge.unlocked
                                ? null
                                : colorScheme.outlineVariant.withValues(alpha: 0.25),
                          ),
                          child: Icon(
                            badge.unlocked ? badge.icon : Icons.lock_rounded,
                            color: badge.unlocked ? Colors.white : colorScheme.outline,
                            size: 18,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '+${badge.xp} XP',
                          style: textTheme.labelSmall?.copyWith(
                            color: badge.unlocked
                                ? badge.colors.first
                                : colorScheme.outline,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          badge.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w900,
                            color: badge.unlocked
                                ? colorScheme.onSurface
                                : colorScheme.outline,
                          ),
                        ),
                        Text(
                          badge.unlocked ? 'Unlocked!' : badge.requirement,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 10.5,
                            color: badge.unlocked
                                ? PhotoraColors.emeraldSafe
                                : colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
