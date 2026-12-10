import 'dart:io' show Platform;
import 'package:android_intent_plus/android_intent.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_colors.dart';
import 'webview_screen.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  /// Opens Gmail's compose screen directly via an explicit Android intent
  /// targeting the Gmail app's package — this avoids the ambiguity of a
  /// plain URL/mailto link, which some devices route into Chrome instead
  /// of handing off to the Gmail app.
  Future<void> _openGmailCompose(String toEmail) async {
    if (Platform.isAndroid) {
      try {
        // ACTION_SENDTO + a mailto: URI is specifically "compose an email
        // to this address" — Gmail's actual mail composer registers for
        // this, but its bundled Chat feature (which registers broadly for
        // ACTION_SEND) generally does not, so this avoids the Gmail/Chat
        // chooser we hit with ACTION_SEND. The address in the mailto: URI
        // is also what populates the To field directly.
        final intent = AndroidIntent(
          action: 'android.intent.action.SENDTO',
          data: 'mailto:$toEmail',
          package: 'com.google.android.gm',
        );
        await intent.launch();
        return;
      } catch (_) {
        // Gmail isn't installed, or the intent failed — fall through to
        // the generic mailto: launch below.
      }
    }
    await _launch('mailto:$toEmail');
  }

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      // Same page background as the Profile screen.
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.cream, AppColors.cream]
        ),
      ),
      child: Column(
        children: [
          // Header stays fixed at the top — not part of the scroll view.
          Container(
            width: double.infinity,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(
              gradient: AppColors.maroonGradient,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
            ),
            child: Stack(
              children: [
                // Decorative soft circles (same as Profile header).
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
                  padding: EdgeInsets.fromLTRB(
                    20,
                    MediaQuery.of(context).padding.top + 5,
                    20,
                    24,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Get in Touch',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Reach out to the library team anytime',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // IntrinsicHeight measures the tallest child first, then
                      // gives both cards that same height — fixes the
                      // mismatched WORKING HOURS / LOCATION card heights.
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: _InfoCard(
                                icon: Icons.access_time_rounded,
                                label: 'WORKING HOURS',
                                value:
                                'Mon–Fri: 7.30 AM–5.45 PM\nSaturday: 9 AM–5 PM',
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _InfoCard(
                                icon: Icons.location_on_outlined,
                                label: 'LOCATION',
                                value:
                                'LRC Building, 4th Floor\nVESASC Campus, Chembur\nMumbai – 400 074',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: _InfoCard(
                                icon: Icons.call_outlined,
                                label: 'PHONE',
                                value: '+91 22 2522 7470',
                                onTap: () => _launch('tel:+912225227470'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _InfoCard(
                                icon: Icons.mail_outline_rounded,
                                label: 'EMAIL',
                                value: 'library.asc@ves.ac.in',
                                onTap: () =>
                                    _openGmailCompose('library.asc@ves.ac.in'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      // VES ASC Library card — replaces the old "Open LRC
                      // Feedback Form" button. Links out to the official
                      // VESASC website.
                      _VesAscLibraryCard(
                        onVisitWebsite: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const WebViewScreen(
                                url: 'https://vesasc-library.great-site.net/?i=1',
                                title: 'VES ASC Library',
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 28),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _SocialIcon(
                            icon: Icons.smart_display_outlined,
                            label: 'YouTube',
                            onTap: () => _launch(
                              // TODO: replace with the real VES ASC Library
                              // YouTube channel URL — a verified official
                              // channel link could not be confirmed.
                              'https://www.youtube.com/@vesasclibrary2833',
                            ),
                          ),
                          const SizedBox(width: 28),
                          _SocialIcon(
                            icon: Icons.mail_outline_rounded,
                            label: 'Email',
                            onTap: () =>
                                _openGmailCompose('library.asc@ves.ac.in'),
                          ),
                        ],
                      ),
                    ]),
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

/// VES ASC Library card, replacing the old "Open LRC Feedback Form"
/// button — maroon header strip (icon + title) on top, light pink body
/// (description + "Visit Website" button) below.
class _VesAscLibraryCard extends StatelessWidget {
  final VoidCallback onVisitWebsite;
  const _VesAscLibraryCard({required this.onVisitWebsite});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header strip.
          Container(
            color: AppColors.maroonLight,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.language_rounded,
                    color: AppColors.gold,
                    size: 17,
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  'VES ASC Library',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15.5,
                  ),
                ),
              ],
            ),
          ),
          // Body.
          Container(
            color: AppColors.cardWhite,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Visit the official VES ASC Library website for library '
                      'resources and information.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14),
                Material(
                  color: AppColors.maroonLight,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: onVisitWebsite,
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'Visit Website',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.open_in_new_rounded,
                            color: AppColors.gold,
                            size: 16,
                          ),
                        ],
                      ),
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

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cardWhite,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppColors.pinkTint,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: AppColors.maroon),
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textMuted,
                  letterSpacing: 0.4,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SocialIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _SocialIcon({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Column(
          children: [
            Material(
              color: AppColors.cardWhite,
              shape: const CircleBorder(),
              elevation: 1,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Icon(icon, size: 20, color: AppColors.textPrimary),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}