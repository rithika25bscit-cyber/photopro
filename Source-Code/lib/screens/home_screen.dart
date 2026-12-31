import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/law_topic.dart';
import '../models/user_session.dart';
import '../theme/app_theme.dart';
import '../widgets/gradient_card.dart';
import '../widgets/law_detail_sheet.dart';
import '../widgets/status_badge.dart';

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
    required this.onOpenQuizTab,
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
  final ValueChanged<bool> onOpenQuizTab;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _byteIndex = 0;

  void _nextByte() {
    setState(() {
      _byteIndex = (_byteIndex + 1) % PhotoraData.lawBytes.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final activeByte = PhotoraData.lawBytes[_byteIndex];
    final bookmarkedTopics = PhotoraData.lawTopics
        .where((topic) => widget.bookmarks.contains(topic.id))
        .toList();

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

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
        children: [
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
                      'Photora',
                      style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    Text(
                      widget.session == null
                          ? 'India Photography Law Guide'
                          : 'Hi, ${widget.session!.firstName} • ${widget.session!.isGuest ? 'Guest' : widget.session!.photographerType}',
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
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          GradientCard(
            colors: const [
              PhotoraColors.royalIndigo,
              Color(0xFF9C27B0),
              PhotoraColors.saffron,
            ],
            padding: const EdgeInsets.all(22),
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
                const SizedBox(height: 14),
                const Text(
                  'Shoot boldly.\nStay legally aware\nacross India.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    height: 1.18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Quick public photography rules, ASI permits, DGCA drone zones, privacy ethics, and calm de-escalation scripts — all offline.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.9),
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      onPressed: () => widget.onNavigate(2),
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: PhotoraColors.royalIndigo,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      icon: const Icon(Icons.fact_check_rounded, size: 18),
                      label: const Text('Can I Shoot Here?', style: TextStyle(fontWeight: FontWeight.w800)),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => widget.onNavigate(1),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(color: Colors.white.withValues(alpha: 0.7)),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
                      icon: const Icon(Icons.menu_book_rounded, size: 18),
                      label: const Text('Explore Laws', style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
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
          const SizedBox(height: 20),
          Card(
            child: InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: _nextByte,
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: PhotoraColors.peacockTeal.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'LAW BYTE • ${activeByte.tag}',
                            style: const TextStyle(
                              color: PhotoraColors.peacockTeal,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const Spacer(),
                        const Icon(Icons.refresh_rounded, size: 18, color: PhotoraColors.peacockTeal),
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
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Explore Photora',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: _QuickActionCard(
                  title: 'Legal Quiz',
                  subtitle: widget.highScore > 0 ? 'Best: ${widget.highScore}/10' : 'Test 10 questions',
                  icon: Icons.quiz_rounded,
                  colors: const [PhotoraColors.peacockTeal, Color(0xFF0088A9)],
                  onTap: () => widget.onOpenQuizTab(true),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickActionCard(
                  title: 'Myth Busters',
                  subtitle: '${PhotoraData.myths.length} myths decoded',
                  icon: Icons.auto_awesome_rounded,
                  colors: const [PhotoraColors.lotusPink, Color(0xFFFF6B6B)],
                  onTap: () => widget.onOpenQuizTab(false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _QuickActionCard(
                  title: 'Rights Card',
                  subtitle: 'Calm scripts & ID tips',
                  icon: Icons.badge_rounded,
                  colors: const [PhotoraColors.saffron, PhotoraColors.marigold],
                  onTap: () => widget.onNavigate(4),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _QuickActionCard(
                  title: 'Saved Checks',
                  subtitle: '${widget.savedCheckCount} logged checks',
                  icon: Icons.bookmark_added_rounded,
                  colors: const [PhotoraColors.royalIndigo, Color(0xFF7B5CFF)],
                  onTap: () => widget.onNavigate(4),
                ),
              ),
            ],
          ),
          if (bookmarkedTopics.isNotEmpty) ...[
            const SizedBox(height: 22),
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

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.colors,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> colors;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GradientCard(
      colors: colors,
      borderRadius: 20,
      padding: const EdgeInsets.all(16),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.22),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.88),
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
