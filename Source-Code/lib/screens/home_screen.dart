import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/law_topic.dart';
import '../models/user_session.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_surface.dart';
import '../widgets/gradient_card.dart';
import '../widgets/law_detail_sheet.dart';
import '../widgets/status_badge.dart';

class _CategoryMeta {
  const _CategoryMeta(this.name, this.subtitle, this.icon, this.colors);

  final String name;
  final String subtitle;
  final IconData icon;
  final List<Color> colors;
}

class _TipCardData {
  const _TipCardData({
    required this.badge,
    required this.title,
    required this.body,
    required this.icon,
    required this.color,
  });

  final String badge;
  final String title;
  final String body;
  final IconData icon;
  final Color color;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.session,
    required this.bookmarks,
    required this.highScore,
    required this.savedCheckCount,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.onToggleBookmark,
    required this.onNavigate,
    required this.onOpenLawsWithStatus,
    required this.onOpenLawsWithCategory,
    required this.onOpenQuizTab,
    required this.onSignOut,
  });

  final UserSession? session;
  final Set<String> bookmarks;
  final int highScore;
  final int savedCheckCount;
  final bool isDarkMode;
  final VoidCallback onToggleTheme;
  final ValueChanged<String> onToggleBookmark;
  final ValueChanged<int> onNavigate;
  final ValueChanged<LegalStatus> onOpenLawsWithStatus;
  final ValueChanged<String> onOpenLawsWithCategory;
  final ValueChanged<bool> onOpenQuizTab;
  final VoidCallback onSignOut;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _byteIndex = 0;

  static const List<_CategoryMeta> _categories = [
    _CategoryMeta(
      'Street',
      'Markets, roads & city life',
      Icons.storefront_rounded,
      [PhotoraColors.emeraldSafe, PhotoraColors.peacockTeal],
    ),
    _CategoryMeta(
      'Public Events',
      'Festivals, parades & gatherings',
      Icons.celebration_rounded,
      [PhotoraColors.sunsetOrange, PhotoraColors.marigold],
    ),
    _CategoryMeta(
      'Privacy',
      'Consent, portraits & minors',
      Icons.privacy_tip_rounded,
      [PhotoraColors.neonPink, PhotoraColors.electricPurple],
    ),
    _CategoryMeta(
      'Social Media',
      'Reels, credits & online safety',
      Icons.share_rounded,
      [PhotoraColors.oceanBlue, PhotoraColors.peacockTeal],
    ),
    _CategoryMeta(
      'Restrictions',
      'Airports, hospitals & defence',
      Icons.shield_rounded,
      [PhotoraColors.crimsonRestricted, PhotoraColors.neonPink],
    ),
    _CategoryMeta(
      'Commercial',
      'Ads, brands & paid shoots',
      Icons.business_center_rounded,
      [PhotoraColors.electricPurple, PhotoraColors.oceanBlue],
    ),
  ];

  static const List<_TipCardData> _proTips = [
    _TipCardData(
      badge: 'STREET TIP',
      title: 'Smile & Ask First',
      body: 'A quick verbal ask or showing the frame builds trust and prevents conflicts during close-up street portraits.',
      icon: Icons.sentiment_satisfied_alt_rounded,
      color: PhotoraColors.emeraldSafe,
    ),
    _TipCardData(
      badge: 'DRONE CHECK',
      title: 'Screenshot Zone Map',
      body: 'Save a screenshot of the Digital Sky airspace map before travelling so you can show Green Zone status offline.',
      icon: Icons.map_rounded,
      color: PhotoraColors.peacockTeal,
    ),
    _TipCardData(
      badge: 'WILDLIFE ETHICS',
      title: 'Strip GPS Metadata',
      body: 'Remove exact location EXIF tags before posting rare species photos online to protect habitats from poachers.',
      icon: Icons.location_off_rounded,
      color: PhotoraColors.saffron,
    ),
    _TipCardData(
      badge: 'HERITAGE SITES',
      title: 'Go Handheld Early',
      body: 'Skip tripods at ASI monuments unless permitted — golden-hour handheld shooting is faster and hassle-free.',
      icon: Icons.wb_sunny_rounded,
      color: PhotoraColors.lotusPink,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _nextByte() {
    setState(() {
      _byteIndex = (_byteIndex + 1) % PhotoraData.lawBytes.length;
    });
  }

  List<LawTopic> get _searchResults {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) return const [];
    return PhotoraData.lawTopics.where((topic) {
      return topic.title.toLowerCase().contains(query) ||
          topic.category.toLowerCase().contains(query) ||
          topic.citation.toLowerCase().contains(query) ||
          topic.summary.toLowerCase().contains(query) ||
          topic.tags.any((t) => t.toLowerCase().contains(query));
    }).toList();
  }

  void _openProfileSheet(BuildContext context) {
    final session = widget.session;
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final isGuest = session?.isGuest ?? true;
    final accent = isGuest ? PhotoraColors.peacockTeal : PhotoraColors.royalIndigo;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (ctx) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(22, 14, 22, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: colorScheme.outlineVariant,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: accent.withValues(alpha: 0.16),
                    child: Icon(
                      isGuest ? Icons.explore_rounded : Icons.person_rounded,
                      color: accent,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          session?.displayName ?? 'Guest Explorer',
                          style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          isGuest
                              ? 'Guest Mode • ${session?.photographerType ?? 'Exploring'}'
                              : '${session?.photographerType ?? 'Photographer'}${(session?.city.isNotEmpty ?? false) ? ' • ${session!.city}' : ''}',
                          style: textTheme.bodySmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (!isGuest && (session?.email.isNotEmpty ?? false))
                          Text(
                            session!.email,
                            style: textTheme.bodySmall?.copyWith(color: colorScheme.outline),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: _ProfileStatBox(
                      label: 'Bookmarks',
                      value: '${widget.bookmarks.length}',
                      color: PhotoraColors.saffron,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ProfileStatBox(
                      label: 'Checks',
                      value: '${widget.savedCheckCount}',
                      color: PhotoraColors.peacockTeal,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _ProfileStatBox(
                      label: 'Quiz Best',
                      value: '${widget.highScore}/${PhotoraData.quizQuestions.length}',
                      color: PhotoraColors.royalIndigo,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: CircleAvatar(
                  backgroundColor: PhotoraColors.marigold.withValues(alpha: 0.16),
                  child: Icon(
                    widget.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    color: PhotoraColors.saffron,
                  ),
                ),
                title: Text(
                  widget.isDarkMode ? 'Switch to Light Mode' : 'Switch to Dark Mode',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                onTap: () {
                  Navigator.pop(ctx);
                  widget.onToggleTheme();
                },
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () {
                    Navigator.pop(ctx);
                    widget.onSignOut();
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: accent,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: Icon(isGuest ? Icons.login_rounded : Icons.logout_rounded),
                  label: Text(
                    isGuest ? 'Sign In / Create Account' : 'Sign Out',
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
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
    final activeByte = PhotoraData.lawBytes[_byteIndex];
    final searchResults = _searchResults;
    final isSearching = _searchController.text.trim().isNotEmpty;
    final totalQuestions = PhotoraData.quizQuestions.length;
    final quizRatio = totalQuestions == 0 ? 0.0 : widget.highScore / totalQuestions;

    final allowedCount = PhotoraData.lawTopics
        .where((t) => t.status == LegalStatus.allowed)
        .length;
    final permitCount = PhotoraData.lawTopics
        .where((t) => t.status == LegalStatus.permitRequired)
        .length;
    final consentCount = PhotoraData.lawTopics
        .where((t) => t.status == LegalStatus.consentRequired)
        .length;
    final restrictedCount = PhotoraData.lawTopics
        .where((t) => t.status == LegalStatus.restricted)
        .length;

    final bookmarkedTopics = PhotoraData.lawTopics
        .where((topic) => widget.bookmarks.contains(topic.id))
        .toList();

    final firstName = widget.session?.firstName ?? 'Explorer';
    final isGuest = widget.session?.isGuest ?? true;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 108),
        children: [
          // Modern Profile & Brand Header
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [PhotoraColors.royalIndigo, PhotoraColors.lotusPink],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(Icons.camera_enhance_rounded, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hi, $firstName',
                      style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    Text(
                      isGuest
                          ? 'Photora • Guest Mode'
                          : 'Photora • ${widget.session!.photographerType}',
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton.filledTonal(
                tooltip: widget.isDarkMode ? 'Switch to light theme' : 'Switch to dark theme',
                onPressed: widget.onToggleTheme,
                icon: Icon(
                  widget.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  size: 20,
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: () => _openProfileSheet(context),
                child: Container(
                  padding: const EdgeInsets.all(2.5),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [PhotoraColors.lotusPink, PhotoraColors.saffron, PhotoraColors.royalIndigo],
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 19,
                    backgroundColor: colorScheme.surface,
                    child: Icon(
                      isGuest ? Icons.explore_rounded : Icons.person_rounded,
                      color: isGuest ? PhotoraColors.peacockTeal : PhotoraColors.royalIndigo,
                      size: 21,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Live Dashboard Search Bar
          TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search laws, ASI, drones, police, privacy...',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: isSearching
                  ? IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() {});
                      },
                      icon: const Icon(Icons.close_rounded),
                    )
                  : IconButton(
                      tooltip: 'Scenario checker',
                      onPressed: () => widget.onNavigate(2),
                      icon: const Icon(Icons.tune_rounded, color: PhotoraColors.royalIndigo),
                    ),
            ),
          ),

          // Instant Search Results Preview
          if (isSearching) ...[
            const SizedBox(height: 12),
            if (searchResults.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Row(
                    children: [
                      Icon(Icons.search_off_rounded, color: colorScheme.outline),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'No laws matched "${_searchController.text.trim()}". Try "drone", "ASI", or "minor".',
                          style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...searchResults.take(4).map(
                (topic) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    child: ListTile(
                      onTap: () => showLawDetailSheet(
                        context: context,
                        topic: topic,
                        isBookmarked: widget.bookmarks.contains(topic.id),
                        onToggleBookmark: () => widget.onToggleBookmark(topic.id),
                      ),
                      leading: CircleAvatar(
                        backgroundColor: topic.accentColor.withValues(alpha: 0.14),
                        child: Icon(topic.icon, color: topic.accentColor),
                      ),
                      title: Text(topic.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: StatusBadge(status: topic.status, compact: true),
                      ),
                      trailing: const Icon(Icons.chevron_right_rounded),
                    ),
                  ),
                ),
              ),
          ],

          const SizedBox(height: 18),

          // Hero Banner
          GradientCard(
            colors: PhotoraColors.heroGradient,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: const Text(
                    'KNOW YOUR LENS • KNOW YOUR LAW',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Shoot boldly across India.\nStay legally aware.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    height: 1.2,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: () => widget.onNavigate(2),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: PhotoraColors.royalIndigo,
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 11),
                      ),
                      icon: const Icon(Icons.fact_check_rounded, size: 18),
                      label: const Text('Can I Shoot Here?', style: TextStyle(fontWeight: FontWeight.w800)),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _openProfileSheet(context),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(color: Colors.white.withValues(alpha: 0.72)),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                      ),
                      icon: const Icon(Icons.badge_rounded, size: 18),
                      label: const Text('My Profile', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // 6 Colourful Categories Grid
          Row(
            children: [
              Text(
                '6 Colourful Categories',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => widget.onOpenLawsWithCategory('All'),
                child: const Text('View all'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.48,
            ),
            itemBuilder: (context, index) {
              final cat = _categories[index];
              return GradientCard(
                colors: cat.colors,
                borderRadius: 22,
                padding: const EdgeInsets.all(14),
                onTap: () => widget.onOpenLawsWithCategory(cat.name),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.24),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(cat.icon, color: Colors.white, size: 19),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white.withValues(alpha: 0.85),
                          size: 17,
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cat.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          cat.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.88),
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),

          const SizedBox(height: 22),

          // Quick Legal Pulse Grid
          Text(
            'Quick Legal Pulse',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _PulseTile(
                  count: '$allowedCount',
                  label: 'Allowed',
                  color: PhotoraColors.emeraldSafe,
                  icon: Icons.check_circle_rounded,
                  onTap: () => widget.onOpenLawsWithStatus(LegalStatus.allowed),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _PulseTile(
                  count: '$permitCount',
                  label: 'Permit',
                  color: PhotoraColors.amberCaution,
                  icon: Icons.assignment_rounded,
                  onTap: () => widget.onOpenLawsWithStatus(LegalStatus.permitRequired),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _PulseTile(
                  count: '$consentCount',
                  label: 'Consent',
                  color: PhotoraColors.consentPurple,
                  icon: Icons.handshake_rounded,
                  onTap: () => widget.onOpenLawsWithStatus(LegalStatus.consentRequired),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _PulseTile(
                  count: '$restrictedCount',
                  label: 'Restricted',
                  color: PhotoraColors.crimsonRestricted,
                  icon: Icons.block_rounded,
                  onTap: () => widget.onOpenLawsWithStatus(LegalStatus.restricted),
                ),
              ),
            ],
          ),

          const SizedBox(height: 22),

          // Daily Legal Quiz Challenge Card
          GradientCard(
            colors: const [PhotoraColors.peacockTeal, Color(0xFF0088A9), PhotoraColors.royalIndigo],
            padding: const EdgeInsets.all(18),
            onTap: () => widget.onOpenQuizTab(true),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.emoji_events_rounded, size: 13, color: PhotoraColors.marigold),
                          SizedBox(width: 4),
                          Text(
                            'QUIZ CHALLENGE',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Best: ${widget.highScore}/$totalQuestions',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Text(
                  'Test your Indian photography law IQ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: quizRatio,
                    minHeight: 7,
                    backgroundColor: Colors.white.withValues(alpha: 0.22),
                    valueColor: const AlwaysStoppedAnimation<Color>(PhotoraColors.marigold),
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: () => widget.onOpenQuizTab(true),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: PhotoraColors.royalIndigo,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      ),
                      icon: const Icon(Icons.play_arrow_rounded, size: 18),
                      label: const Text('Start Quiz', style: TextStyle(fontWeight: FontWeight.w800)),
                    ),
                    TextButton.icon(
                      onPressed: () => widget.onOpenQuizTab(false),
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.white.withValues(alpha: 0.16),
                      ),
                      icon: const Icon(Icons.auto_awesome_rounded, size: 16),
                      label: const Text('Myth Busters', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // Pro Tips Carousel
          Text(
            'Field Tips for Photographers',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 146,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _proTips.length,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final tip = _proTips[index];
                return SizedBox(
                  width: 248,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: tip.color.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  tip.badge,
                                  style: TextStyle(
                                    color: tip.color,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Icon(tip.icon, color: tip.color, size: 19),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            tip.title,
                            style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                          ),
                          const SizedBox(height: 4),
                          Expanded(
                            child: Text(
                              tip.body,
                              maxLines: 3,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.onSurfaceVariant,
                                height: 1.38,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 18),

          // Rotating Law Byte Spotlight
          GlassSurface(
            borderRadius: 22,
            padding: const EdgeInsets.all(18),
            onTap: _nextByte,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: PhotoraColors.oceanBlue.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'LAW BYTE • ${activeByte.tag}',
                        style: const TextStyle(
                          color: PhotoraColors.oceanBlue,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.refresh_rounded, size: 18, color: PhotoraColors.oceanBlue),
                    const SizedBox(width: 4),
                    Text(
                      '${_byteIndex + 1}/${PhotoraData.lawBytes.length}',
                      style: textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  activeByte.headline,
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Text(
                  activeByte.detail,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Know Your Rights Quick Banner
          GradientCard(
            colors: const [
              PhotoraColors.electricPurple,
              PhotoraColors.neonPink,
              PhotoraColors.sunsetOrange,
            ],
            borderRadius: 22,
            padding: const EdgeInsets.all(18),
            onTap: () => widget.onNavigate(4),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(Icons.balance_rounded, color: Colors.white, size: 26),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Know Your Rights',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Simple legal awareness, privacy ethics & polite scripts',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.90),
                          fontSize: 12.5,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_rounded, color: Colors.white),
              ],
            ),
          ),

          if (bookmarkedTopics.isNotEmpty) ...[
            const SizedBox(height: 20),
            Row(
              children: [
                Text(
                  'Your Bookmarks',
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => widget.onNavigate(1),
                  child: const Text('See all'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ...bookmarkedTopics.take(2).map(
              (topic) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    onTap: () => showLawDetailSheet(
                      context: context,
                      topic: topic,
                      isBookmarked: true,
                      onToggleBookmark: () => widget.onToggleBookmark(topic.id),
                    ),
                    leading: CircleAvatar(
                      backgroundColor: topic.accentColor.withValues(alpha: 0.14),
                      child: Icon(topic.icon, color: topic.accentColor),
                    ),
                    title: Text(
                      topic.title,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: StatusBadge(status: topic.status, compact: true),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _PulseTile extends StatelessWidget {
  const _PulseTile({
    required this.count,
    required this.label,
    required this.color,
    required this.icon,
    required this.onTap,
  });

  final String count;
  final String label;
  final Color color;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color.withValues(alpha: 0.28)),
          ),
          child: Row(
            children: [
              Icon(icon, color: color, size: 22),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    count,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w900,
                      color: color,
                    ),
                  ),
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileStatBox extends StatelessWidget {
  const _ProfileStatBox({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
