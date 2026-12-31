import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/quiz_attempt.dart';
import '../models/scenario_check.dart';
import '../models/user_session.dart';
import '../theme/app_theme.dart';
import '../widgets/achievements_section.dart';
import '../widgets/gradient_card.dart';
import '../widgets/help_guidance_section.dart';
import '../widgets/know_your_rights_section.dart';
import '../widgets/legal_library_section.dart';
import '../widgets/privacy_consent_section.dart';
import '../widgets/profile_settings_section.dart';
import '../widgets/progress_tracker_section.dart';
import '../widgets/status_badge.dart';

class ToolkitScreen extends StatelessWidget {
  const ToolkitScreen({
    super.key,
    required this.session,
    required this.isDarkMode,
    required this.dailyTipsEnabled,
    required this.quizRemindersEnabled,
    required this.legalUpdatesEnabled,
    required this.savedChecks,
    required this.bookmarksCount,
    required this.completedLessons,
    required this.quizHistory,
    required this.highScore,
    required this.onToggleTheme,
    required this.onToggleDailyTips,
    required this.onToggleQuizReminders,
    required this.onToggleLegalUpdates,
    required this.onClearChecks,
    required this.onRemoveCheck,
    required this.onClearQuizHistory,
    required this.onSignOut,
  });

  final UserSession? session;
  final bool isDarkMode;
  final bool dailyTipsEnabled;
  final bool quizRemindersEnabled;
  final bool legalUpdatesEnabled;
  final List<SavedCheck> savedChecks;
  final int bookmarksCount;
  final Set<String> completedLessons;
  final List<QuizAttempt> quizHistory;
  final int highScore;
  final VoidCallback onToggleTheme;
  final ValueChanged<bool> onToggleDailyTips;
  final ValueChanged<bool> onToggleQuizReminders;
  final ValueChanged<bool> onToggleLegalUpdates;
  final VoidCallback onClearChecks;
  final ValueChanged<String> onRemoveCheck;
  final VoidCallback onClearQuizHistory;
  final VoidCallback onSignOut;

  void _copyText(BuildContext context, String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied to clipboard'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 108),
        children: [
          Text(
            'Field Toolkit',
            style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text(
            'Pocket rights card, polite scripts, saved checks & India helplines',
            style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          ProfileSettingsSection(
            session: session,
            isDarkMode: isDarkMode,
            dailyTipsEnabled: dailyTipsEnabled,
            quizRemindersEnabled: quizRemindersEnabled,
            legalUpdatesEnabled: legalUpdatesEnabled,
            completedLessonsCount: completedLessons.length,
            quizCount: quizHistory.length,
            bookmarksCount: bookmarksCount,
            savedChecksCount: savedChecks.length,
            highScore: highScore,
            onToggleTheme: onToggleTheme,
            onToggleDailyTips: onToggleDailyTips,
            onToggleQuizReminders: onToggleQuizReminders,
            onToggleLegalUpdates: onToggleLegalUpdates,
            onSignOut: onSignOut,
          ),
          const SizedBox(height: 18),
          ProgressTrackerSection(
            completedLessons: completedLessons,
            quizHistory: quizHistory,
            highScore: highScore,
            onClearQuizHistory: onClearQuizHistory,
          ),
          const SizedBox(height: 22),
          AchievementsSection(
            completedLessonsCount: completedLessons.length,
            bookmarksCount: bookmarksCount,
            savedChecksCount: savedChecks.length,
            quizHistory: quizHistory,
            highScore: highScore,
          ),
          const SizedBox(height: 22),
          GradientCard(
            colors: const [
              PhotoraColors.electricPurple,
              PhotoraColors.neonPink,
              PhotoraColors.oceanBlue,
            ],
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.verified_user_rounded, color: PhotoraColors.marigold, size: 22),
                    const SizedBox(width: 8),
                    const Text(
                      'POCKET RIGHTS CARD • INDIA',
                      style: TextStyle(
                        color: PhotoraColors.marigold,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.7,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Responsible Public Photographer',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '• Art. 19(1)(a): Creative expression in open public spaces.\n'
                  '• Art. 21: Full respect for personal privacy & dignity.\n'
                  '• No obstruction, no restricted/defence zones, no consent-free close-ups of minors.\n'
                  '• Always cooperative with lawful police & safety advisories.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.92),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          const KnowYourRightsSection(),
          const SizedBox(height: 22),
          const PrivacyConsentSection(),
          const SizedBox(height: 22),
          Text(
            'Polite De-Escalation Scripts',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...PhotoraData.scripts.map(
            (script) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: script.color,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              script.situation,
                              style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                            ),
                          ),
                          IconButton(
                            tooltip: 'Copy script',
                            onPressed: () => _copyText(
                              context,
                              '${script.english}\n${script.hinglish}',
                              'Script',
                            ),
                            icon: const Icon(Icons.copy_rounded, size: 18),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(script.english, style: textTheme.bodyMedium?.copyWith(height: 1.4)),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: script.color.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          script.hinglish,
                          style: textTheme.bodySmall?.copyWith(
                            fontStyle: FontStyle.italic,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(
                'Saved Scenario Checks',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              if (savedChecks.isNotEmpty)
                TextButton(
                  onPressed: onClearChecks,
                  child: const Text('Clear all'),
                ),
            ],
          ),
          const SizedBox(height: 8),
          if (savedChecks.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Icon(Icons.history_rounded, color: colorScheme.outline),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'No saved checks yet. Use the Check tab to save verdicts offline.',
                        style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            ...savedChecks.map(
              (check) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    title: Text(
                      '${check.locationLabel} • ${check.purposeLabel}',
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          StatusBadge(status: check.status, compact: true),
                          const SizedBox(height: 4),
                          Text(check.subjectLabel, style: textTheme.bodySmall),
                        ],
                      ),
                    ),
                    trailing: IconButton(
                      tooltip: 'Delete saved check',
                      onPressed: () => onRemoveCheck(check.id),
                      icon: const Icon(Icons.delete_outline_rounded, size: 20),
                    ),
                  ),
                ),
              ),
            ),
          const SizedBox(height: 18),
          Text(
            'Official India Helplines',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          ...PhotoraData.helplines.map(
            (helpline) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: helpline.color.withValues(alpha: 0.14),
                    child: Icon(helpline.icon, color: helpline.color),
                  ),
                  title: Text(
                    helpline.name,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(helpline.description, style: textTheme.bodySmall),
                  trailing: FilledButton.tonal(
                    onPressed: () => _copyText(context, helpline.number, helpline.name),
                    child: Text(
                      helpline.number,
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: helpline.color,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const HelpGuidanceSection(),
          const SizedBox(height: 22),
          const LegalLibrarySection(),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'Legal Disclaimer: Photora provides general educational awareness about public photography laws and ethics in India. It does not constitute formal legal advice. Local rules, ASI/forest notifications, and security advisories may change — always verify official portals or consult a qualified advocate for legal matters.',
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
