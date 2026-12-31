import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'glass_surface.dart';
import 'gradient_card.dart';

class _WwydOption {
  const _WwydOption({
    required this.text,
    required this.points,
    required this.ratingLabel,
    required this.feedback,
    required this.color,
  });

  final String text;
  final int points;
  final String ratingLabel;
  final String feedback;
  final Color color;
}

class _WwydScenario {
  const _WwydScenario({
    required this.tag,
    required this.title,
    required this.situation,
    required this.citation,
    required this.icon,
    required this.options,
  });

  final String tag;
  final String title;
  final String situation;
  final String citation;
  final IconData icon;
  final List<_WwydOption> options;
}

class WhatWouldYouDoGame extends StatefulWidget {
  const WhatWouldYouDoGame({super.key});

  @override
  State<WhatWouldYouDoGame> createState() => _WhatWouldYouDoGameState();
}

class _WhatWouldYouDoGameState extends State<WhatWouldYouDoGame> {
  static const List<_WwydScenario> _scenarios = [
    _WwydScenario(
      tag: 'STREET ETHICS',
      title: 'Vendor Asks You to Delete a Shot',
      situation:
          'You just photographed a tea seller on a public road. He notices and politely asks you to delete it.',
      citation: 'Art. 21 — Respect & Privacy Ethics',
      icon: Icons.storefront_rounded,
      options: [
        _WwydOption(
          text: 'Smile, apologise for disturbing him, delete the photo, and move on.',
          points: 10,
          ratingLabel: 'Best Choice (+10)',
          feedback: 'Respect builds trust. Even on public roads, kindness solves everything faster than debate.',
          color: PhotoraColors.emeraldSafe,
        ),
        _WwydOption(
          text: 'Keep the photo silently and walk away quickly.',
          points: 0,
          ratingLabel: 'Not Recommended (0)',
          feedback: 'Ignoring a polite request can escalate tension and hurts community goodwill toward photographers.',
          color: PhotoraColors.crimsonRestricted,
        ),
        _WwydOption(
          text: 'Show him the photo and try to convince him it looks cool.',
          points: 4,
          ratingLabel: 'Risky (+4)',
          feedback: 'Showing the shot can help sometimes, but only if he is genuinely comfortable. Never pressure someone.',
          color: PhotoraColors.amberCaution,
        ),
      ],
    ),
    _WwydScenario(
      tag: 'PRIVATE PROPERTY',
      title: 'Stopped Inside a Shopping Mall',
      situation:
          'You are shooting a vlog inside a mall atrium when a security guard asks you to put your camera away.',
      citation: 'Private Property & Premises Policy',
      icon: Icons.shopping_bag_rounded,
      options: [
        _WwydOption(
          text: 'Argue that it is a public place under Article 19(1)(a).',
          points: 0,
          ratingLabel: 'Wrong Move (0)',
          feedback: 'Malls are privately owned spaces open by invitation. Owners can legally set camera policies.',
          color: PhotoraColors.crimsonRestricted,
        ),
        _WwydOption(
          text: 'Pack your camera away politely and ask management about permission.',
          points: 10,
          ratingLabel: 'Best Choice (+10)',
          feedback: 'Perfect response! Cooperating calmly avoids conflict and often helps you get formal approval.',
          color: PhotoraColors.emeraldSafe,
        ),
        _WwydOption(
          text: 'Switch to filming secretly on your phone.',
          points: 0,
          ratingLabel: 'Not Recommended (0)',
          feedback: 'Hidden recording after being asked to stop breaches property rules and risks being escorted out.',
          color: PhotoraColors.crimsonRestricted,
        ),
      ],
    ),
    _WwydScenario(
      tag: 'AIRPORT SECURITY',
      title: 'Vlog at the Security Check',
      situation:
          'Your travel vlog camera is still rolling as you approach the CISF frisking booth and X-ray lane.',
      citation: 'BCAS / CISF Aviation Security Rules',
      icon: Icons.local_airport_rounded,
      options: [
        _WwydOption(
          text: 'Stop recording immediately and pack the camera until after security.',
          points: 10,
          ratingLabel: 'Best Choice (+10)',
          feedback: 'Smart and compliant! Security checkpoints, X-ray screens, and immigration lanes are strictly restricted.',
          color: PhotoraColors.emeraldSafe,
        ),
        _WwydOption(
          text: 'Keep recording only the floor and your boarding pass QR code.',
          points: 0,
          ratingLabel: 'Unsafe & Restricted (0)',
          feedback: 'Filming in screening lanes is banned, and showing boarding pass QR codes leaks personal booking info.',
          color: PhotoraColors.crimsonRestricted,
        ),
        _WwydOption(
          text: 'Pause filming only if a CISF officer waves at you.',
          points: 4,
          ratingLabel: 'Risky (+4)',
          feedback: 'Waiting to be stopped can cause delays or missed flights. Always stow cameras before entering security.',
          color: PhotoraColors.amberCaution,
        ),
      ],
    ),
    _WwydScenario(
      tag: 'CHILD SAFETY',
      title: 'Kids Playing in a Park',
      situation:
          'You see children laughing on swings and want a sharp close-up portrait for your public Instagram page.',
      citation: 'POCSO Principles & Art. 21',
      icon: Icons.child_care_rounded,
      options: [
        _WwydOption(
          text: 'Take the photo first and ask no one since it is a public park.',
          points: 0,
          ratingLabel: 'Not Recommended (0)',
          feedback: 'Never photograph identifiable minors without guardian permission, even in open parks.',
          color: PhotoraColors.crimsonRestricted,
        ),
        _WwydOption(
          text: 'Speak to a parent or guardian first — or skip the close-up.',
          points: 10,
          ratingLabel: 'Best Choice (+10)',
          feedback: 'Always prioritize child safety and dignity. Ask guardians first, and avoid posting school names or locations.',
          color: PhotoraColors.emeraldSafe,
        ),
        _WwydOption(
          text: 'Post it publicly while adding a cute caption without location tags.',
          points: 4,
          ratingLabel: 'Incomplete (+4)',
          feedback: 'Hiding location tags is good, but guardian consent before photographing identifiable children is essential.',
          color: PhotoraColors.amberCaution,
        ),
      ],
    ),
    _WwydScenario(
      tag: 'DRONE RULES',
      title: 'Friend Wants to Fly Near a Fort',
      situation:
          'Your friend pulls out a drone at a crowded tourist fort without checking airspace zones.',
      citation: 'DGCA Drone Rules, 2021 (Digital Sky)',
      icon: Icons.flight_rounded,
      options: [
        _WwydOption(
          text: 'Suggest checking Digital Sky & ASI rules first before lifting off.',
          points: 10,
          ratingLabel: 'Best Choice (+10)',
          feedback: 'Checking Green/Yellow/Red zones and monument restrictions keeps everyone safe and legally compliant.',
          color: PhotoraColors.emeraldSafe,
        ),
        _WwydOption(
          text: 'Say it is okay as long as the flight stays under 2 minutes.',
          points: 0,
          ratingLabel: 'Illegal Risk (0)',
          feedback: 'Short flights still break drone zone laws and can endanger crowds or heritage structures.',
          color: PhotoraColors.crimsonRestricted,
        ),
        _WwydOption(
          text: 'Fly quietly from the parking lot instead.',
          points: 4,
          ratingLabel: 'Risky (+4)',
          feedback: 'Launching from nearby still enters the same restricted airspace if it is a Yellow/Red zone.',
          color: PhotoraColors.amberCaution,
        ),
      ],
    ),
    _WwydScenario(
      tag: 'EMERGENCY',
      title: 'Road Accident Scene',
      situation:
          'You pass a fresh road accident where people are injured and waiting for an ambulance.',
      citation: 'Art. 21 Dignity & Emergency Ethics',
      icon: Icons.emergency_rounded,
      options: [
        _WwydOption(
          text: 'Zoom in and livestream for social media views.',
          points: 0,
          ratingLabel: 'Wrong & Harmful (0)',
          feedback: 'Filming vulnerable victims harms their dignity and can block rescue efforts.',
          color: PhotoraColors.crimsonRestricted,
        ),
        _WwydOption(
          text: 'Keep the camera away, call 112/108, and help clear space safely.',
          points: 10,
          ratingLabel: 'Best Choice (+10)',
          feedback: 'Human life and dignity always come before getting a shot. Great citizenship!',
          color: PhotoraColors.emeraldSafe,
        ),
        _WwydOption(
          text: 'Stand close recording quietly just in case news asks.',
          points: 4,
          ratingLabel: 'Be Careful (+4)',
          feedback: 'Avoid crowding emergency scenes or recording identifiable injured people.',
          color: PhotoraColors.amberCaution,
        ),
      ],
    ),
    _WwydScenario(
      tag: 'COMMERCIAL',
      title: 'Brand Wants Your Candid Photo',
      situation:
          'A coffee brand loves a candid close-up of a smiling commuter you took on a street and wants to put it on a billboard.',
      citation: 'Commercial Law & Model Releases',
      icon: Icons.campaign_rounded,
      options: [
        _WwydOption(
          text: 'Sell it right away because it was shot on a public road.',
          points: 0,
          ratingLabel: 'Legal Risk (0)',
          feedback: 'Using an identifiable face in paid ads without consent can trigger privacy and publicity-rights disputes.',
          color: PhotoraColors.crimsonRestricted,
        ),
        _WwydOption(
          text: 'Explain that a signed model release is needed from the person first.',
          points: 10,
          ratingLabel: 'Best Choice (+10)',
          feedback: 'Professional and smart! Written releases protect both the subject and your commercial license.',
          color: PhotoraColors.emeraldSafe,
        ),
        _WwydOption(
          text: 'Crop the face slightly and hope nobody recognizes them.',
          points: 4,
          ratingLabel: 'Risky (+4)',
          feedback: 'If the person is still recognizable, consent issues remain. Always get a proper release.',
          color: PhotoraColors.amberCaution,
        ),
      ],
    ),
    _WwydScenario(
      tag: 'POLICE & SAFETY',
      title: 'Officer Asks You to Step Back',
      situation:
          'During a busy festival rally, a police officer asks you to step back behind a safety barricade.',
      citation: 'Public Order & Safety Directions',
      icon: Icons.local_police_rounded,
      options: [
        _WwydOption(
          text: 'Step back calmly, thank the officer, and keep shooting from the safe zone.',
          points: 10,
          ratingLabel: 'Best Choice (+10)',
          feedback: 'Cooperating with safety cordons keeps everyone safe and lets you keep documenting smoothly.',
          color: PhotoraColors.emeraldSafe,
        ),
        _WwydOption(
          text: 'Push past the barricade to get a closer angle.',
          points: 0,
          ratingLabel: 'Unsafe & Wrong (0)',
          feedback: 'Obstructing police work or crossing barricades can result in removal or legal action.',
          color: PhotoraColors.crimsonRestricted,
        ),
        _WwydOption(
          text: 'Debate loudly before stepping back.',
          points: 4,
          ratingLabel: 'Escalates Risk (+4)',
          feedback: 'A calm tone works far better than heated debate in crowded public events.',
          color: PhotoraColors.amberCaution,
        ),
      ],
    ),
  ];

  int _index = 0;
  int _points = 0;
  int? _pickedIndex;
  bool _finished = false;

  void _choose(int idx) {
    if (_pickedIndex != null) return;
    final option = _scenarios[_index].options[idx];
    setState(() {
      _pickedIndex = idx;
      _points += option.points;
    });
  }

  void _next() {
    if (_index + 1 < _scenarios.length) {
      setState(() {
        _index++;
        _pickedIndex = null;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _points = 0;
      _pickedIndex = null;
      _finished = false;
    });
  }

  void _shareScore() {
    final maxPts = _scenarios.length * 10;
    final msg =
        '🧠 I scored $_points/$maxPts in Photora’s "What Would You Do?" Indian Photography Law Game!\n'
        'Learn smart, ethical & legal decisions on Photora!';
    Clipboard.setData(ClipboardData(text: msg));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Scenario score copied — ready to share!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;
    final total = _scenarios.length;
    final maxPoints = total * 10;

    if (_finished) {
      final pct = (_points / maxPoints * 100).round();
      final rank = pct >= 85
          ? 'Responsible Pro!'
          : pct >= 60
              ? 'Aware Explorer!'
              : 'Keep Practicing!';

      return GradientCard(
        colors: const [
          PhotoraColors.sunsetOrange,
          PhotoraColors.neonPink,
          PhotoraColors.electricPurple,
        ],
        padding: const EdgeInsets.all(26),
        child: Column(
          children: [
            const Icon(Icons.psychology_rounded, color: PhotoraColors.marigold, size: 62),
            const SizedBox(height: 10),
            Text(
              rank,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 23,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '$_points / $maxPoints pts',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 36,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Decision Score: $pct%',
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
                  onPressed: _shareScore,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: BorderSide(color: Colors.white.withValues(alpha: 0.8)),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                  ),
                  icon: const Icon(Icons.share_rounded, size: 18),
                  label: const Text('Share Score', style: TextStyle(fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ],
        ),
      );
    }

    final scenario = _scenarios[_index];
    final answered = _pickedIndex != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              'Scenario ${_index + 1} of $total',
              style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const Spacer(),
            Text(
              'Points: $_points',
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w900,
                color: PhotoraColors.sunsetOrange,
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
            backgroundColor: PhotoraColors.sunsetOrange.withValues(alpha: 0.16),
            valueColor: const AlwaysStoppedAnimation<Color>(PhotoraColors.sunsetOrange),
          ),
        ),
        const SizedBox(height: 16),
        GradientCard(
          colors: const [
            PhotoraColors.sunsetOrange,
            PhotoraColors.neonPink,
          ],
          padding: const EdgeInsets.all(20),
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
                      'WWYD • ${scenario.tag}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Icon(scenario.icon, color: Colors.white, size: 26),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                scenario.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 19,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                scenario.situation,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.94),
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...List.generate(scenario.options.length, (i) {
          final option = scenario.options[i];
          final isPicked = _pickedIndex == i;
          final showState = answered && (isPicked || option.points == 10);
          final borderColor = showState
              ? option.color
              : colorScheme.outlineVariant.withValues(alpha: 0.6);

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassSurface(
              borderRadius: 18,
              padding: const EdgeInsets.all(14),
              borderColor: borderColor,
              onTap: answered ? null : () => _choose(i),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 13,
                        backgroundColor: (showState ? option.color : PhotoraColors.electricPurple)
                            .withValues(alpha: 0.14),
                        child: Text(
                          String.fromCharCode(65 + i),
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w900,
                            color: showState ? option.color : PhotoraColors.electricPurple,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          option.text,
                          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                  if (showState) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: option.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            option.ratingLabel,
                            style: textTheme.labelSmall?.copyWith(
                              color: option.color,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            option.feedback,
                            style: textTheme.bodySmall?.copyWith(height: 1.38),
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
        if (answered) ...[
          const SizedBox(height: 4),
          Text(
            'Ref: ${scenario.citation}',
            textAlign: TextAlign.center,
            style: textTheme.labelSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _next,
            style: FilledButton.styleFrom(
              backgroundColor: PhotoraColors.electricPurple,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            icon: Icon(_index + 1 == total ? Icons.flag_rounded : Icons.arrow_forward_rounded),
            label: Text(
              _index + 1 == total ? 'See Final Score' : 'Next Scenario',
              style: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ],
    );
  }
}
