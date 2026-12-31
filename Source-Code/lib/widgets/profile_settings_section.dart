import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/user_session.dart';
import '../theme/app_theme.dart';
import 'glass_surface.dart';

class ProfileSettingsSection extends StatelessWidget {
  const ProfileSettingsSection({
    super.key,
    required this.session,
    required this.isDarkMode,
    required this.dailyTipsEnabled,
    required this.quizRemindersEnabled,
    required this.legalUpdatesEnabled,
    required this.completedLessonsCount,
    required this.quizCount,
    required this.bookmarksCount,
    required this.savedChecksCount,
    required this.highScore,
    required this.onToggleTheme,
    required this.onToggleDailyTips,
    required this.onToggleQuizReminders,
    required this.onToggleLegalUpdates,
    required this.onSignOut,
  });

  final UserSession? session;
  final bool isDarkMode;
  final bool dailyTipsEnabled;
  final bool quizRemindersEnabled;
  final bool legalUpdatesEnabled;
  final int completedLessonsCount;
  final int quizCount;
  final int bookmarksCount;
  final int savedChecksCount;
  final int highScore;
  final VoidCallback onToggleTheme;
  final ValueChanged<bool> onToggleDailyTips;
  final ValueChanged<bool> onToggleQuizReminders;
  final ValueChanged<bool> onToggleLegalUpdates;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isGuest = session?.isGuest ?? true;
    final accent = isGuest ? PhotoraColors.peacockTeal : PhotoraColors.electricPurple;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [PhotoraColors.electricPurple, PhotoraColors.oceanBlue],
                ),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: const Icon(Icons.manage_accounts_rounded, color: Colors.white, size: 17),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Profile & Settings',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Profile summary card
        GlassSurface(
          borderRadius: 24,
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: PhotoraColors.heroGradient,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 26,
                      backgroundColor: colorScheme.surface,
                      child: Icon(
                        isGuest ? Icons.explore_rounded : Icons.person_rounded,
                        color: accent,
                        size: 28,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                session?.displayName ?? 'Guest Explorer',
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2.5,
                              ),
                              decoration: BoxDecoration(
                                color: accent.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                isGuest ? 'GUEST' : 'MEMBER',
                                style: TextStyle(
                                  color: accent,
                                  fontSize: 9.5,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 0.4,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          isGuest
                              ? '${session?.photographerType ?? 'Exploring'} • Offline Mode'
                              : '${session?.photographerType ?? 'Photographer'}${(session?.city.isNotEmpty ?? false) ? ' • ${session!.city}' : ''}',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (!isGuest && (session?.email.isNotEmpty ?? false))
                          Text(
                            session!.email,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.labelSmall?.copyWith(
                              color: colorScheme.outline,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _StatPill(
                      label: 'Lessons',
                      value: '$completedLessonsCount/${PhotoraData.lawTopics.length}',
                      color: PhotoraColors.emeraldSafe,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatPill(
                      label: 'Quizzes',
                      value: '$quizCount',
                      color: PhotoraColors.neonPink,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatPill(
                      label: 'Saved',
                      value: '${bookmarksCount + savedChecksCount}',
                      color: PhotoraColors.sunsetOrange,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _StatPill(
                      label: 'Best',
                      value: '$highScore',
                      color: PhotoraColors.electricPurple,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Appearance & Notifications card
        GlassSurface(
          borderRadius: 22,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 2),
                child: Text(
                  'APPEARANCE',
                  style: textTheme.labelSmall?.copyWith(
                    color: PhotoraColors.electricPurple,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.7,
                  ),
                ),
              ),
              SwitchListTile(
                secondary: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: PhotoraColors.electricPurple.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(
                    isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                    color: PhotoraColors.electricPurple,
                    size: 19,
                  ),
                ),
                title: const Text(
                  'Dark Mode',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                ),
                subtitle: Text(
                  isDarkMode ? 'Midnight glass theme active' : 'Soft prism light theme active',
                  style: textTheme.bodySmall,
                ),
                value: isDarkMode,
                onChanged: (_) => onToggleTheme(),
              ),
              const Divider(height: 8, indent: 16, endIndent: 16),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 2),
                child: Text(
                  'NOTIFICATIONS',
                  style: textTheme.labelSmall?.copyWith(
                    color: PhotoraColors.neonPink,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.7,
                  ),
                ),
              ),
              SwitchListTile(
                secondary: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: PhotoraColors.sunsetOrange.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.wb_sunny_rounded,
                    color: PhotoraColors.sunsetOrange,
                    size: 19,
                  ),
                ),
                title: const Text(
                  'Daily Legal Tips',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                ),
                subtitle: Text(
                  'One bite-sized photography rule every morning',
                  style: textTheme.bodySmall,
                ),
                value: dailyTipsEnabled,
                onChanged: onToggleDailyTips,
              ),
              SwitchListTile(
                secondary: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: PhotoraColors.neonPink.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.local_fire_department_rounded,
                    color: PhotoraColors.neonPink,
                    size: 19,
                  ),
                ),
                title: const Text(
                  'Quiz Streak Reminders',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                ),
                subtitle: Text(
                  'Gentle nudges to keep your legal IQ sharp',
                  style: textTheme.bodySmall,
                ),
                value: quizRemindersEnabled,
                onChanged: onToggleQuizReminders,
              ),
              SwitchListTile(
                secondary: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: PhotoraColors.oceanBlue.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: const Icon(
                    Icons.campaign_rounded,
                    color: PhotoraColors.oceanBlue,
                    size: 19,
                  ),
                ),
                title: const Text(
                  'Law & Safety Alerts',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                ),
                subtitle: Text(
                  'Drone zone, ASI & festival shooting advisories',
                  style: textTheme.bodySmall,
                ),
                value: legalUpdatesEnabled,
                onChanged: onToggleLegalUpdates,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // About & Sign Out row
        GlassSurface(
          borderRadius: 20,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              const Icon(
                Icons.verified_user_rounded,
                size: 20,
                color: PhotoraColors.emeraldSafe,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Photora v1.0.0',
                      style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    Text(
                      'Offline-first • Preferences saved locally',
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: onSignOut,
                icon: Icon(
                  isGuest ? Icons.login_rounded : Icons.logout_rounded,
                  size: 17,
                ),
                label: Text(
                  isGuest ? 'Sign In' : 'Sign Out',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 1),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
