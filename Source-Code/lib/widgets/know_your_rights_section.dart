import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'glass_surface.dart';

class _RightCardData {
  const _RightCardData({
    required this.title,
    required this.badge,
    required this.summary,
    required this.icon,
    required this.color,
  });

  final String title;
  final String badge;
  final String summary;
  final IconData icon;
  final Color color;
}

class KnowYourRightsSection extends StatelessWidget {
  const KnowYourRightsSection({super.key});

  static const List<_RightCardData> _rights = [
    _RightCardData(
      badge: 'ART. 19(1)(a)',
      title: 'Public Space Freedom',
      summary:
          'You can generally photograph streets, parks, festivals, and permanent public buildings seen from open public roads.',
      icon: Icons.gavel_rounded,
      color: PhotoraColors.electricPurple,
    ),
    _RightCardData(
      badge: 'ART. 21',
      title: 'Privacy Works Both Ways',
      summary:
          'Ask before taking recognizable close-ups. Never shoot inside homes, balconies, hospitals, or private moments without consent.',
      icon: Icons.privacy_tip_rounded,
      color: PhotoraColors.neonPink,
    ),
    _RightCardData(
      badge: 'STAY CALM',
      title: 'If Someone Questions You',
      summary:
          'Speak politely, lower your camera, explain your purpose clearly, and carry basic ID. Respectful dialogue solves most stops fast.',
      icon: Icons.handshake_rounded,
      color: PhotoraColors.oceanBlue,
    ),
    _RightCardData(
      badge: 'PERMITS',
      title: 'Know Where to Ask First',
      summary:
          'Tripods, drones, and commercial shoots at ASI monuments, Railways, Metro stations, malls, and forests need prior approval.',
      icon: Icons.assignment_turned_in_rounded,
      color: PhotoraColors.sunsetOrange,
    ),
    _RightCardData(
      badge: 'NO-SHOOT',
      title: 'Respect Restricted Areas',
      summary:
          'Defence bases, borders, airport security checkpoints, and courtrooms strictly prohibit photography without official clearance.',
      icon: Icons.shield_rounded,
      color: PhotoraColors.crimsonRestricted,
    ),
    _RightCardData(
      badge: 'SAFETY FIRST',
      title: 'Protect Children & Dignity',
      summary:
          'Always get permission from a parent, guardian, or teacher before photographing identifiable children.',
      icon: Icons.child_care_rounded,
      color: PhotoraColors.consentPurple,
    ),
  ];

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
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [PhotoraColors.electricPurple, PhotoraColors.neonPink],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.balance_rounded, color: Colors.white, size: 17),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Know Your Rights',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          'Simple, balanced legal awareness for shooting safely across India.',
          style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        ..._rights.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassSurface(
              borderRadius: 20,
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: item.color.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(item.icon, color: item.color, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: item.color.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            item.badge,
                            style: TextStyle(
                              color: item.color,
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item.title,
                          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item.summary,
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
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: PhotoraColors.emeraldSafe.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: PhotoraColors.emeraldSafe.withValues(alpha: 0.30)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.info_outline_rounded, color: PhotoraColors.emeraldSafe, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'If Asked to Delete a Photo',
                      style: textTheme.labelLarge?.copyWith(
                        color: PhotoraColors.emeraldSafe,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'For private individuals asking kindly, deleting is good etiquette. Near restricted or security zones, always cooperate calmly with lawful directions — if unsure, politely ask to speak with a senior officer.',
                      style: textTheme.bodySmall?.copyWith(height: 1.4),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
