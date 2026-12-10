import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/resource_item.dart';
import '../services/auth_service.dart';
import '../theme/app_colors.dart';
import '../widgets/app_bottom_nav.dart';
import '../widgets/profile_avatar.dart';
import '../widgets/resource_card.dart';
import 'contact_screen.dart';
import 'profile_screen.dart';
import 'webview_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;

  final List<ResourceItem> _catalog = const [
    ResourceItem(
      title: 'KOHA Web OPAC',
      subtitle: 'Search the Library Catalog',
      icon: Icons.search_rounded,
      iconAsset: 'assets/images/koha_logo.png',
      iconBackground: AppColors.peachTint,
      iconColor: AppColors.maroon,
      url: 'http://library.ves.ac.in/',
    ),
    ResourceItem(
      title: 'MyLoft',
      subtitle: 'E-books & Journals',
      icon: Icons.menu_book_rounded,
      iconAsset: 'assets/images/myloft_logo.png',
      iconBackground: AppColors.peachTint,
      iconColor: AppColors.maroon,
      url: 'https://app.myloft.xyz/user/login?institute=cl889vws2e4za0a21rrzunoaa',
      // MyLoft gets stuck after login inside an embedded WebView
      // (session/cookie handling is restricted there, likely
      // intentionally for security). Open it in the real browser
      // instead, where sign-in works normally.
      openExternally: true,
    ),
    // ResourceItem(
    //   title: 'N-List',
    //   subtitle: 'INFLIBNET Resources',
    //   icon: Icons.public_rounded,
    //   iconAsset: 'assets/images/nlist_logo.png',
    //   iconBackground: AppColors.pinkTint,
    //   iconColor: AppColors.maroon,
    //   url: 'https://nlist.inflibnet.ac.in/veresources.php',
    // ),
  ];

  final List<ResourceItem> _researchTools = const [
    ResourceItem(
      title: 'DrillBit',
      subtitle: 'Plagiarism Checker',
      icon: Icons.verified_user_outlined,
      iconAsset: 'assets/images/drillbit_logo.png',
      iconBackground: AppColors.pinkTint,
      iconColor: AppColors.maroon,
      url: 'https://www.drillbitplagiarismcheck.com/auth/login',
    ),
    ResourceItem(
      title: 'DSpace',
      subtitle: 'Digital Repository',
      icon: Icons.storage_rounded,
      iconAsset: 'assets/images/dspace_logo.png',
      iconBackground: AppColors.peachTint,
      iconColor: AppColors.maroon,
      url: 'http://dspace.ves.ac.in/home',
    ),
  ];

  final List<ResourceItem> _spaceBooking = const [
    ResourceItem(
      title: 'Room Booking',
      subtitle: 'Reserve Study Spaces',
      icon: Icons.event_available_rounded,
      iconAsset: 'assets/images/room_booking_logo.png',
      iconBackground: AppColors.pinkTint,
      iconColor: AppColors.maroon,
      url: 'https://veslib-89a50.web.app/',
    ),
  ];

  final List<ResourceItem> _readingRecommendation = const [
    ResourceItem(
      title: 'Reading Recommendation',
      subtitle: 'For Staff',
      icon: Icons.recommend_outlined,
      iconAsset: 'assets/images/reading_recommendation_logo.png',
      iconBackground: AppColors.pinkTint,
      iconColor: AppColors.maroon,
      url:
      'https://docs.google.com/forms/d/1KeSVrGLP9_rMSrs0OdkpU-P6gq9WhlvRVtIbXcRfmwU/edit',
    ),
    ResourceItem(
      title: 'Books Suggestion',
      subtitle: 'For Students',
      icon: Icons.lightbulb_outline_rounded,
      iconAsset: 'assets/images/books_suggestion_logo.png',
      iconBackground: AppColors.peachTint,
      iconColor: AppColors.maroon,
      url: 'https://forms.gle/Z5QuaKeUMtJDFzQJ9',
    ),
  ];

  final List<ResourceItem> _feedback = const [
    ResourceItem(
      title: 'LRC Feedback',
      subtitle: 'Share Your Thoughts',
      icon: Icons.chat_bubble_outline_rounded,
      iconAsset: 'assets/images/lrc_feedback_logo.png',
      iconBackground: AppColors.pinkTint,
      iconColor: AppColors.maroon,
      url:
      'https://docs.google.com/forms/d/e/1FAIpQLSeJX3PbIwa4xTonXW_8ZzOpNBEqcP9xF57bSMltBHrVnh_xXQ/viewform',
    ),
    ResourceItem(
      title: 'Library Suggestion',
      subtitle: 'Help Us Improve the Library',
      icon: Icons.rate_review_outlined,
      iconAsset: 'assets/images/students_suggestion_logo.png',
      iconBackground: AppColors.peachTint,
      iconColor: AppColors.maroon,
      url:
      'https://forms.gle/zi9VP4PNshEW3MP46',
    ),
  ];

  Future<void> _openService(ResourceItem item) async {
    if (item.url == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${item.title} — coming soon')),
      );
      return;
    }

    if (item.openExternally) {
      final uri = Uri.parse(item.url!);
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Couldn\'t open ${item.title}.')),
        );
      }
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => WebViewScreen(
          url: item.url!,
          title: item.title,
          forceDesktopUserAgent: item.forceDesktopUserAgent,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _buildHomeBody(),
      const ContactScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: pages[_tabIndex],
      bottomNavigationBar: AppBottomNav(
        currentIndex: _tabIndex,
        onTap: (i) => setState(() => _tabIndex = i),
      ),
    );
  }

  Widget _buildHomeBody() {
    final auth = AuthService.instance;
    final name = auth.currentUser?.displayName?.split(' ').first ??
        auth.currentUser?.email?.split('@').first ??
        'there';

    return DecoratedBox(
      // Same page background as the Profile and Contact screens.
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [AppColors.cream, AppColors.cream],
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
                // Decorative soft circles (same as Profile / Contact).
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
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 26,
                                  height: 26,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Image.asset(
                                    'assets/images/ves_logo.png',
                                    width: 15,
                                    height: 15,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text(
                                  'VES Library Hub',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            Text(
                              'Hi, $name 👋',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Browse all library resources & tools',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.85),
                                fontSize: 12.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      // GestureDetector(
                      //   onTap: () => setState(() => _tabIndex = 2),
                      //   child: Container(
                      //     width: 48,
                      //     height: 48,
                      //     decoration: BoxDecoration(
                      //       shape: BoxShape.circle,
                      //       color: AppColors.gold,
                      //       border: Border.all(color: Colors.white, width: 2),
                      //       boxShadow: [
                      //         BoxShadow(
                      //           color: Colors.white.withOpacity(0.16),
                      //           spreadRadius: 4,
                      //         ),
                      //       ],
                      //     ),
                      //     alignment: Alignment.center,
                      //     child: Text(
                      //       auth.isSignedIn ? auth.initials : '?',
                      //       style: const TextStyle(
                      //         color: AppColors.maroonDark,
                      //         fontSize: 17,
                      //         fontWeight: FontWeight.w700,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      ProfileAvatar(size: 52, onTap: () => setState(() => _tabIndex = 2))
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
                  padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      const SectionLabel('Catalog & Resources'),
                      ..._catalog.map(
                            (item) => ResourceCard(
                          item: item,
                          onTap: () => _openService(item),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const SectionLabel('Research Tools'),
                      ..._researchTools.map(
                            (item) => ResourceCard(
                          item: item,
                          onTap: () => _openService(item),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const SectionLabel('Space Booking'),
                      ..._spaceBooking.map(
                            (item) => ResourceCard(
                          item: item,
                          onTap: () => _openService(item),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const SectionLabel(
                        'Reading Recommendation & Book Suggestion',
                      ),
                      ..._readingRecommendation.map(
                            (item) => ResourceCard(
                          item: item,
                          onTap: () => _openService(item),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const SectionLabel('Feedback & Suggestions'),
                      ..._feedback.map(
                            (item) => ResourceCard(
                          item: item,
                          onTap: () => _openService(item),
                        ),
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
