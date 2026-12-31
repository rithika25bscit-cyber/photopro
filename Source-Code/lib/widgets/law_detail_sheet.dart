import 'package:material_ui/material_ui.dart';

import '../models/law_topic.dart';
import '../theme/app_theme.dart';
import 'status_badge.dart';

Future<void> showLawDetailSheet({
  required BuildContext context,
  required LawTopic topic,
  required bool isBookmarked,
  required VoidCallback onToggleBookmark,
  bool isCompleted = false,
  VoidCallback? onToggleCompleted,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).colorScheme.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (ctx) => _LawDetailSheetContent(
      topic: topic,
      initialBookmarked: isBookmarked,
      onToggleBookmark: onToggleBookmark,
      initialCompleted: isCompleted,
      onToggleCompleted: onToggleCompleted,
    ),
  );
}

class _LawDetailSheetContent extends StatefulWidget {
  const _LawDetailSheetContent({
    required this.topic,
    required this.initialBookmarked,
    required this.onToggleBookmark,
    required this.initialCompleted,
    required this.onToggleCompleted,
  });

  final LawTopic topic;
  final bool initialBookmarked;
  final VoidCallback onToggleBookmark;
  final bool initialCompleted;
  final VoidCallback? onToggleCompleted;

  @override
  State<_LawDetailSheetContent> createState() => _LawDetailSheetContentState();
}

class _LawDetailSheetContentState extends State<_LawDetailSheetContent> {
  late bool _bookmarked;
  late bool _completed;

  @override
  void initState() {
    super.initState();
    _bookmarked = widget.initialBookmarked;
    _completed = widget.initialCompleted;
  }

  @override
  Widget build(BuildContext context) {
    final topic = widget.topic;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.78,
      minChildSize: 0.5,
      maxChildSize: 0.94,
      builder: (context, scrollController) {
        return ListView(
          controller: scrollController,
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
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
            const SizedBox(height: 18),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: topic.accentColor.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(topic.icon, color: topic.accentColor, size: 28),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StatusBadge(status: topic.status),
                      const SizedBox(height: 8),
                      Text(
                        topic.title,
                        style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: _bookmarked ? 'Remove bookmark' : 'Bookmark law',
                  onPressed: () {
                    setState(() => _bookmarked = !_bookmarked);
                    widget.onToggleBookmark();
                  },
                  icon: Icon(
                    _bookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
                    color: _bookmarked ? PhotoraColors.saffron : colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: topic.accentColor.withValues(alpha: 0.09),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(Icons.menu_book_rounded, size: 18, color: topic.accentColor),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      topic.citation,
                      style: textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: topic.accentColor,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: PhotoraColors.emeraldSafe.withValues(alpha: 0.11),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: PhotoraColors.emeraldSafe.withValues(alpha: 0.35),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.auto_stories_rounded, size: 17, color: PhotoraColors.emeraldSafe),
                      SizedBox(width: 7),
                      Text(
                        'IN SIMPLE WORDS',
                        style: TextStyle(
                          color: PhotoraColors.emeraldSafe,
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    topic.simpleSummary,
                    style: textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: PhotoraColors.oceanBlue.withValues(alpha: 0.10),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: PhotoraColors.oceanBlue.withValues(alpha: 0.32),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.photo_camera_front_rounded, size: 17, color: PhotoraColors.oceanBlue),
                      SizedBox(width: 7),
                      Text(
                        'REAL-LIFE EXAMPLE',
                        style: TextStyle(
                          color: PhotoraColors.oceanBlue,
                          fontSize: 11,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    topic.realLifeExample,
                    style: textTheme.bodyMedium?.copyWith(height: 1.45),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Legal Details',
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 6),
            Text(
              topic.summary,
              style: textTheme.bodyMedium?.copyWith(height: 1.5),
            ),
            const SizedBox(height: 20),
            Text(
              'Do\'s',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: PhotoraColors.emeraldSafe,
              ),
            ),
            const SizedBox(height: 8),
            ...topic.dos.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.check_circle_rounded, size: 18, color: PhotoraColors.emeraldSafe),
                    const SizedBox(width: 10),
                    Expanded(child: Text(item, style: textTheme.bodyMedium)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'Don\'ts',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: PhotoraColors.crimsonRestricted,
              ),
            ),
            const SizedBox(height: 8),
            ...topic.donts.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.cancel_rounded, size: 18, color: PhotoraColors.crimsonRestricted),
                    const SizedBox(width: 10),
                    Expanded(child: Text(item, style: textTheme.bodyMedium)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: PhotoraColors.marigold.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: PhotoraColors.marigold.withValues(alpha: 0.4)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_rounded, color: PhotoraColors.saffron),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Field Tip',
                          style: textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: PhotoraColors.saffron,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(topic.practicalTip, style: textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (widget.onToggleCompleted != null) ...[
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    setState(() => _completed = !_completed);
                    widget.onToggleCompleted!();
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: _completed
                        ? PhotoraColors.emeraldSafe
                        : PhotoraColors.electricPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: Icon(
                    _completed ? Icons.check_circle_rounded : Icons.task_alt_rounded,
                  ),
                  label: Text(
                    _completed ? 'Lesson Completed' : 'Mark Lesson as Complete',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
