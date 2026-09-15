import 'package:flutter/material.dart';
import '../models/resource_item.dart';
import '../services/auth_service.dart';
import '../theme/app_colors.dart';
import '../widgets/app_bottom_nav.dart';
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
      title: 'MyLoft',
      subtitle: 'E-books & Journals',
      icon: Icons.menu_book_rounded,
      iconBackground: AppColors.peachTint,
      iconColor: AppColors.maroon,
      url: 'https://app.myloft.xyz/user/login?institute=cl889vws2e4za0a21rrzunoaa',
      forceDesktopUserAgent: true,
    ),
    ResourceItem(
      title: 'N-List',
      subtitle: 'INFLIBNET Resources',
      icon: Icons.public_rounded,
      iconBackground: AppColors.pinkTint,
      iconColor: AppColors.maroon,
      url: 'https://nlist.inflibnet.ac.in/veresources.php',
    ),
    ResourceItem(
      title: 'New Arrivals',
      subtitle: 'Latest Book Additions',
      icon: Icons.auto_stories_rounded,
      iconBackground: AppColors.peachTint,
      iconColor: AppColors.maroon,
    ),
  ];

  final List<ResourceItem> _researchTools = const [
    ResourceItem(
      title: 'DrillBit',
      subtitle: 'Plagiarism Checker',
      icon: Icons.verified_user_outlined,
      iconBackground: AppColors.pinkTint,
      iconColor: AppColors.maroon,
      url: 'https://www.drillbitplagiarismcheck.com/auth/login',
    ),
    ResourceItem(
      title: 'DSpace',
      subtitle: 'Digital Repository',
      icon: Icons.storage_rounded,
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
      iconBackground: AppColors.pinkTint,
      iconColor: AppColors.maroon,
      url: 'https://veslib-89a50.web.app/',
    ),
  ];

  final List<ResourceItem> _feedback = const [
    ResourceItem(
      title: 'LRC Feedback',
      subtitle: 'Share Your Thoughts',
      icon: Icons.chat_bubble_outline_rounded,
      iconBackground: AppColors.pinkTint,
      iconColor: AppColors.maroon,
      url: 'https://docs.google.com/forms/d/e/1FAIpQLSeJX3PbIwa4xTonXW_8ZzOpNBEqcP9xF57bSMltBHrVnh_xXQ/viewform',
    ),
  ];

  void _openService(ResourceItem item) {
    if (item.url == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${item.title} — coming soon')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => WebViewScreen(url: item.url!, title: item.title,
        forceDesktopUserAgent: item.forceDesktopUserAgent),
      ),
    );
  }


//   void _openPlaceholder(String title) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text('$title — coming soon')),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final pages = [_buildHomeBody(), const ContactScreen(), const ProfileScreen()];
//
//     return Scaffold(
//       backgroundColor: AppColors.cream,
//       body: pages[_tabIndex],
//       bottomNavigationBar: AppBottomNav(
//         currentIndex: _tabIndex,
//         onTap: (i) => setState(() => _tabIndex = i),
//       ),
//     );
//   }
//
//   Widget _buildHomeBody() {
//     final auth = AuthService.instance;
//     final name = auth.currentUser?.displayName?.split(' ').first ??
//         auth.currentUser?.email?.split('@').first ??
//         'there';
//
//     return SafeArea(
//       bottom: false,
//       child: CustomScrollView(
//         slivers: [
//           SliverToBoxAdapter(
//             child: Container(
//               width: double.infinity,
//               padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
//               decoration: const BoxDecoration(gradient: AppColors.maroonGradient),
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Container(
//                               width: 26,
//                               height: 26,
//                               decoration: BoxDecoration(
//                                 color: Colors.white.withOpacity(0.15),
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: const Icon(
//                                 Icons.menu_book_rounded,
//                                 color: AppColors.gold,
//                                 size: 15,
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             const Text(
//                               'VES Library Connect',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.w700,
//                                 fontSize: 14,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const SizedBox(height: 18),
//                         Text(
//                           'Hi, $name 👋',
//                           style: const TextStyle(
//                             color: Colors.white,
//                             fontSize: 22,
//                             fontWeight: FontWeight.w800,
//                           ),
//                         ),
//                         const SizedBox(height: 4),
//                         Text(
//                           'Browse all library resources & tools',
//                           style: TextStyle(
//                             color: Colors.white.withOpacity(0.85),
//                             fontSize: 12.5,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   GestureDetector(
//                     onTap: () => setState(() => _tabIndex = 2),
//                     child: CircleAvatar(
//                       radius: 20,
//                       backgroundColor: Colors.white.withOpacity(0.15),
//                       child: Text(
//                         auth.isSignedIn ? auth.initials : '?',
//                         style: const TextStyle(
//                           color: AppColors.gold,
//                           fontWeight: FontWeight.w800,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           SliverPadding(
//             padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
//             sliver: SliverList(
//               delegate: SliverChildListDelegate([
//                 const SectionLabel('Catalog & Resources'),
//                 ..._catalog.map(
//                   (item) => ResourceCard(
//                     item: item,
//                     onTap: () => _openPlaceholder(item.title),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const SectionLabel('Research Tools'),
//                 ..._researchTools.map(
//                   (item) => ResourceCard(
//                     item: item,
//                     onTap: () => _openPlaceholder(item.title),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const SectionLabel('Space Booking'),
//                 ..._spaceBooking.map(
//                   (item) => ResourceCard(
//                     item: item,
//                     onTap: () => _openPlaceholder(item.title),
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 const SectionLabel('Feedback & Suggestions'),
//                 ..._feedback.map(
//                   (item) => ResourceCard(
//                     item: item,
//                     onTap: () => _openPlaceholder(item.title),
//                   ),
//                 ),
//               ]),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


  @override
  Widget build(BuildContext context) {
    final pages = [_buildHomeBody(), const ContactScreen(), const ProfileScreen()];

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

    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
              decoration: const BoxDecoration(gradient: AppColors.maroonGradient),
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
                              child: const Icon(
                                Icons.menu_book_rounded,
                                color: AppColors.gold,
                                size: 15,
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'VES Library Connect',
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
                  GestureDetector(
                    onTap: () => setState(() => _tabIndex = 2),
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: Colors.white.withOpacity(0.15),
                      child: Text(
                        auth.isSignedIn ? auth.initials : '?',
                        style: const TextStyle(
                          color: AppColors.gold,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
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
    );
  }
}

