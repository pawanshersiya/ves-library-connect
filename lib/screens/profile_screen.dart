import 'package:flutter/material.dart';
import 'package:ves_library_connect/screens/webview_screen.dart';
import '../services/auth_service.dart';
import '../theme/app_colors.dart';
import 'login_screen.dart';
import '../widgets/profile_avatar.dart';

// Extra shades used only by this screen.
const Color _cardBorder = Color(0xFFF5DDE0);
const Color _dividerColor = Color(0xFFF6E6E6);
const Color _logoutBorder = Color(0xFFF3D2D6);

// Icon tile tints (background / icon colour pairs).
const Color _roseBg = Color(0xFFFBE0E4);
const Color _roseFg = AppColors.maroon;
const Color _peachBg = Color(0xFFFCE8D8);
const Color _peachFg = Color(0xFFA8501E);
const Color _goldBg = Color(0xFFF8ECC8);
const Color _goldFg = Color(0xFF9A7410);

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  /// Email format is "name.surname.studentid@ves.ac.in".
  /// The student ID is the last dot-separated segment before the "@".
  // String _extractStudentId(String email) {
  //   if (email.isEmpty) return '';
  //   final localPart = email.split('@').first;
  //   final segments = localPart.split('.');
  //   if (segments.isEmpty) return '';
  //   return segments.last.toUpperCase();
  // }

  String _extractStudentId(String email) {
    const noId = 'Not Applicable';
    if (email.isEmpty) return noId;
    final localPart = email.split('@').first;
    final segments = localPart.split('.');
    if (segments.length < 3) return noId;
    final last = segments.last;
    if (!RegExp(r'\d').hasMatch(last)) return noId;
    return last.toUpperCase();
  }

  void _openPage(BuildContext context, String title, String url) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => WebViewScreen(url: url, title: title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = AuthService.instance;
    final user = auth.currentUser;
    final name = user?.displayName ?? 'Guest User';
    final email = user?.email ?? '';
    final studentId = _extractStudentId(email);
    final topInset = MediaQuery.of(context).padding.top;

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.cream, AppColors.cream]
        ),
      ),
      child: Column(
        children: [
          // ---------- Header (fixed) ----------
          Container(
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(
              gradient: AppColors.maroonGradient,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
            ),
            child: Stack(
              children: [
                // Decorative soft circles
                Positioned(
                  right: -34,
                  top: -46,
                  child: Container(
                    width: 140,
                    height: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.gold.withOpacity(0.20),
                    ),
                  ),
                ),
                Positioned(
                  right: 70,
                  bottom: -50,
                  child: Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white.withOpacity(0.07),
                    ),
                  ),
                ),
                Padding(
                  // padding: EdgeInsets.fromLTRB(20,
                  //     topInset + 18, 20, 24),
                  padding: EdgeInsets.fromLTRB(20,
                      MediaQuery.of(context).padding.top + 5,
                      20,
                      24),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Profile',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w600,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Your library account',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.78),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Container(
                      //   width: 52,
                      //   height: 52,
                      //   decoration: BoxDecoration(
                      //     shape: BoxShape.circle,
                      //     color: AppColors.gold,
                      //     border: Border.all(color: Colors.white, width: 2),
                      //     boxShadow: [
                      //       BoxShadow(
                      //         color: Colors.white.withOpacity(0.16),
                      //         spreadRadius: 4,
                      //       ),
                      //     ],
                      //   ),
                      //   alignment: Alignment.center,
                      //   child: Text(
                      //     auth.isSignedIn ? auth.initials : '?',
                      //     style: const TextStyle(
                      //       color: AppColors.maroonDark,
                      //       fontSize: 18,
                      //       fontWeight: FontWeight.w700,
                      //     ),
                      //   ),
                      // ),
                      const ProfileAvatar(size: 52, editable: true),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // ---------- Scrollable content ----------
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 16),
                  sliver: SliverFillRemaining(
                    hasScrollBody: false,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const _SectionLabel('ACCOUNT INFORMATION'),
                        const SizedBox(height: 10),
                        _SectionCard(
                          children: [
                            _InfoRow(
                              icon: Icons.person_outline_rounded,
                              iconBg: _roseBg,
                              iconFg: _roseFg,
                              label: 'Full Name',
                              value: name,
                            ),
                            _InfoRow(
                              icon: Icons.mail_outline_rounded,
                              iconBg: _peachBg,
                              iconFg: _peachFg,
                              label: 'Email',
                              value: email,
                              valueSize: 13.5,
                            ),
                            _InfoRow(
                              icon: Icons.badge_outlined,
                              iconBg: _goldBg,
                              iconFg: _goldFg,
                              label: 'Student ID',
                              value: studentId,
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        const _SectionLabel('LIBRARY'),
                        const SizedBox(height: 10),
                        _SectionCard(
                          children: [
                            _ActionRow(
                              icon: Icons.info_outline_rounded,
                              iconBg: _roseBg,
                              iconFg: _roseFg,
                              title: 'About Us',
                              subtitle:
                              'Learn more about VES Library Connect and the library.',
                              onTap: () => _openPage(
                                context,
                                'About Us',
                                'https://vesasc-library.great-site.net/?page_id=117',
                              ),
                            ),
                            _ActionRow(
                              icon: Icons.description_outlined,
                              iconBg: _peachBg,
                              iconFg: _peachFg,
                              title: 'Rules & Regulations',
                              subtitle:
                              'View the library rules and regulations.',
                              onTap: () => _openPage(
                                context,
                                'Rules & Regulations',
                                'https://vesasc-library.great-site.net/?page_id=1987',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        const Spacer(),
                        Container(
                          decoration: BoxDecoration(
                            color: AppColors.cardWhite,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: _logoutBorder),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.maroon.withOpacity(0.06),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Material(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                            clipBehavior: Clip.antiAlias,
                            child: InkWell(
                              onTap: () async {
                                await auth.signOut();
                                if (context.mounted) {
                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                      builder: (_) => const LoginScreen(),
                                    ),
                                        (route) => false,
                                  );
                                }
                              },
                              child: const SizedBox(
                                height: 50,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.logout_rounded,
                                        color: AppColors.maroon, size: 18),
                                    SizedBox(width: 8),
                                    Text(
                                      'Log Out',
                                      style: TextStyle(
                                        color: AppColors.maroon,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Section title with a small gold accent bar.
class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4,
          height: 14,
          decoration: BoxDecoration(
            color: AppColors.gold,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary,
            letterSpacing: 0.6,
          ),
        ),
      ],
    );
  }
}

/// White rounded card with a pink border and soft shadow; children are
/// separated by thin dividers.
class _SectionCard extends StatelessWidget {
  final List<Widget> children;
  const _SectionCard({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _cardBorder),
        boxShadow: [
          BoxShadow(
            color: AppColors.maroon.withOpacity(0.07),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(19),
        child: Material(
          color: Colors.transparent,
          child: Column(
            children: [
              for (int i = 0; i < children.length; i++) ...[
                children[i],
                if (i != children.length - 1)
                  const Divider(
                    height: 1,
                    thickness: 1,
                    indent: 18,
                    endIndent: 18,
                    color: _dividerColor,
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Squarish rounded icon tile with a tinted background.
class _IconTile extends StatelessWidget {
  final IconData icon;
  final Color bg;
  final Color fg;
  const _IconTile({required this.icon, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(13),
      ),
      alignment: Alignment.center,
      child: Icon(icon, color: fg, size: 21),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconFg;
  final String label;
  final String value;
  final double valueSize;

  const _InfoRow({
    required this.icon,
    required this.iconBg,
    required this.iconFg,
    required this.label,
    required this.value,
    this.valueSize = 15,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 72),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        child: Row(
          children: [
            _IconTile(icon: icon, bg: iconBg, fg: iconFg),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: AppColors.textMuted,
                    ),
                  ),
                  Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: valueSize,
                      fontWeight: FontWeight.w600,
                      color: AppColors.maroon,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionRow extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconFg;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionRow({
    required this.icon,
    required this.iconBg,
    required this.iconFg,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 72),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          child: Row(
            children: [
              _IconTile(icon: icon, bg: iconBg, fg: iconFg),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: AppColors.maroon,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Container(
                width: 28,
                height: 28,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.pinkTint,
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.chevron_right_rounded,
                    color: AppColors.maroon, size: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}