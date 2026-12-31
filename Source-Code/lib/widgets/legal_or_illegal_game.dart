import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'glass_surface.dart';
import 'gradient_card.dart';

class _GameScenario {
  const _GameScenario({
    required this.tag,
    required this.title,
    required this.isLegal,
    required this.verdictLabel,
    required this.explanation,
    required this.citation,
    required this.icon,
  });

  final String tag;
  final String title;
  final bool isLegal;
  final String verdictLabel;
  final String explanation;
  final String citation;
  final IconData icon;
}

class LegalOrIllegalGame extends StatefulWidget {
  const LegalOrIllegalGame({super.key});

  @override
  State<LegalOrIllegalGame> createState() => _LegalOrIllegalGameState();
}

class _LegalOrIllegalGameState extends State<LegalOrIllegalGame> {
  static const List<_GameScenario> _scenarios = [
    _GameScenario(
      tag: 'STREET',
      title: 'Taking a wide sunset photo at Marine Drive with pedestrians walking by.',
      isLegal: true,
      verdictLabel: 'LEGAL (Generally Allowed)',
      explanation: 'Public roads, beaches, and promenades are open for handheld creative photography under Article 19(1)(a).',
      citation: 'Constitution of India — Art. 19(1)(a)',
      icon: Icons.wb_twilight_rounded,
    ),
    _GameScenario(
      tag: 'AIRPORT',
      title: 'Recording CISF frisking lanes and X-ray baggage monitors at an airport.',
      isLegal: false,
      verdictLabel: 'ILLEGAL / STRICTLY RESTRICTED',
      explanation: 'BCAS and CISF rules prohibit filming security checkpoints, X-ray monitors, immigration, and customs zones.',
      citation: 'BCAS / CISF Aviation Security Rules',
      icon: Icons.local_airport_rounded,
    ),
    _GameScenario(
      tag: 'ARCHITECTURE',
      title: 'Photographing India Gate or a permanent public statue for your portfolio.',
      isLegal: true,
      verdictLabel: 'LEGAL (Freedom of Panorama)',
      explanation: 'India’s Copyright Act allows photographing permanent public sculptures and architecture in public spaces.',
      citation: 'Copyright Act, 1957 — Sec. 52(1)(t) & (u)',
      icon: Icons.account_balance_rounded,
    ),
    _GameScenario(
      tag: 'PRIVACY',
      title: 'Zooming into a neighbour’s open bedroom window from across the street.',
      isLegal: false,
      verdictLabel: 'ILLEGAL (Privacy Violation)',
      explanation: 'Capturing people inside private homes or private moments without consent violates Article 21 privacy and voyeurism laws.',
      citation: 'IT Act Sec. 66E & BNS Sec. 77',
      icon: Icons.no_photography_rounded,
    ),
    _GameScenario(
      tag: 'ELECTION',
      title: 'Snapping a quick photo of the EVM screen inside a voting booth.',
      isLegal: false,
      verdictLabel: 'ILLEGAL (Secret Ballot)',
      explanation: 'Polling booths strictly forbid photography to preserve secret ballots. Take your inked-finger selfie outside instead!',
      citation: 'Election Commission Secrecy Norms',
      icon: Icons.how_to_vote_rounded,
    ),
    _GameScenario(
      tag: 'HERITAGE',
      title: 'Taking handheld, non-flash photos outside the Taj Mahal during visiting hours.',
      isLegal: true,
      verdictLabel: 'LEGAL (Handheld Personal)',
      explanation: 'Most ASI monuments permit handheld personal non-flash photos. Tripods, drones, and commercial rigs need written permits.',
      citation: 'AMASR Rules, 1959',
      icon: Icons.photo_camera_rounded,
    ),
    _GameScenario(
      tag: 'DEFENCE',
      title: 'Using a telephoto lens to click a military base gate marked "Prohibited Area".',
      isLegal: false,
      verdictLabel: 'ILLEGAL (National Security)',
      explanation: 'Photographing prohibited defence, border, or strategic sites can lead to serious prosecution under the Official Secrets Act.',
      citation: 'Official Secrets Act, 1923 — Sec. 3',
      icon: Icons.shield_rounded,
    ),
    _GameScenario(
      tag: 'DRONES',
      title: 'Flying a registered drone below 400 ft in a verified Green Zone with line of sight.',
      isLegal: true,
      verdictLabel: 'LEGAL (With Zone Check)',
      explanation: 'DGCA Drone Rules 2021 permit registered flights in Green Zones up to 400 ft AGL while respecting privacy and crowds.',
      citation: 'DGCA Drone Rules, 2021',
      icon: Icons.flight_rounded,
    ),
    _GameScenario(
      tag: 'HOSPITAL',
      title: 'Filming patients inside a hospital ICU ward without permission for a reel.',
      isLegal: false,
      verdictLabel: 'ILLEGAL / RESTRICTED',
      explanation: 'Hospitals protect patient dignity and confidentiality under Article 21. Written PRO and patient consent are required.',
      citation: 'Art. 21 — Patient Privacy Norms',
      icon: Icons.local_hospital_rounded,
    ),
    _GameScenario(
      tag: 'STREET PORTRAIT',
      title: 'Taking a close-up portrait of a flower vendor after asking and getting a smile & yes.',
      isLegal: true,
      verdictLabel: 'LEGAL (With Consent)',
      explanation: 'Asking permission first respects privacy and builds warm community trust. For paid ads, use a signed model release.',
      citation: 'Art. 19(1)(a) & Art. 21 Ethics',
      icon: Icons.handshake_rounded,
    ),
    _GameScenario(
      tag: 'METRO',
      title: 'Filming a dance reel inside a city Metro coach where "No Photography" is posted.',
      isLegal: false,
      verdictLabel: 'ILLEGAL / PROHIBITED',
      explanation: 'Most Indian Metro networks prohibit filming on platforms and inside trains for safety unless formally authorized.',
      citation: 'Metro Rail Security Guidelines',
      icon: Icons.subway_rounded,
    ),
    _GameScenario(
      tag: 'PUBLIC FESTIVAL',
      title: 'Capturing colourful Diwali lamps and rangoli along an open public bazaar.',
      isLegal: true,
      verdictLabel: 'LEGAL (Public Culture)',
      explanation: 'Open public festivals and street life are classic expressions of culture and photography — just keep footpaths clear.',
      citation: 'Art. 19(1)(a), Constitution of India',
      icon: Icons.celebration_rounded,
    ),
  ];

  int _index = 0;
  int _score = 0;
  int _streak = 0;
  int _bestStreak = 0;
  bool? _pickedLegal;
  bool _finished = false;

  void _pick(bool pickedLegal) {
    if (_pickedLegal != null) return;
    final scenario = _scenarios[_index];
    final correct = pickedLegal == scenario.isLegal;
    setState(() {
      _pickedLegal = pickedLegal;
      if (correct) {
        _score++;
        _streak++;
        if (_streak > _bestStreak) _bestStreak = _streak;
      } else {
        _streak = 0;
      }
    });
  }

  void _next() {
    if (_index + 1 < _scenarios.length) {
      setState(() {
        _index++;
        _pickedLegal = null;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _score = 0;
      _streak = 0;
      _bestStreak = 0;
      _pickedLegal = null;
      _finished = false;
    });
  }

  void _shareResult() {
    final total = _scenarios.length;
    final pct = (_score / total * 100).round();
    final msg =
        '🎮 I scored $_score/$total ($pct%) in Photora’s "Legal or Illegal?" Photography Game!\n'
        'Best Streak: $_bestStreak 🔥\n'
        'Learn Indian public photography laws the fun way with Photora!';
    Clipboard.setData(ClipboardData(text: msg));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Game result copied — ready to share!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final total = _scenarios.length;

    if (_finished) {
      final pct = (_score / total * 100).round();
      final badge = pct >= 85
          ? 'Legal Lens Master!'
          : pct >= 60
              ? 'Smart Street Shooter!'
              : 'Keep Playing & Learning!';

      return GradientCard(
        colors: PhotoraColors.heroGradient,
        padding: const EdgeInsets.all(26),
        child: Column(
          children: [
            const Icon(Icons.sports_esports_rounded, color: PhotoraColors.marigold, size: 62),
            const SizedBox(height: 10),
            Text(
              badge,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 23,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$_score / $total ($pct%)',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 38,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Best Streak: $_bestStreak 🔥',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.92),
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                FilledButton.icon(
                  onPressed: _restart,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: PhotoraColors.electricPurple,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
                  ),
                  icon: const Icon(Icons.replay_rounded),
                  label: const Text('Play Again', style: TextStyle(fontWeight: FontWeight.w800)),
                ),
                OutlinedButton.icon(
                  onPressed: _shareResult,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(color: Colors.white.withValues(alpha: 0.8)),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                  ),
                  icon: const Icon(Icons.share_rounded, size: 18),
                  label: const Text('Share Result', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ],
        ),
      );
    }

    final scenario = _scenarios[_index];
    final answered = _pickedLegal != null;
    final wasCorrect = answered && _pickedLegal == scenario.isLegal;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              'Round ${_index + 1} of $total',
              style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const Spacer(),
            if (_streak >= 2) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: PhotoraColors.sunsetOrange.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '🔥 $_streak',
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w900,
                    color: PhotoraColors.sunsetOrange,
                  ),
                ),
              ),
            ],
            Text(
              'Score: $_score',
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w900,
                color: PhotoraColors.electricPurple,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: (_index + 1) / total,
            minHeight: 8,
            backgroundColor: PhotoraColors.neonPink.withValues(alpha: 0.16),
            valueColor: const AlwaysStoppedAnimation<Color>(PhotoraColors.neonPink),
          ),
        ),
        const SizedBox(height: 16),
        GradientCard(
          colors: const [
            PhotoraColors.electricPurple,
            PhotoraColors.oceanBlue,
          ],
          padding: const EdgeInsets.all(22),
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
                    child: Text(
                      'LEGAL OR ILLEGAL? • ${scenario.tag}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Icon(scenario.icon, color: Colors.white, size: 28),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                scenario.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  height: 1.35,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: answered ? null : () => _pick(true),
                style: FilledButton.styleFrom(
                  backgroundColor: PhotoraColors.emeraldSafe,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: answered && scenario.isLegal
                      ? PhotoraColors.emeraldSafe
                      : PhotoraColors.emeraldSafe.withValues(alpha: 0.35),
                  disabledForegroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                ),
                icon: const Icon(Icons.check_circle_rounded),
                label: const Text('LEGAL', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: answered ? null : () => _pick(false),
                style: FilledButton.styleFrom(
                  backgroundColor: PhotoraColors.crimsonRestricted,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: answered && !scenario.isLegal
                      ? PhotoraColors.crimsonRestricted
                      : PhotoraColors.crimsonRestricted.withValues(alpha: 0.35),
                  disabledForegroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                ),
                icon: const Icon(Icons.block_rounded),
                label: const Text('ILLEGAL', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w900)),
              ),
            ),
          ],
        ),
        if (answered) ...[
          const SizedBox(height: 16),
          GlassSurface(
            borderRadius: 20,
            padding: const EdgeInsets.all(16),
            borderColor: (wasCorrect ? PhotoraColors.emeraldSafe : PhotoraColors.crimsonRestricted)
                .withValues(alpha: 0.55),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      wasCorrect ? Icons.celebration_rounded : Icons.warning_amber_rounded,
                      color: wasCorrect ? PhotoraColors.emeraldSafe : PhotoraColors.crimsonRestricted,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        wasCorrect ? 'Spot On! ${scenario.verdictLabel}' : 'Watch Out! ${scenario.verdictLabel}',
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w900,
                          color: wasCorrect ? PhotoraColors.emeraldSafe : PhotoraColors.crimsonRestricted,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  scenario.explanation,
                  style: textTheme.bodyMedium?.copyWith(height: 1.42),
                ),
                const SizedBox(height: 6),
                Text(
                  scenario.citation,
                  style: textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: _next,
            style: FilledButton.styleFrom(
              backgroundColor: PhotoraColors.electricPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            icon: Icon(_index + 1 == total ? Icons.flag_rounded : Icons.arrow_forward_rounded),
            label: Text(
              _index + 1 == total ? 'See Game Result' : 'Next Scenario',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ],
    );
  }
}
