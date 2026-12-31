import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/photora_data.dart';
import '../models/quiz_attempt.dart';
import '../theme/app_theme.dart';
import '../widgets/glass_surface.dart';
import '../widgets/gradient_card.dart';
import '../widgets/legal_or_illegal_game.dart';
import '../widgets/what_would_you_do_game.dart';

enum _PlayMode { quiz, myths, game, wwyd }

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.highScore,
    required this.onNewHighScore,
    required this.showQuizFirst,
    this.onQuizCompleted,
  });

  final int highScore;
  final ValueChanged<int> onNewHighScore;
  final bool showQuizFirst;
  final ValueChanged<QuizAttempt>? onQuizCompleted;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late _PlayMode _mode;
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  int _streak = 0;
  int _bestStreak = 0;
  bool _finished = false;
  final Map<int, int> _selectedAnswers = {};
  final Set<int> _expandedMyths = {};
  final Set<int> _revealedMyths = {};

  @override
  void initState() {
    super.initState();
    _mode = widget.showQuizFirst ? _PlayMode.quiz : _PlayMode.myths;
  }

  @override
  void didUpdateWidget(covariant QuizScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showQuizFirst != oldWidget.showQuizFirst) {
      setState(() => _mode = widget.showQuizFirst ? _PlayMode.quiz : _PlayMode.myths);
    }
  }

  void _selectAnswer(int index) {
    if (_selectedOption != null) return;
    final question = PhotoraData.quizQuestions[_currentIndex];
    setState(() {
      _selectedOption = index;
      _selectedAnswers[_currentIndex] = index;
      if (index == question.correctIndex) {
        _score++;
        _streak++;
        if (_streak > _bestStreak) _bestStreak = _streak;
      } else {
        _streak = 0;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex + 1 < PhotoraData.quizQuestions.length) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      if (_score > widget.highScore) {
        widget.onNewHighScore(_score);
      }
      widget.onQuizCompleted?.call(
        QuizAttempt(
          score: _score,
          total: PhotoraData.quizQuestions.length,
          bestStreak: _bestStreak,
          timestampIso: DateTime.now().toIso8601String(),
        ),
      );
      setState(() => _finished = true);
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _streak = 0;
      _bestStreak = 0;
      _selectedAnswers.clear();
      _finished = false;
    });
  }

  void _shareScore() {
    final total = PhotoraData.quizQuestions.length;
    final percent = (_score / total * 100).round();
    final msg =
        '📸 I scored $_score/$total ($percent%) on the Photora India Photography Law Quiz!\n'
        'Best Streak: $_bestStreak 🔥 | High Score: ${widget.highScore}/$total\n'
        'Test your legal awareness on Photora!';
    Clipboard.setData(ClipboardData(text: msg));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Quiz score copied — ready to share!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 108),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _mode == _PlayMode.quiz
                          ? 'Legal Quiz'
                          : _mode == _PlayMode.myths
                              ? 'Myth Busters'
                              : _mode == _PlayMode.game
                                  ? 'Legal or Illegal?'
                                  : 'What Would You Do?',
                      style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _mode == _PlayMode.quiz
                          ? 'High Score: ${widget.highScore}/${PhotoraData.quizQuestions.length}'
                          : _mode == _PlayMode.myths
                              ? 'Tap any myth to reveal the real legal fact'
                              : _mode == _PlayMode.game
                                  ? 'Rapid-fire Indian photography awareness game'
                                  : 'Pick the smartest legal & ethical response',
                      style: textTheme.bodySmall?.copyWith(color: colorScheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: PhotoraColors.marigold.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.emoji_events_rounded, size: 16, color: PhotoraColors.saffron),
                    const SizedBox(width: 4),
                    Text(
                      '${widget.highScore}',
                      style: const TextStyle(
                        fontWeight: FontWeight.w900,
                        color: PhotoraColors.saffron,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SegmentedButton<_PlayMode>(
            segments: const [
              ButtonSegment<_PlayMode>(
                value: _PlayMode.quiz,
                icon: Icon(Icons.quiz_rounded, size: 16),
                label: Text('Quiz', style: TextStyle(fontSize: 12)),
              ),
              ButtonSegment<_PlayMode>(
                value: _PlayMode.myths,
                icon: Icon(Icons.auto_awesome_rounded, size: 16),
                label: Text('Myths', style: TextStyle(fontSize: 12)),
              ),
              ButtonSegment<_PlayMode>(
                value: _PlayMode.game,
                icon: Icon(Icons.sports_esports_rounded, size: 16),
                label: Text('Game', style: TextStyle(fontSize: 12)),
              ),
              ButtonSegment<_PlayMode>(
                value: _PlayMode.wwyd,
                icon: Icon(Icons.psychology_rounded, size: 16),
                label: Text('WWYD', style: TextStyle(fontSize: 12)),
              ),
            ],
            selected: {_mode},
            onSelectionChanged: (values) => setState(() => _mode = values.first),
          ),
          const SizedBox(height: 20),
          if (_mode == _PlayMode.quiz)
            _finished ? _buildResultCard(textTheme) : _buildQuestionCard(textTheme, colorScheme)
          else if (_mode == _PlayMode.myths)
            ..._buildMythCards(textTheme, colorScheme)
          else if (_mode == _PlayMode.game)
            const LegalOrIllegalGame()
          else
            const WhatWouldYouDoGame(),
        ],
      ),
    );
  }

  Widget _buildQuestionCard(TextTheme textTheme, ColorScheme colorScheme) {
    final total = PhotoraData.quizQuestions.length;
    final q = PhotoraData.quizQuestions[_currentIndex];
    final progress = (_currentIndex + 1) / total;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Question ${_currentIndex + 1} of $total',
              style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const Spacer(),
            if (_streak >= 2) ...[
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                margin: const EdgeInsets.only(right: 8),
                decoration: BoxDecoration(
                  color: PhotoraColors.sunsetOrange.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  '🔥 $_streak streak',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    color: PhotoraColors.sunsetOrange,
                  ),
                ),
              ),
            ],
            Text(
              'Score: $_score',
              style: textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w800,
                color: PhotoraColors.electricPurple,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 8,
            backgroundColor: PhotoraColors.royalIndigo.withValues(alpha: 0.14),
            valueColor: const AlwaysStoppedAnimation<Color>(PhotoraColors.royalIndigo),
          ),
        ),
        const SizedBox(height: 18),
        GradientCard(
          colors: const [PhotoraColors.royalIndigo, Color(0xFF8338EC)],
          child: Text(
            q.question,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.w800,
              height: 1.35,
            ),
          ),
        ),
        const SizedBox(height: 16),
        ...List.generate(q.options.length, (i) {
          final isSelected = _selectedOption == i;
          final isCorrect = i == q.correctIndex;
          Color borderColor = colorScheme.outlineVariant;
          Color bgColor = colorScheme.surface;
          IconData? trailingIcon;
          Color? iconColor;

          if (_selectedOption != null) {
            if (isCorrect) {
              borderColor = PhotoraColors.emeraldSafe;
              bgColor = PhotoraColors.emeraldSafe.withValues(alpha: 0.12);
              trailingIcon = Icons.check_circle_rounded;
              iconColor = PhotoraColors.emeraldSafe;
            } else if (isSelected) {
              borderColor = PhotoraColors.crimsonRestricted;
              bgColor = PhotoraColors.crimsonRestricted.withValues(alpha: 0.12);
              trailingIcon = Icons.cancel_rounded;
              iconColor = PhotoraColors.crimsonRestricted;
            }
          }

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Material(
              color: bgColor,
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => _selectAnswer(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: borderColor, width: isSelected || (_selectedOption != null && isCorrect) ? 1.8 : 1),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 14,
                        backgroundColor: PhotoraColors.royalIndigo.withValues(alpha: 0.12),
                        child: Text(
                          String.fromCharCode(65 + i),
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: PhotoraColors.royalIndigo,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          q.options[i],
                          style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      ),
                      if (trailingIcon != null) Icon(trailingIcon, color: iconColor),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
        if (_selectedOption != null) ...[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: PhotoraColors.peacockTeal.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: PhotoraColors.peacockTeal.withValues(alpha: 0.35)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _selectedOption == q.correctIndex ? 'Spot on!' : 'Good to know:',
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    color: PhotoraColors.peacockTeal,
                  ),
                ),
                const SizedBox(height: 4),
                Text(q.explanation, style: textTheme.bodyMedium?.copyWith(height: 1.4)),
                const SizedBox(height: 6),
                Text(
                  q.citation,
                  style: textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _nextQuestion,
              style: FilledButton.styleFrom(
                backgroundColor: PhotoraColors.royalIndigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: Icon(
                _currentIndex + 1 == total ? Icons.flag_rounded : Icons.arrow_forward_rounded,
              ),
              label: Text(
                _currentIndex + 1 == total ? 'See Final Score' : 'Next Question',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildResultCard(TextTheme textTheme) {
    final total = PhotoraData.quizQuestions.length;
    final wrong = total - _score;
    final percent = (_score / total * 100).round();
    final title = percent >= 80
        ? 'Legal Lens Pro!'
        : percent >= 50
            ? 'Street Smart Shooter!'
            : 'Great Start — Keep Exploring!';
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GradientCard(
          colors: PhotoraColors.heroGradient,
          padding: const EdgeInsets.all(26),
          child: Column(
            children: [
              const Icon(Icons.emoji_events_rounded, color: PhotoraColors.marigold, size: 62),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$_score / $total ($percent%)',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 38,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _ResultChip(label: '$_score Correct', icon: Icons.check_circle_rounded),
                  const SizedBox(width: 8),
                  _ResultChip(label: '$wrong Wrong', icon: Icons.cancel_rounded),
                  const SizedBox(width: 8),
                  _ResultChip(label: '$_bestStreak Streak', icon: Icons.local_fire_department_rounded),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'High Score: ${widget.highScore}/$total',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.92),
                  fontSize: 13.5,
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
                    onPressed: _restartQuiz,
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
                      side: BorderSide(color: Colors.white.withValues(alpha: 0.78)),
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                    ),
                    icon: const Icon(Icons.share_rounded, size: 18),
                    label: const Text('Share Score', style: TextStyle(fontWeight: FontWeight.w700)),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Answer Review ($total Questions)',
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 10),
        ...List.generate(total, (i) {
          final q = PhotoraData.quizQuestions[i];
          final picked = _selectedAnswers[i];
          final isCorrect = picked == q.correctIndex;
          final badgeColor = isCorrect
              ? PhotoraColors.emeraldSafe
              : PhotoraColors.crimsonRestricted;

          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GlassSurface(
              borderRadius: 20,
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
                        size: 18,
                        color: badgeColor,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Q${i + 1} • ${isCorrect ? 'Correct' : 'Incorrect'}',
                        style: textTheme.labelSmall?.copyWith(
                          color: badgeColor,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    q.question,
                    style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Answer: ${q.options[q.correctIndex]}',
                    style: textTheme.bodySmall?.copyWith(
                      color: PhotoraColors.emeraldSafe,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    q.explanation,
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    q.citation,
                    style: textTheme.labelSmall?.copyWith(
                      color: PhotoraColors.electricPurple,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  List<Widget> _buildMythCards(TextTheme textTheme, ColorScheme colorScheme) {
    final total = PhotoraData.myths.length;
    final revealedCount = _revealedMyths.length;
    final allExpanded = _expandedMyths.length == total;

    return [
      GlassSurface(
        borderRadius: 20,
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [PhotoraColors.electricPurple, PhotoraColors.neonPink],
                    ),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$revealedCount / $total DECODED',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.4,
                    ),
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () {
                    setState(() {
                      if (allExpanded) {
                        _expandedMyths.clear();
                      } else {
                        for (int i = 0; i < total; i++) {
                          _expandedMyths.add(i);
                          _revealedMyths.add(i);
                        }
                      }
                    });
                  },
                  icon: Icon(
                    allExpanded ? Icons.unfold_less_rounded : Icons.unfold_more_rounded,
                    size: 18,
                  ),
                  label: Text(
                    allExpanded ? 'Collapse All' : 'Reveal All',
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: total == 0 ? 0 : revealedCount / total,
                minHeight: 7,
                backgroundColor: PhotoraColors.neonPink.withValues(alpha: 0.14),
                valueColor: const AlwaysStoppedAnimation<Color>(PhotoraColors.neonPink),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 14),
      ...List.generate(total, (i) {
        final item = PhotoraData.myths[i];
        final expanded = _expandedMyths.contains(i);
        final revealed = _revealedMyths.contains(i);
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GlassSurface(
            borderRadius: 22,
            padding: const EdgeInsets.all(16),
            onTap: () {
              setState(() {
                if (expanded) {
                  _expandedMyths.remove(i);
                } else {
                  _expandedMyths.add(i);
                  _revealedMyths.add(i);
                }
              });
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: (revealed
                                ? PhotoraColors.emeraldSafe
                                : PhotoraColors.neonPink)
                            .withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (revealed) ...[
                            const Icon(
                              Icons.check_circle_rounded,
                              size: 13,
                              color: PhotoraColors.emeraldSafe,
                            ),
                            const SizedBox(width: 4),
                          ],
                          Text(
                            'MYTH #${i + 1}',
                            style: TextStyle(
                              color: revealed
                                  ? PhotoraColors.emeraldSafe
                                  : PhotoraColors.neonPink,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Text(
                      expanded ? 'Hide fact' : 'Tap for fact',
                      style: textTheme.labelSmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 2),
                    Icon(
                      expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  item.myth,
                  style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                ),
                AnimatedCrossFade(
                  duration: const Duration(milliseconds: 220),
                  crossFadeState: expanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  firstChild: const SizedBox.shrink(),
                  secondChild: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: PhotoraColors.emeraldSafe.withValues(alpha: 0.11),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: PhotoraColors.emeraldSafe.withValues(alpha: 0.28),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.verified_rounded,
                                  size: 15, color: PhotoraColors.emeraldSafe),
                              SizedBox(width: 6),
                              Text(
                                'FACT',
                                style: TextStyle(
                                  color: PhotoraColors.emeraldSafe,
                                  fontSize: 11,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(item.fact,
                              style: textTheme.bodyMedium?.copyWith(height: 1.45)),
                          const SizedBox(height: 6),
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
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    ];
  }
}

class _ResultChip extends StatelessWidget {
  const _ResultChip({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: Colors.white),
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
