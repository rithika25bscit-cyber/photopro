import 'package:material_ui/material_ui.dart';

import '../data/real_life_situations.dart';
import '../models/law_topic.dart';
import '../theme/app_theme.dart';
import 'glass_surface.dart';
import 'status_badge.dart';

class RealLifeSituationsSection extends StatefulWidget {
  const RealLifeSituationsSection({super.key});

  @override
  State<RealLifeSituationsSection> createState() =>
      _RealLifeSituationsSectionState();
}

class _RealLifeSituationsSectionState extends State<RealLifeSituationsSection> {
  LegalStatus? _filter;
  final Set<int> _expanded = {1};

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final items = RealLifeSituationsData.items.where((item) {
      return _filter == null || item.status == _filter;
    }).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [PhotoraColors.oceanBlue, PhotoraColors.electricPurple],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 17),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '15 Real-Life Situations',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          'Tap any everyday Indian photography scenario to see the simple explanation.',
          style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              FilterChip(
                label: const Text('All (15)', style: TextStyle(fontSize: 12)),
                selected: _filter == null,
                onSelected: (_) => setState(() => _filter = null),
              ),
              const SizedBox(width: 8),
              ...LegalStatus.values.map(
                (status) => Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(status.shortLabel, style: const TextStyle(fontSize: 12)),
                    selected: _filter == status,
                    selectedColor: status.color.withValues(alpha: 0.2),
                    onSelected: (_) => setState(() {
                      _filter = _filter == status ? null : status;
                    }),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...items.map((item) {
          final isOpen = _expanded.contains(item.number);
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassSurface(
              borderRadius: 20,
              padding: const EdgeInsets.all(14),
              onTap: () {
                setState(() {
                  if (isOpen) {
                    _expanded.remove(item.number);
                  } else {
                    _expanded.add(item.number);
                  }
                });
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: item.status.color.withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item.icon, color: item.status.color, size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  '#${item.number}',
                                  style: textTheme.labelSmall?.copyWith(
                                    color: item.status.color,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                StatusBadge(status: item.status, compact: true),
                              ],
                            ),
                            const SizedBox(height: 5),
                            Text(
                              item.title,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        isOpen ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    item.scenario,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.38,
                    ),
                  ),
                  if (isOpen) ...[
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: item.status.color.withValues(alpha: 0.09),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Explanation',
                            style: textTheme.labelSmall?.copyWith(
                              color: item.status.color,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(item.explanation, style: textTheme.bodySmall?.copyWith(height: 1.4)),
                          const SizedBox(height: 8),
                          Text(
                            'What to do: ${item.whatToDo}',
                            style: textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            item.citation,
                            style: textTheme.labelSmall?.copyWith(
                              color: colorScheme.onSurfaceVariant,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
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
