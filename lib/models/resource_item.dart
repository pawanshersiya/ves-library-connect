// import 'package:flutter/material.dart';
//
// /// Represents a single tappable resource row shown on the Home screen
// /// (e.g. MyLoft, N-List, DrillBit, Room Booking, etc.)
// class ResourceItem {
//   final String title;
//   final String subtitle;
//   final IconData icon;
//   final Color iconBackground;
//   final Color iconColor;
//
//   /// Optional external URL to open when tapped. Left null for items that
//   /// don't have a real backend/destination in this frontend-only build.
//   final String? url;
//
//   const ResourceItem({
//     required this.title,
//     required this.subtitle,
//     required this.icon,
//     required this.iconBackground,
//     required this.iconColor,
//     this.url,
//   });
// }


import 'package:flutter/material.dart';

/// Represents a single tappable resource row shown on the Home screen
/// (e.g. MyLoft, N-List, DrillBit, Room Booking, etc.)
class ResourceItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;

  /// Optional external URL to open when tapped. Left null for items that
  /// don't have a real backend/destination in this frontend-only build.
  final String? url;

  /// Some services (e.g. MyLoft) block mobile browsers/webviews outright
  /// and push a "Get the App" screen, but still serve their full desktop
  /// site to anything claiming to be a desktop browser. Set this to true
  /// for such services to make WebViewScreen spoof a desktop user-agent.
  final bool forceDesktopUserAgent;

  const ResourceItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    this.url,
    this.forceDesktopUserAgent = false,
  });
}