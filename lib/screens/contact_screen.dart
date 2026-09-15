// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../theme/app_colors.dart';
//
// class ContactScreen extends StatelessWidget {
//   const ContactScreen({super.key});
//
//   Future<void> _launch(String url) async {
//     final uri = Uri.parse(url);
//     if (await canLaunchUrl(uri)) {
//       await launchUrl(uri, mode: LaunchMode.externalApplication);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       bottom: false,
//       child: CustomScrollView(
//         slivers: [
//           SliverToBoxAdapter(
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
//               decoration: const BoxDecoration(gradient: AppColors.maroonGradient),
//               child: const Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     'Get in Touch',
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 24,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                   SizedBox(height: 6),
//                   Text(
//                     'Reach out to the library team anytime',
//                     style: TextStyle(color: Colors.white70, fontSize: 13),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SliverPadding(
//             padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
//             sliver: SliverList(
//               delegate: SliverChildListDelegate([
//                 Row(
//                   children: [
//                     Expanded(
//                       child: _InfoCard(
//                         icon: Icons.access_time_rounded,
//                         label: 'WORKING HOURS',
//                         value: 'Mon–Fri: 8 AM–8 PM\nSaturday: 9 AM–5 PM',
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: _InfoCard(
//                         icon: Icons.location_on_outlined,
//                         label: 'LOCATION',
//                         value:
//                             'LRC Building, VES Campus\nChembur, Mumbai – 400 074',
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 12),
//                 Row(
//                   children: [
//                     Expanded(
//                       child: _InfoCard(
//                         icon: Icons.call_outlined,
//                         label: 'PHONE',
//                         value: '+91 22 2522 0968',
//                         onTap: () => _launch('tel:+912225220968'),
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: _InfoCard(
//                         icon: Icons.mail_outline_rounded,
//                         label: 'EMAIL',
//                         value: 'library@ves.ac.in',
//                         onTap: () => _launch('mailto:library@ves.ac.in'),
//                       ),
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 18),
//                 Material(
//                   color: AppColors.pinkTint,
//                   borderRadius: BorderRadius.circular(14),
//                   child: InkWell(
//                     borderRadius: BorderRadius.circular(14),
//                     onTap: () => _launch('https://forms.gle/'),
//                     child: const Padding(
//                       padding: EdgeInsets.symmetric(vertical: 16),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Icon(Icons.open_in_new_rounded,
//                               color: AppColors.maroon, size: 18),
//                           SizedBox(width: 8),
//                           Text(
//                             'Open LRC Feedback Form',
//                             style: TextStyle(
//                               color: AppColors.maroon,
//                               fontWeight: FontWeight.w700,
//                               fontSize: 14.5,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 28),
//                 // NOTE: The "Send a Message" form section from the Figma
//                 // design has intentionally been removed per request.
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     _SocialIcon(
//                       icon: Icons.camera_alt_outlined,
//                       onTap: () => _launch('https://instagram.com'),
//                     ),
//                     const SizedBox(width: 14),
//                     _SocialIcon(
//                       icon: Icons.alternate_email_rounded,
//                       onTap: () => _launch('https://twitter.com'),
//                     ),
//                     const SizedBox(width: 14),
//                     _SocialIcon(
//                       icon: Icons.mail_outline_rounded,
//                       onTap: () => _launch('mailto:library@ves.ac.in'),
//                     ),
//                   ],
//                 ),
//               ]),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _InfoCard extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;
//   final VoidCallback? onTap;
//
//   const _InfoCard({
//     required this.icon,
//     required this.label,
//     required this.value,
//     this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: AppColors.cardWhite,
//       borderRadius: BorderRadius.circular(16),
//       child: InkWell(
//         borderRadius: BorderRadius.circular(16),
//         onTap: onTap,
//         child: Padding(
//           padding: const EdgeInsets.all(14),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 width: 36,
//                 height: 36,
//                 decoration: BoxDecoration(
//                   color: AppColors.pinkTint,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(icon, size: 18, color: AppColors.maroon),
//               ),
//               const SizedBox(height: 10),
//               Text(
//                 label,
//                 style: const TextStyle(
//                   fontSize: 10.5,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textMuted,
//                   letterSpacing: 0.4,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   fontSize: 12.5,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.textPrimary,
//                   height: 1.35,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// class _SocialIcon extends StatelessWidget {
//   final IconData icon;
//   final VoidCallback onTap;
//   const _SocialIcon({required this.icon, required this.onTap});
//
//   @override
//   Widget build(BuildContext context) {
//     return Material(
//       color: AppColors.cardWhite,
//       shape: const CircleBorder(),
//       child: InkWell(
//         customBorder: const CircleBorder(),
//         onTap: onTap,
//         child: Padding(
//           padding: const EdgeInsets.all(12),
//           child: Icon(icon, size: 18, color: AppColors.textPrimary),
//         ),
//       ),
//     );
//   }
// }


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

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
              decoration: const BoxDecoration(gradient: AppColors.maroonGradient),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Get in Touch',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Reach out to the library team anytime',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 30),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Row(
                  children: [
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.access_time_rounded,
                        label: 'WORKING HOURS',
                        value: 'Mon–Fri: 8 AM–8 PM\nSaturday: 9 AM–5 PM',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.location_on_outlined,
                        label: 'LOCATION',
                        value:
                        'LRC Building, VES Campus\nChembur, Mumbai – 400 074',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.call_outlined,
                        label: 'PHONE',
                        value: '+91 22 2522 0968',
                        onTap: () => _launch('tel:+912225220968'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _InfoCard(
                        icon: Icons.mail_outline_rounded,
                        label: 'EMAIL',
                        value: 'library@ves.ac.in',
                        onTap: () => _launch('mailto:library@ves.ac.in'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Material(
                  color: AppColors.pinkTint,
                  borderRadius: BorderRadius.circular(14),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const WebViewScreen(
                            url: 'https://docs.google.com/forms/d/e/1FAIpQLSeJX3PbIwa4xTonXW_8ZzOpNBEqcP9xF57bSMltBHrVnh_xXQ/viewform', // TODO: replace with real feedback form URL
                            title: 'LRC Feedback Form',
                          ),
                        ),
                      );
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.open_in_new_rounded,
                              color: AppColors.maroon, size: 18),
                          SizedBox(width: 8),
                          Text(
                            'Open LRC Feedback Form',
                            style: TextStyle(
                              color: AppColors.maroon,
                              fontWeight: FontWeight.w700,
                              fontSize: 14.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                // NOTE: The "Send a Message" form section from the Figma
                // design has intentionally been removed per request.
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _SocialIcon(
                      icon: Icons.camera_alt_outlined,
                      onTap: () => _launch('https://instagram.com'),
                    ),
                    const SizedBox(width: 14),
                    _SocialIcon(
                      icon: Icons.alternate_email_rounded,
                      onTap: () => _launch('https://twitter.com'),
                    ),
                    const SizedBox(width: 14),
                    _SocialIcon(
                      icon: Icons.mail_outline_rounded,
                      onTap: () => _launch('mailto:library@ves.ac.in'),
                    ),
                  ],
                ),
              ]),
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
  final VoidCallback onTap;
  const _SocialIcon({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cardWhite,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Icon(icon, size: 18, color: AppColors.textPrimary),
        ),
      ),
    );
  }
}
