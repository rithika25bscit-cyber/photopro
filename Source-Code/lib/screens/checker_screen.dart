import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/scenario_check.dart';
import '../theme/app_theme.dart';
import '../widgets/real_life_situations_section.dart';
import '../widgets/status_badge.dart';

class CheckerScreen extends StatefulWidget {
  const CheckerScreen({
    super.key,
    required this.onSaveCheck,
  });

  final ValueChanged<SavedCheck> onSaveCheck;

  @override
  State<CheckerScreen> createState() => _CheckerScreenState();
}

class _CheckerScreenState extends State<CheckerScreen> {
  ShootLocation _location = ShootLocation.streetMarket;
  ShootPurpose _purpose = ShootPurpose.personal;
  ShootSubject _subject = ShootSubject.architecture;

  void _saveCurrentVerdict(ScenarioVerdict verdict) {
    final now = DateTime.now();
    final check = SavedCheck(
      id: now.microsecondsSinceEpoch.toString(),
      locationLabel: _location.label,
      purposeLabel: _purpose.label,
      subjectLabel: _subject.label,
      statusName: verdict.status.name,
      headline: verdict.headline,
      timestampIso: now.toIso8601String(),
    );
    widget.onSaveCheck(check);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Scenario saved to your Toolkit history!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final verdict = PhotoraData.evaluateScenario(
      location: _location,
      purpose: _purpose,
      subject: _subject,
    );
    final statusColor = verdict.status.color;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 108),
        children: [
          Text(
            'Can I Shoot Here?',
            style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text(
            'Pick your scene to get an instant Indian legal awareness verdict.',
            style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 18),
          Text(
            '1. Where are you shooting?',
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ShootLocation.values.map((loc) {
              final selected = _location == loc;
              return ChoiceChip(
                avatar: Icon(
                  loc.icon,
                  size: 16,
                  color: selected ? Colors.white : PhotoraColors.royalIndigo,
                ),
                label: Text(loc.label),
                selected: selected,
                selectedColor: PhotoraColors.royalIndigo,
                labelStyle: TextStyle(
                  color: selected ? Colors.white : colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _location = loc),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          Text(
            '2. What is your purpose?',
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ShootPurpose.values.map((purpose) {
              final selected = _purpose == purpose;
              return ChoiceChip(
                label: Text(purpose.label),
                selected: selected,
                selectedColor: PhotoraColors.saffron,
                labelStyle: TextStyle(
                  color: selected ? Colors.white : colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _purpose = purpose),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          Text(
            '3. Primary subject?',
            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: ShootSubject.values.map((subject) {
              final selected = _subject == subject;
              return ChoiceChip(
                label: Text(subject.label),
                selected: selected,
                selectedColor: PhotoraColors.peacockTeal,
                labelStyle: TextStyle(
                  color: selected ? Colors.white : colorScheme.onSurface,
                  fontWeight: FontWeight.w600,
                ),
                onSelected: (_) => setState(() => _subject = subject),
              );
            }).toList(),
          ),
          const SizedBox(height: 22),
          AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: statusColor.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: statusColor.withValues(alpha: 0.4), width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    StatusBadge(status: verdict.status),
                    const Spacer(),
                    Icon(verdict.status.icon, color: statusColor, size: 28),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  verdict.headline,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: statusColor,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  verdict.explanation,
                  style: textTheme.bodyMedium?.copyWith(height: 1.48),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: colorScheme.surface.withValues(alpha: 0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.menu_book_rounded, size: 16, color: statusColor),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          verdict.citation,
                          style: textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Before you press the shutter:',
                  style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                ...verdict.checklist.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 7),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.check_rounded, size: 18, color: statusColor),
                        const SizedBox(width: 8),
                        Expanded(child: Text(item, style: textTheme.bodyMedium)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => _saveCurrentVerdict(verdict),
                    style: FilledButton.styleFrom(
                      backgroundColor: statusColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                    icon: const Icon(Icons.bookmark_add_rounded),
                    label: const Text('Save This Check', style: TextStyle(fontWeight: FontWeight.w800)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Note: Guidance is educational and may vary by state, municipal order, or live security advisory.',
            style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          const RealLifeSituationsSection(),
        ],
      ),
    );
  }
}
