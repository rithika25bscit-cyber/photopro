import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/law_topic.dart';
import '../theme/app_theme.dart';
import '../widgets/law_detail_sheet.dart';
import '../widgets/status_badge.dart';

class LawsScreen extends StatefulWidget {
  const LawsScreen({
    super.key,
    required this.bookmarks,
    required this.onToggleBookmark,
    this.completedLessons = const {},
    this.onToggleCompleted,
    this.initialStatusFilter,
    this.initialCategoryFilter,
  });

  final Set<String> bookmarks;
  final ValueChanged<String> onToggleBookmark;
  final Set<String> completedLessons;
  final ValueChanged<String>? onToggleCompleted;
  final LegalStatus? initialStatusFilter;
  final String? initialCategoryFilter;

  @override
  State<LawsScreen> createState() => _LawsScreenState();
}

class _LawsScreenState extends State<LawsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedCategory = 'All';
  LegalStatus? _selectedStatus;

  @override
  void initState() {
    super.initState();
    _selectedStatus = widget.initialStatusFilter;
    _selectedCategory = widget.initialCategoryFilter ?? 'All';
  }

  @override
  void didUpdateWidget(covariant LawsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialStatusFilter != oldWidget.initialStatusFilter ||
        widget.initialCategoryFilter != oldWidget.initialCategoryFilter) {
      setState(() {
        _selectedStatus = widget.initialStatusFilter;
        _selectedCategory = widget.initialCategoryFilter ?? 'All';
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool _matchesCategory(LawTopic topic, String selected) {
    if (selected == 'All') return true;
    final tags = topic.tags;
    switch (selected) {
      case 'Street':
        return topic.category == 'Public Spaces' ||
            topic.category == 'Constitution' ||
            tags.contains('street') ||
            tags.contains('market');
      case 'Public Events':
        return tags.contains('festival') ||
            tags.contains('public') ||
            topic.id == 'art-19-expression' ||
            topic.id == 'streets-markets' ||
            topic.id == 'police-public-servants';
      case 'Privacy':
        return topic.category == 'Privacy' ||
            topic.status == LegalStatus.consentRequired ||
            tags.contains('privacy');
      case 'Social Media':
        return topic.id == 'it-act-voyeurism' ||
            topic.id == 'copyright-panorama' ||
            topic.id == 'art-21-privacy' ||
            tags.contains('cybercrime') ||
            tags.contains('copyright');
      case 'Restrictions':
        return topic.status == LegalStatus.restricted ||
            topic.category == 'Security' ||
            topic.category == 'Transit';
      case 'Commercial':
        return tags.contains('commercial') ||
            tags.contains('permit') ||
            topic.id == 'asi-monuments' ||
            topic.id == 'copyright-panorama' ||
            topic.id == 'drones-dgca';
      default:
        return topic.category == selected;
    }
  }

  List<LawTopic> get _filteredTopics {
    final query = _searchController.text.trim().toLowerCase();
    return PhotoraData.lawTopics.where((topic) {
      final matchesCategory = _matchesCategory(topic, _selectedCategory);
      final matchesStatus = _selectedStatus == null || topic.status == _selectedStatus;
      final matchesQuery = query.isEmpty ||
          topic.title.toLowerCase().contains(query) ||
          topic.citation.toLowerCase().contains(query) ||
          topic.summary.toLowerCase().contains(query) ||
          topic.tags.any((t) => t.toLowerCase().contains(query));
      return matchesCategory && matchesStatus && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final topics = _filteredTopics;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Rights & Laws Guide',
                  style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                Text(
                  'Search Indian public photography rules & privacy norms',
                  style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'Search ASI, drones, privacy, police, metro...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 42,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              scrollDirection: Axis.horizontal,
              itemCount: PhotoraData.lawCategories.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = PhotoraData.lawCategories[index];
                final isSelected = _selectedCategory == category;
                return ChoiceChip(
                  label: Text(category),
                  selected: isSelected,
                  onSelected: (_) => setState(() => _selectedCategory = category),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 36,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              scrollDirection: Axis.horizontal,
              children: [
                FilterChip(
                  label: const Text('All statuses', style: TextStyle(fontSize: 12)),
                  selected: _selectedStatus == null,
                  onSelected: (_) => setState(() => _selectedStatus = null),
                ),
                const SizedBox(width: 8),
                ...LegalStatus.values.map(
                  (status) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(status.shortLabel, style: const TextStyle(fontSize: 12)),
                      selected: _selectedStatus == status,
                      selectedColor: status.color.withValues(alpha: 0.2),
                      onSelected: (_) => setState(() {
                        _selectedStatus = _selectedStatus == status ? null : status;
                      }),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                color: PhotoraColors.electricPurple.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: PhotoraColors.electricPurple.withValues(alpha: 0.2),
                ),
              ),
              child: const Row(
                children: [
                  Icon(Icons.lightbulb_outline_rounded, size: 18, color: PhotoraColors.electricPurple),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Easy Rule: Public view = usually OK • Permit/Consent = ask first • Security/Private = never shoot.',
                      style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, height: 1.3),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: topics.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.search_off_rounded, size: 52, color: colorScheme.outline),
                          const SizedBox(height: 12),
                          Text(
                            'No matching topics found',
                            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 6),
                          TextButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _selectedCategory = 'All';
                                _selectedStatus = null;
                              });
                            },
                            child: const Text('Reset filters'),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(18, 4, 18, 108),
                    itemCount: topics.length,
                    itemBuilder: (context, index) {
                      final topic = topics[index];
                      final isBookmarked = widget.bookmarks.contains(topic.id);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Card(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(22),
                            onTap: () => showLawDetailSheet(
                              context: context,
                              topic: topic,
                              isBookmarked: isBookmarked,
                              onToggleBookmark: () => widget.onToggleBookmark(topic.id),
                              isCompleted: widget.completedLessons.contains(topic.id),
                              onToggleCompleted: widget.onToggleCompleted == null
                                  ? null
                                  : () => widget.onToggleCompleted!(topic.id),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 46,
                                        height: 46,
                                        decoration: BoxDecoration(
                                          color: topic.accentColor.withValues(alpha: 0.14),
                                          borderRadius: BorderRadius.circular(14),
                                        ),
                                        child: Icon(topic.icon, color: topic.accentColor),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            StatusBadge(status: topic.status, compact: true),
                                            const SizedBox(height: 6),
                                            Text(
                                              topic.title,
                                              style: textTheme.titleMedium?.copyWith(
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        tooltip: isBookmarked ? 'Remove bookmark' : 'Bookmark',
                                        onPressed: () => widget.onToggleBookmark(topic.id),
                                        icon: Icon(
                                          isBookmarked
                                              ? Icons.bookmark_rounded
                                              : Icons.bookmark_border_rounded,
                                          color: isBookmarked
                                              ? PhotoraColors.saffron
                                              : colorScheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Text(
                                    topic.simpleSummary,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                      height: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.gavel_rounded,
                                        size: 14,
                                        color: topic.accentColor,
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          topic.citation,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: textTheme.labelMedium?.copyWith(
                                            color: topic.accentColor,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                      const Icon(Icons.chevron_right_rounded, size: 18),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
