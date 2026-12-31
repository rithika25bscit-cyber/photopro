import 'package:material_ui/material_ui.dart';

import '../../models/user_session.dart';
import '../../services/storage_service.dart';
import '../../theme/app_theme.dart';
import 'auth_backdrop.dart';

class GuestLoginScreen extends StatefulWidget {
  const GuestLoginScreen({
    super.key,
    required this.onAuthenticated,
    required this.onGoToLogin,
    required this.onGoToSignup,
  });

  final ValueChanged<UserSession> onAuthenticated;
  final VoidCallback onGoToLogin;
  final VoidCallback onGoToSignup;

  @override
  State<GuestLoginScreen> createState() => _GuestLoginScreenState();
}

class _GuestLoginScreenState extends State<GuestLoginScreen> {
  static const List<String> _purposes = [
    'Exploring',
    'Street Walk',
    'College Project',
    'Travel Trip',
  ];

  final _nicknameController = TextEditingController();
  String _selectedPurpose = _purposes.first;

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  Future<void> _enterAsGuest() async {
    final nickname = _nicknameController.text.trim();
    final session = UserSession(
      displayName: nickname.isEmpty ? 'Guest Explorer' : nickname,
      email: '',
      isGuest: true,
      photographerType: _selectedPurpose,
    );
    await StorageService.instance.saveSession(session);
    if (!mounted) return;
    widget.onAuthenticated(session);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return AuthBackdrop(
      colors: const [
        PhotoraColors.peacockTeal,
        PhotoraColors.royalIndigo,
        PhotoraColors.saffron,
      ],
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton.filledTonal(
                      tooltip: 'Back to login',
                      onPressed: widget.onGoToLogin,
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.2),
                        foregroundColor: Colors.white,
                      ),
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        'NO SIGN-UP NEEDED',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const AuthBrandMark(size: 62),
                const SizedBox(height: 14),
                const Text(
                  'Explore as Guest',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Instant offline access to Indian public photography\nlaw guides, scenario checker, and emergency scripts.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.92),
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 22),
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: colorScheme.surface,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.16),
                        blurRadius: 24,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const _GuestPerkRow(
                        icon: Icons.menu_book_rounded,
                        color: PhotoraColors.royalIndigo,
                        text: 'Read all 12 curated Indian photography law guides',
                      ),
                      const SizedBox(height: 10),
                      const _GuestPerkRow(
                        icon: Icons.fact_check_rounded,
                        color: PhotoraColors.emeraldSafe,
                        text: 'Use the "Can I Shoot Here?" checker anytime',
                      ),
                      const SizedBox(height: 10),
                      const _GuestPerkRow(
                        icon: Icons.quiz_rounded,
                        color: PhotoraColors.saffron,
                        text: 'Take the Legal Quiz & carry the Pocket Rights Card',
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _nicknameController,
                        textCapitalization: TextCapitalization.words,
                        decoration: const InputDecoration(
                          labelText: 'Nickname (optional)',
                          hintText: 'Guest Explorer',
                          prefixIcon: Icon(Icons.face_retouching_natural_rounded),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'What brings you here today?',
                        style: textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 6,
                        children: _purposes.map((purpose) {
                          final selected = _selectedPurpose == purpose;
                          return ChoiceChip(
                            label: Text(purpose),
                            selected: selected,
                            selectedColor: PhotoraColors.peacockTeal,
                            labelStyle: TextStyle(
                              color: selected ? Colors.white : colorScheme.onSurface,
                              fontWeight: FontWeight.w600,
                              fontSize: 12.5,
                            ),
                            onSelected: (_) => setState(() => _selectedPurpose = purpose),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 20),
                      FilledButton.icon(
                        onPressed: _enterAsGuest,
                        style: FilledButton.styleFrom(
                          backgroundColor: PhotoraColors.peacockTeal,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        icon: const Icon(Icons.rocket_launch_rounded),
                        label: const Text(
                          'Enter Photora as Guest',
                          style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  children: [
                    TextButton(
                      onPressed: widget.onGoToSignup,
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.white.withValues(alpha: 0.18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text(
                        'Create Account',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                    TextButton(
                      onPressed: widget.onGoToLogin,
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: Colors.white.withValues(alpha: 0.18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(999),
                        ),
                      ),
                      child: const Text(
                        'Log In',
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GuestPerkRow extends StatelessWidget {
  const _GuestPerkRow({
    required this.icon,
    required this.color,
    required this.text,
  });

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(icon, color: color, size: 19),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }
}
