import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'glass_surface.dart';

class _GuidanceStep {
  const _GuidanceStep({
    required this.step,
    required this.title,
    required this.detail,
    required this.icon,
    required this.color,
  });

  final int step;
  final String title;
  final String detail;
  final IconData icon;
  final Color color;
}

class _HelpFaq {
  const _HelpFaq({
    required this.question,
    required this.answer,
  });

  final String question;
  final String answer;
}

class HelpGuidanceSection extends StatefulWidget {
  const HelpGuidanceSection({super.key});

  @override
  State<HelpGuidanceSection> createState() => _HelpGuidanceSectionState();
}

class _HelpGuidanceSectionState extends State<HelpGuidanceSection> {
  static const List<_GuidanceStep> _steps = [
    _GuidanceStep(
      step: 1,
      title: 'Pause, Smile & Lower the Camera',
      detail:
          'Calm body language immediately reduces tension. Avoid arguing or raising your voice — keep your hands visible and camera lowered.',
      icon: Icons.sentiment_satisfied_alt_rounded,
      color: PhotoraColors.emeraldSafe,
    ),
    _GuidanceStep(
      step: 2,
      title: 'Verify the Exact Zone Type',
      detail:
          'Ask politely whether it is private property (mall, cafe, society), a permit zone (ASI, Railway, forest), or a restricted security area.',
      icon: Icons.location_on_rounded,
      color: PhotoraColors.oceanBlue,
    ),
    _GuidanceStep(
      step: 3,
      title: 'State Your Purpose & Show ID if Needed',
      detail:
          'Explain briefly that you are a hobbyist, student, or creator. Carry valid government ID and any written shoot permits when working.',
      icon: Icons.badge_rounded,
      color: PhotoraColors.electricPurple,
    ),
    _GuidanceStep(
      step: 4,
      title: 'Cooperate with Lawful Directions',
      detail:
          'If a citizen kindly asks not to be clicked, respect it. Near police, CISF, military, or court zones, follow directions immediately and move back safely.',
      icon: Icons.handshake_rounded,
      color: PhotoraColors.sunsetOrange,
    ),
    _GuidanceStep(
      step: 5,
      title: 'Seek Senior Review or Official Help',
      detail:
          'If you feel treated unfairly or unsafe, stay in a well-lit public place, call a friend/family member, dial 112 for emergencies, or contact a qualified advocate.',
      icon: Icons.support_agent_rounded,
      color: PhotoraColors.neonPink,
    ),
  ];

  static const List<_HelpFaq> _faqs = [
    _HelpFaq(
      question: 'What if I accidentally photographed a restricted board or gate?',
      answer:
          'Put your camera away right away, apologise sincerely, explain it was unintentional, and cooperate calmly with security personnel.',
    ),
    _HelpFaq(
      question: 'Someone shared my personal photo online without consent. What now?',
      answer:
          'Take screenshots with URLs and timestamps as evidence, report it to the platform for removal, and file a complaint at cybercrime.gov.in or call 1930.',
    ),
    _HelpFaq(
      question: 'Should I cite legal Articles loudly during a disagreement?',
      answer:
          'No. Polite, concise sentences work far better in real life. Save legal discussions for formal written requests or consultation with an advocate.',
    ),
  ];

  final Set<int> _openFaqs = {0};

  void _copySafetyMessage(BuildContext context) {
    const message =
        'Hi, quick safety check-in: I’m currently out shooting near [Location]. '
        'I’ll message again once I finish and head back. Call me if I don’t reply in 30 minutes.';
    Clipboard.setData(const ClipboardData(text: message));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Safety check-in message copied to clipboard'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [PhotoraColors.emeraldSafe, PhotoraColors.oceanBlue],
                ),
                borderRadius: BorderRadius.all(Radius.circular(10)),
              ),
              child: const Icon(Icons.health_and_safety_rounded, color: Colors.white, size: 17),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Help & Guidance',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          'Safe, calm, and lawful next steps if you are stopped or need help while shooting.',
          style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),

        // 5-Step Safe & Lawful Guide
        ..._steps.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassSurface(
              borderRadius: 20,
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: item.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        '${item.step}',
                        style: TextStyle(
                          color: item.color,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                              ),
                            ),
                            Icon(item.icon, size: 17, color: item.color),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.detail,
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),

        // Safety Check-In Quick Copy Card
        GlassSurface(
          borderRadius: 20,
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: PhotoraColors.peacockTeal.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.share_location_rounded, color: PhotoraColors.peacockTeal, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Solo Shoot Check-In Text',
                      style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                    Text(
                      'Copy a quick message to share your shoot location with family or friends.',
                      style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: 'Copy check-in message',
                onPressed: () => _copySafetyMessage(context),
                icon: const Icon(Icons.copy_rounded, size: 18),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Quick FAQ Accordions
        Text(
          'Quick Help FAQ',
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 8),
        ...List.generate(_faqs.length, (i) {
          final faq = _faqs[i];
          final open = _openFaqs.contains(i);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: GlassSurface(
              borderRadius: 18,
              padding: const EdgeInsets.all(13),
              onTap: () {
                setState(() {
                  if (open) {
                    _openFaqs.remove(i);
                  } else {
                    _openFaqs.add(i);
                  }
                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          faq.question,
                          style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                      Icon(
                        open ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                        size: 20,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                  if (open) ...[
                    const SizedBox(height: 6),
                    Text(
                      faq.answer,
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}
