import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'glass_surface.dart';

class DailyTipItem {
  const DailyTipItem({
    required this.tag,
    required this.headline,
    required this.tip,
    required this.citation,
    required this.color,
    required this.icon,
  });

  final String tag;
  final String headline;
  final String tip;
  final String citation;
  final Color color;
  final IconData icon;

  String get formattedShareText =>
      '📸 Photora Daily Legal Tip — $tag\n\n'
      '$headline\n'
      '$tip\n\n'
      'Reference: $citation\n'
      '#Photora #PhotographyRightsIndia #ResponsiblePhotography';
}

class DailyTipsCard extends StatefulWidget {
  const DailyTipsCard({super.key});

  @override
  State<DailyTipsCard> createState() => _DailyTipsCardState();
}

class _DailyTipsCardState extends State<DailyTipsCard> {
  static const List<DailyTipItem> _dailyTips = [
    DailyTipItem(
      tag: 'CONSTITUTION',
      headline: 'Public roads protect creative expression',
      tip:
          'Article 19(1)(a) supports clicking open public scenes — just avoid obstructing traffic or violating others’ privacy.',
      citation: 'Art. 19(1)(a) & 19(2)',
      color: PhotoraColors.electricPurple,
      icon: Icons.gavel_rounded,
    ),
    DailyTipItem(
      tag: 'PRIVACY ETHICS',
      headline: 'Ask before close-up portraits',
      tip:
          'A friendly smile and quick permission before zooming in builds trust and respects personal dignity under Article 21.',
      citation: 'Art. 21 — Right to Privacy',
      color: PhotoraColors.neonPink,
      icon: Icons.privacy_tip_rounded,
    ),
    DailyTipItem(
      tag: 'AIRPORTS',
      headline: 'Keep cameras away at security lanes',
      tip:
          'Never record CISF frisking booths, X-ray monitors, immigration, or customs areas inside Indian airports.',
      citation: 'BCAS / CISF Rules',
      color: PhotoraColors.crimsonRestricted,
      icon: Icons.local_airport_rounded,
    ),
    DailyTipItem(
      tag: 'DRONE RULES',
      headline: 'Check Digital Sky before every takeoff',
      tip:
          'Screenshot your Green Zone check before heading out so you can confirm airspace clearance even without mobile signal.',
      citation: 'DGCA Drone Rules, 2021',
      color: PhotoraColors.oceanBlue,
      icon: Icons.flight_rounded,
    ),
    DailyTipItem(
      tag: 'ASI HERITAGE',
      headline: 'Go handheld for stress-free monument shoots',
      tip:
          'Handheld non-flash photos are allowed at most ASI sites, while tripods, drones, and commercial shoots need written permits.',
      citation: 'AMASR Rules, 1959',
      color: PhotoraColors.sunsetOrange,
      icon: Icons.account_balance_rounded,
    ),
    DailyTipItem(
      tag: 'WILDLIFE SAFETY',
      headline: 'Remove GPS tags from rare animal photos',
      tip:
          'Always strip location EXIF metadata before posting photos of endangered species online to help keep them safe from poachers.',
      citation: 'Wild Life (Protection) Act, 1972',
      color: PhotoraColors.emeraldSafe,
      icon: Icons.location_off_rounded,
    ),
    DailyTipItem(
      tag: 'CHILD SAFETY',
      headline: 'Always ask parents before shooting minors',
      tip:
          'Never post identifiable photos of children without guardian consent, and avoid showing school names or live locations.',
      citation: 'POCSO Principles & Art. 21',
      color: PhotoraColors.consentPurple,
      icon: Icons.child_care_rounded,
    ),
  ];

  late int _index;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    _index = dayOfYear % _dailyTips.length;
  }

  void _nextTip() {
    setState(() => _index = (_index + 1) % _dailyTips.length);
  }

  void _prevTip() {
    setState(() => _index = (_index - 1 + _dailyTips.length) % _dailyTips.length);
  }

  void _copyAndShareTip(BuildContext context, DailyTipItem item) {
    Clipboard.setData(ClipboardData(text: item.formattedShareText));
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        final textTheme = Theme.of(ctx).textTheme;
        final colorScheme = Theme.of(ctx).colorScheme;
        return Padding(
          padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 44,
                  height: 5,
                  decoration: BoxDecoration(
                    color: colorScheme.outlineVariant,
                    borderRadius: BorderRadius.circular(99),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: item.color.withValues(alpha: 0.14),
                    child: const Icon(Icons.share_rounded, color: PhotoraColors.electricPurple),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Share Daily Legal Tip',
                          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        Text(
                          'Copied to clipboard — paste on WhatsApp, Instagram or X',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: item.color.withValues(alpha: 0.28)),
                ),
                child: Text(
                  item.formattedShareText,
                  style: textTheme.bodySmall?.copyWith(height: 1.45),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: item.formattedShareText));
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Tip ready to paste & share!'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: PhotoraColors.electricPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.copy_rounded),
                label: const Text(
                  'Copy Again & Close',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final item = _dailyTips[_index];

    return GlassSurface(
      borderRadius: 24,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(item.icon, size: 13, color: item.color),
                    const SizedBox(width: 5),
                    Text(
                      'DAILY TIP • ${item.tag}',
                      style: TextStyle(
                        color: item.color,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Text(
                '${_index + 1}/${_dailyTips.length}',
                style: textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            item.headline,
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          Text(
            item.tip,
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'Ref: ${item.citation}',
            style: textTheme.labelSmall?.copyWith(
              color: item.color,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              IconButton.filledTonal(
                tooltip: 'Previous tip',
                onPressed: _prevTip,
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              const SizedBox(width: 8),
              IconButton.filledTonal(
                tooltip: 'Next tip',
                onPressed: _nextTip,
                icon: const Icon(Icons.chevron_right_rounded),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => _copyAndShareTip(context, item),
                style: FilledButton.styleFrom(
                  backgroundColor: item.color,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                ),
                icon: const Icon(Icons.share_rounded, size: 17),
                label: const Text(
                  'Share Tip',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
