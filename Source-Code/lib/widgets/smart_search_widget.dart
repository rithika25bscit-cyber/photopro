import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../data/real_life_situations.dart';
import '../models/law_topic.dart';
import '../theme/app_theme.dart';
import 'glass_surface.dart';
import 'law_detail_sheet.dart';
import 'status_badge.dart';

class SmartSearchWidget extends StatefulWidget {
  const SmartSearchWidget({
    super.key,
    required this.bookmarks,
    required this.onToggleBookmark,
    required this.onOpenChecker,
    required this.onOpenCategory,
  });

  final Set<String> bookmarks;
  final ValueChanged<String> onToggleBookmark;
  final VoidCallback onOpenChecker;
  final ValueChanged<String> onOpenCategory;

  @override
  State<SmartSearchWidget> createState() => _SmartSearchWidgetState();
}

class _SmartSearchWidgetState extends State<SmartSearchWidget> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  static const List<String> _popularSuggestions = [
    'Airport',
    'ASI Monument',
    'Drone',
    'Hospital',
    'Metro',
    'Children',
    'Privacy',
    'Police',
    'Copyright',
    'Commercial',
  ];

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _applySuggestion(String term) {
    _controller.text = term;
    _controller.selection = TextSelection.fromPosition(
      TextPosition(offset: term.length),
    );
    setState(() {});
  }

  List<String> _buildDynamicSuggestions(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return _popularSuggestions;

    final seen = <String>{};
    final matches = <String>[];

    void add(String candidate) {
      final key = candidate.toLowerCase();
      if (key.contains(q) && seen.add(key)) {
        matches.add(candidate);
      }
    }

    for (final term in _popularSuggestions) {
      add(term);
    }
    for (final topic in PhotoraData.lawTopics) {
      for (final tag in topic.tags) {
        add(_capitalize(tag));
      }
    }
    return matches.take(6).toList();
  }

  String _capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }

  List<LawTopic> _matchLaws(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return PhotoraData.lawTopics.where((topic) {
      return topic.title.toLowerCase().contains(q) ||
          topic.category.toLowerCase().contains(q) ||
          topic.citation.toLowerCase().contains(q) ||
          topic.simpleSummary.toLowerCase().contains(q) ||
          topic.summary.toLowerCase().contains(q) ||
          topic.tags.any((t) => t.toLowerCase().contains(q));
    }).toList();
  }

  List<RealLifeSituation> _matchSituations(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return RealLifeSituationsData.items.where((item) {
      return item.title.toLowerCase().contains(q) ||
          item.scenario.toLowerCase().contains(q) ||
          item.explanation.toLowerCase().contains(q) ||
          item.citation.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final query = _controller.text.trim();
    final isSearching = query.isNotEmpty;
    final suggestions = _buildDynamicSuggestions(query);
    final lawMatches = _matchLaws(query);
    final situationMatches = _matchSituations(query);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controller,
          focusNode: _focusNode,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: 'Smart search: airport, drone, ASI, privacy...',
            prefixIcon: const Icon(
              Icons.auto_awesome_rounded,
              color: PhotoraColors.electricPurple,
            ),
            suffixIcon: isSearching
                ? IconButton(
                    tooltip: 'Clear search',
                    onPressed: () {
                      _controller.clear();
                      setState(() {});
                    },
                    icon: const Icon(Icons.close_rounded),
                  )
                : IconButton(
                    tooltip: 'Scenario checker',
                    onPressed: widget.onOpenChecker,
                    icon: const Icon(
                      Icons.tune_rounded,
                      color: PhotoraColors.electricPurple,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 34,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: suggestions.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final term = suggestions[index];
              final isSelected = query.toLowerCase() == term.toLowerCase();
              return ActionChip(
                avatar: Icon(
                  isSearching ? Icons.search_rounded : Icons.trending_up_rounded,
                  size: 14,
                  color: isSelected ? Colors.white : PhotoraColors.electricPurple,
                ),
                label: Text(
                  term,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? Colors.white : colorScheme.onSurface,
                  ),
                ),
                backgroundColor: isSelected
                    ? PhotoraColors.electricPurple
                    : colorScheme.surface.withValues(alpha: 0.72),
                side: BorderSide(
                  color: isSelected
                      ? PhotoraColors.electricPurple
                      : PhotoraColors.electricPurple.withValues(alpha: 0.2),
                ),
                onPressed: () => _applySuggestion(term),
              );
            },
          ),
        ),
        if (isSearching) ...[
          const SizedBox(height: 12),
          if (lawMatches.isEmpty && situationMatches.isEmpty)
            GlassSurface(
              borderRadius: 18,
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Icon(Icons.search_off_rounded, color: colorScheme.outline),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'No instant match for "$query". Tap a suggestion chip above or browse all laws.',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else ...[
            if (lawMatches.isNotEmpty) ...[
              Text(
                'Legal Guides (${lawMatches.length})',
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: PhotoraColors.electricPurple,
                ),
              ),
              const SizedBox(height: 6),
              ...lawMatches.take(3).map(
                (topic) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: GlassSurface(
                    borderRadius: 18,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    onTap: () => showLawDetailSheet(
                      context: context,
                      topic: topic,
                      isBookmarked: widget.bookmarks.contains(topic.id),
                      onToggleBookmark: () => widget.onToggleBookmark(topic.id),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 19,
                          backgroundColor: topic.accentColor.withValues(alpha: 0.14),
                          child: Icon(topic.icon, color: topic.accentColor, size: 19),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                topic.title,
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 3),
                              StatusBadge(status: topic.status, compact: true),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded, size: 18),
                      ],
                    ),
                  ),
                ),
              ),
            ],
            if (situationMatches.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                'Real-Life Situations (${situationMatches.length})',
                style: textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: PhotoraColors.oceanBlue,
                ),
              ),
              const SizedBox(height: 6),
              ...situationMatches.take(2).map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: GlassSurface(
                    borderRadius: 18,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    onTap: widget.onOpenChecker,
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 19,
                          backgroundColor: item.status.color.withValues(alpha: 0.14),
                          child: Icon(item.icon, color: item.status.color, size: 18),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.title,
                                style: textTheme.bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.explanation,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.bodySmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_rounded, size: 16),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ],
      ],
    );
  }
}
