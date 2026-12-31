import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'glass_surface.dart';

class _PrivacyTip {
  const _PrivacyTip({
    required this.title,
    required this.detail,
    required this.icon,
    required this.color,
  });

  final String title;
  final String detail;
  final IconData icon;
  final Color color;
}

class PrivacyConsentSection extends StatefulWidget {
  const PrivacyConsentSection({super.key});

  @override
  State<PrivacyConsentSection> createState() => _PrivacyConsentSectionState();
}

class _PrivacyConsentSectionState extends State<PrivacyConsentSection> {
  static const List<String> _checklistItems = [
    'I asked consent for recognizable close-up portraits',
    'Guardian permission is confirmed for any child/minor',
    'No private homes, ID cards, plates, or school names show',
    'GPS location metadata is removed for sensitive spots',
  ];

  static const List<_PrivacyTip> _awarenessTips = [
    _PrivacyTip(
      title: 'Portraits vs. Wide Scenes',
      detail:
          'Wide street scenes capture mood naturally. For recognizable close-ups, always smile, ask first, and accept "no" warmly.',
      icon: Icons.portrait_rounded,
      color: PhotoraColors.neonPink,
    ),
    _PrivacyTip(
      title: 'Think Before Posting',
      detail:
          'Avoid uploading live locations, sensitive moments, accident scenes, or embarrassing frames that could harm someone’s dignity.',
      icon: Icons.share_rounded,
      color: PhotoraColors.oceanBlue,
    ),
    _PrivacyTip(
      title: 'Personal & Family Safety',
      detail:
          'Keep your own home address, school uniforms, boarding passes, and children’s daily routines private on public social media.',
      icon: Icons.family_restroom_rounded,
      color: PhotoraColors.sunsetOrange,
    ),
    _PrivacyTip(
      title: 'If Your Privacy Is Violated',
      detail:
          'Save screenshots calmly, block misuse, and report unauthorized private-image sharing on cybercrime.gov.in or call 1930.',
      icon: Icons.report_gmailerrorred_rounded,
      color: PhotoraColors.crimsonRestricted,
    ),
  ];

  static const String _consentEnglish =
      '“Hi! I’m a hobby photographer. May I take a quick photo of you for my personal portfolio? I’m happy to show you the picture, and I won’t post it if you prefer not.”';
  static const String _consentHinglish =
      '“Namaste! Main ek hobby photographer hoon. Kya main aapki ek photo le sakta/sakti hoon? Aap photo dekh sakte hain, aur agar aapko pasand na ho toh main share nahi karunga/karungi.”';

  final Set<int> _checked = {};

  void _copyConsentCard(BuildContext context) {
    Clipboard.setData(
      const ClipboardData(text: '$_consentEnglish\n\n$_consentHinglish'),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Consent request copied to clipboard'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final doneCount = _checked.length;
    final allDone = doneCount == _checklistItems.length;
    final statusColor = allDone ? PhotoraColors.emeraldSafe : PhotoraColors.electricPurple;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [PhotoraColors.neonPink, PhotoraColors.sunsetOrange],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.privacy_tip_rounded, color: Colors.white, size: 17),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Privacy & Consent Hub',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          'Respectful habits for street portraits, minors, and personal photos.',
          style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),

        // Interactive Pre-Post Privacy Checklist
        GlassSurface(
          borderRadius: 22,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Pre-Post Privacy Checklist',
                      style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      allDone ? 'Ready to Post' : '$doneCount/${_checklistItems.length}',
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: doneCount / _checklistItems.length,
                  minHeight: 6,
                  backgroundColor: statusColor.withValues(alpha: 0.14),
                  valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                ),
              ),
              const SizedBox(height: 10),
              ...List.generate(_checklistItems.length, (i) {
                final checked = _checked.contains(i);
                return InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () {
                    setState(() {
                      if (checked) {
                        _checked.remove(i);
                      } else {
                        _checked.add(i);
                      }
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          checked
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          size: 20,
                          color: checked ? PhotoraColors.emeraldSafe : colorScheme.outline,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _checklistItems[i],
                            style: textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              decoration: checked ? TextDecoration.lineThrough : null,
                              color: checked ? colorScheme.outline : colorScheme.onSurface,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Quick Show-and-Ask Consent Card
        GlassSurface(
          borderRadius: 22,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.record_voice_over_rounded, size: 18, color: PhotoraColors.neonPink),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Quick Consent Request Card',
                      style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                  IconButton(
                    tooltip: 'Copy consent script',
                    onPressed: () => _copyConsentCard(context),
                    icon: const Icon(Icons.copy_rounded, size: 18),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(_consentEnglish, style: textTheme.bodySmall?.copyWith(height: 1.42)),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: PhotoraColors.neonPink.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _consentHinglish,
                  style: textTheme.bodySmall?.copyWith(
                    fontStyle: FontStyle.italic,
                    height: 1.38,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),

        // Personal Photography Awareness Mini-Cards
        ..._awarenessTips.map(
          (tip) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassSurface(
              borderRadius: 20,
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: tip.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(tip.icon, color: tip.color, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tip.title,
                          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          tip.detail,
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
      ],
    );
  }
}
