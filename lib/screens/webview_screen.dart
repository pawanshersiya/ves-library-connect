// import 'dart:async';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_inappwebview/flutter_inappwebview.dart';
// import '../theme/app_colors.dart';
//
// /// A reusable in-app browser used to open every library service
// /// (MyLoft, N-List, DrillBit, DSpace, Room Booking, LRC Feedback Form,
// /// etc.) without leaving the app.
// ///
// /// Some VES services (e.g. N-List / INFLIBNET) are occasionally slow or
// /// unresponsive from outside the campus network, and Android's default
// /// WebView error page looks broken next to the rest of the app. This
// /// screen adds its own timeout and a matching "couldn't load" retry
// /// state instead of relying on the system error page.
// class WebViewScreen extends StatefulWidget {
//   final String url;
//   final String title;
//
//   const WebViewScreen({super.key, required this.url, required this.title});
//
//   @override
//   State<WebViewScreen> createState() => _WebViewScreenState();
// }
//
// class _WebViewScreenState extends State<WebViewScreen> {
//   InAppWebViewController? _controller;
//   double _progress = 0;
//   bool _canGoBack = false;
//   bool _canGoForward = false;
//
//   bool _hasError = false;
//   String _errorMessage = '';
//   Timer? _timeoutTimer;
//
//   static const Duration _loadTimeout = Duration(seconds: 25);
//
//   @override
//   void dispose() {
//     _timeoutTimer?.cancel();
//     super.dispose();
//   }
//
//   void _startTimeoutWatch() {
//     _timeoutTimer?.cancel();
//     _timeoutTimer = Timer(_loadTimeout, () {
//       if (!mounted || _hasError) return;
//       // Page hasn't finished loading in time — stop it and show our own
//       // friendly retry state instead of leaving a stuck progress bar.
//       _controller?.stopLoading();
//       setState(() {
//         _hasError = true;
//         _errorMessage =
//         'This is taking longer than usual to respond. The service '
//             'may be slow or temporarily unreachable from this network.';
//       });
//     });
//   }
//
//   void _reload() {
//     setState(() {
//       _hasError = false;
//       _errorMessage = '';
//       _progress = 0;
//     });
//     _startTimeoutWatch();
//     _controller?.loadUrl(urlRequest: URLRequest(url: WebUri(widget.url)));
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.cream,
//       appBar: AppBar(
//         backgroundColor: AppColors.maroon,
//         foregroundColor: Colors.white,
//         title: Text(
//           widget.title,
//           style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.refresh_rounded),
//             onPressed: _reload,
//           ),
//         ],
//       ),
//       // Intercept the system/app back button so it navigates the web
//       // history first, and only pops the screen once there's nothing
//       // left to go back to.
//       body: PopScope(
//         canPop: !_canGoBack || _hasError,
//         onPopInvokedWithResult: (didPop, _) async {
//           if (!didPop && _canGoBack && !_hasError) {
//             await _controller?.goBack();
//           }
//         },
//         child: Stack(
//           children: [
//             Column(
//               children: [
//                 if (_progress < 1.0 && !_hasError)
//                   LinearProgressIndicator(
//                     value: _progress,
//                     minHeight: 3,
//                     backgroundColor: AppColors.pinkTint,
//                     valueColor: const AlwaysStoppedAnimation(AppColors.gold),
//                   ),
//                 Expanded(
//                   child: InAppWebView(
//                     initialUrlRequest: URLRequest(url: WebUri(widget.url)),
//                     initialSettings: InAppWebViewSettings(
//                       javaScriptEnabled: true,
//                       useOnDownloadStart: true,
//                       supportZoom: true,
//                       // Android's default WebView user-agent includes a
//                       // "; wv)" marker that some sites use to detect
//                       // they're loaded inside an embedded webview (vs. a
//                       // real browser tab) and push "Get the App" prompts
//                       // instead of showing the page (e.g. MyLoft). A
//                       // normal Chrome mobile user-agent avoids that.
//                       userAgent:
//                       'Mozilla/5.0 (Linux; Android 13; Pixel 7) '
//                           'AppleWebKit/537.36 (KHTML, like Gecko) '
//                           'Chrome/125.0.0.0 Mobile Safari/537.36',
//                     ),
//                     onWebViewCreated: (controller) => _controller = controller,
//                     onLoadStart: (controller, uri) {
//                       setState(() => _hasError = false);
//                       _startTimeoutWatch();
//                     },
//                     onProgressChanged: (controller, progress) {
//                       if (_hasError) return;
//                       setState(() => _progress = progress / 100);
//                     },
//                     onLoadStop: (controller, uri) async {
//                       _timeoutTimer?.cancel();
//                       final back = await controller.canGoBack();
//                       final fwd = await controller.canGoForward();
//                       if (!mounted) return;
//                       setState(() {
//                         _canGoBack = back;
//                         _canGoForward = fwd;
//                       });
//                     },
//                     onReceivedError: (controller, request, error) {
//                       // Only treat main-frame failures as a full-page
//                       // error; ignore failed sub-resources (ads,
//                       // trackers, fonts, etc.) so the page can still
//                       // render.
//                       if (request.isForMainFrame != true) return;
//                       _timeoutTimer?.cancel();
//                       if (!mounted) return;
//                       setState(() {
//                         _hasError = true;
//                         _errorMessage =
//                         'Couldn\'t reach this service. Check your '
//                             'connection and try again.';
//                       });
//                     },
//                     onReceivedHttpError: (controller, request, response) {
//                       if (request.isForMainFrame != true) return;
//                       final status = response.statusCode ?? 0;
//                       if (status < 400) return;
//                       _timeoutTimer?.cancel();
//                       if (!mounted) return;
//                       setState(() {
//                         _hasError = true;
//                         _errorMessage =
//                         'The service responded with an error '
//                             '(HTTP $status). Please try again shortly.';
//                       });
//                     },
//                   ),
//                 ),
//               ],
//             ),
//             if (_hasError) _buildErrorOverlay(),
//           ],
//         ),
//       ),
//       bottomNavigationBar: BottomAppBar(
//         color: AppColors.cardWhite,
//         height: 52,
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceAround,
//           children: [
//             IconButton(
//               icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
//               color: (_canGoBack && !_hasError)
//                   ? AppColors.maroon
//                   : AppColors.textMuted,
//               onPressed:
//               (_canGoBack && !_hasError) ? () => _controller?.goBack() : null,
//             ),
//             IconButton(
//               icon: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
//               color: (_canGoForward && !_hasError)
//                   ? AppColors.maroon
//                   : AppColors.textMuted,
//               onPressed: (_canGoForward && !_hasError)
//                   ? () => _controller?.goForward()
//                   : null,
//             ),
//             IconButton(
//               icon: const Icon(Icons.home_rounded, size: 20),
//               color: AppColors.maroon,
//               onPressed: _reload,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildErrorOverlay() {
//     return Container(
//       color: AppColors.cream,
//       alignment: Alignment.center,
//       padding: const EdgeInsets.symmetric(horizontal: 32),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 72,
//             height: 72,
//             decoration: BoxDecoration(
//               color: AppColors.pinkTint,
//               borderRadius: BorderRadius.circular(20),
//             ),
//             child: const Icon(
//               Icons.wifi_off_rounded,
//               color: AppColors.maroon,
//               size: 34,
//             ),
//           ),
//           const SizedBox(height: 20),
//           const Text(
//             'Couldn\'t load this page',
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w800,
//               color: AppColors.textPrimary,
//             ),
//           ),
//           const SizedBox(height: 8),
//           Text(
//             _errorMessage,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               fontSize: 13.5,
//               color: AppColors.textSecondary,
//               height: 1.4,
//             ),
//           ),
//           const SizedBox(height: 24),
//           ElevatedButton.icon(
//             onPressed: _reload,
//             icon: const Icon(Icons.refresh_rounded, size: 18),
//             label: const Text('Try Again'),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import '../theme/app_colors.dart';

/// A reusable in-app browser used to open every library service
/// (MyLoft, N-List, DrillBit, DSpace, Room Booking, LRC Feedback Form,
/// etc.) without leaving the app.
///
/// Some VES services (e.g. N-List / INFLIBNET) are occasionally slow or
/// unresponsive from outside the campus network, and Android's default
/// WebView error page looks broken next to the rest of the app. This
/// screen adds its own timeout and a matching "couldn't load" retry
/// state instead of relying on the system error page.
class WebViewScreen extends StatefulWidget {
  final String url;
  final String title;

  /// When true, spoofs a desktop Chrome user-agent instead of a mobile
  /// one. Some services block mobile browsers/webviews with a "Get the
  /// App" screen but still serve their full site to anything claiming
  /// to be a desktop browser.
  final bool forceDesktopUserAgent;

  const WebViewScreen({
    super.key,
    required this.url,
    required this.title,
    this.forceDesktopUserAgent = false,
  });

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  InAppWebViewController? _controller;
  double _progress = 0;
  bool _canGoBack = false;
  bool _canGoForward = false;

  static const String _mobileUserAgent =
      'Mozilla/5.0 (Linux; Android 13; Pixel 7) '
      'AppleWebKit/537.36 (KHTML, like Gecko) '
      'Chrome/125.0.0.0 Mobile Safari/537.36';

  static const String _desktopUserAgent =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64) '
      'AppleWebKit/537.36 (KHTML, like Gecko) '
      'Chrome/125.0.0.0 Safari/537.36';

  bool _hasError = false;
  String _errorMessage = '';
  Timer? _timeoutTimer;

  static const Duration _loadTimeout = Duration(seconds: 25);

  @override
  void dispose() {
    _timeoutTimer?.cancel();
    super.dispose();
  }

  void _startTimeoutWatch() {
    _timeoutTimer?.cancel();
    _timeoutTimer = Timer(_loadTimeout, () {
      if (!mounted || _hasError) return;
      // Page hasn't finished loading in time — stop it and show our own
      // friendly retry state instead of leaving a stuck progress bar.
      _controller?.stopLoading();
      setState(() {
        _hasError = true;
        _errorMessage =
        'This is taking longer than usual to respond. The service '
            'may be slow or temporarily unreachable from this network.';
      });
    });
  }

  void _reload() {
    setState(() {
      _hasError = false;
      _errorMessage = '';
      _progress = 0;
    });
    _startTimeoutWatch();
    _controller?.loadUrl(urlRequest: URLRequest(url: WebUri(widget.url)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.maroon,
        foregroundColor: Colors.white,
        title: Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _reload,
          ),
        ],
      ),
      // Intercept the system/app back button so it navigates the web
      // history first, and only pops the screen once there's nothing
      // left to go back to.
      body: PopScope(
        canPop: !_canGoBack || _hasError,
        onPopInvokedWithResult: (didPop, _) async {
          if (!didPop && _canGoBack && !_hasError) {
            await _controller?.goBack();
          }
        },
        child: Stack(
          children: [
            Column(
              children: [
                if (_progress < 1.0 && !_hasError)
                  LinearProgressIndicator(
                    value: _progress,
                    minHeight: 3,
                    backgroundColor: AppColors.pinkTint,
                    valueColor: const AlwaysStoppedAnimation(AppColors.gold),
                  ),
                Expanded(
                  child: InAppWebView(
                    initialUrlRequest: URLRequest(url: WebUri(widget.url)),
                    initialSettings: InAppWebViewSettings(
                      javaScriptEnabled: true,
                      useOnDownloadStart: true,
                      supportZoom: true,
                      // Android's default WebView user-agent includes a
                      // "; wv)" marker that some sites use to detect
                      // they're loaded inside an embedded webview (vs. a
                      // real browser tab) and push "Get the App" prompts
                      // instead of showing the page. Some services
                      // (e.g. MyLoft) block mobile browsers entirely, so
                      // for those we spoof a desktop user-agent instead —
                      // see widget.forceDesktopUserAgent.
                      userAgent: widget.forceDesktopUserAgent
                          ? _desktopUserAgent
                          : _mobileUserAgent,
                      // Desktop sites assume a wide viewport; without
                      // this they can render as a tiny, zoomed-out page.
                      preferredContentMode: widget.forceDesktopUserAgent
                          ? UserPreferredContentMode.DESKTOP
                          : UserPreferredContentMode.MOBILE,
                      // Required alongside the desktop user-agent so the
                      // page actually lays out at desktop width and then
                      // scales to fit the screen, instead of squeezing a
                      // desktop layout into a phone-width viewport
                      // (which is what causes broken/overlapping UI).
                      useWideViewPort: true,
                      loadWithOverviewMode: true,
                      builtInZoomControls: true,
                      displayZoomControls: false,
                    ),
                    onWebViewCreated: (controller) => _controller = controller,
                    onLoadStart: (controller, uri) {
                      setState(() => _hasError = false);
                      _startTimeoutWatch();
                    },
                    onProgressChanged: (controller, progress) {
                      if (_hasError) return;
                      setState(() => _progress = progress / 100);
                    },
                    onLoadStop: (controller, uri) async {
                      _timeoutTimer?.cancel();
                      final back = await controller.canGoBack();
                      final fwd = await controller.canGoForward();
                      if (!mounted) return;
                      setState(() {
                        _canGoBack = back;
                        _canGoForward = fwd;
                      });
                    },
                    onReceivedError: (controller, request, error) {
                      // Only treat main-frame failures as a full-page
                      // error; ignore failed sub-resources (ads,
                      // trackers, fonts, etc.) so the page can still
                      // render.
                      if (request.isForMainFrame != true) return;
                      _timeoutTimer?.cancel();
                      if (!mounted) return;
                      setState(() {
                        _hasError = true;
                        _errorMessage =
                        'Couldn\'t reach this service. Check your '
                            'connection and try again.';
                      });
                    },
                    onReceivedHttpError: (controller, request, response) {
                      if (request.isForMainFrame != true) return;
                      final status = response.statusCode ?? 0;
                      if (status < 400) return;
                      _timeoutTimer?.cancel();
                      if (!mounted) return;
                      setState(() {
                        _hasError = true;
                        _errorMessage =
                        'The service responded with an error '
                            '(HTTP $status). Please try again shortly.';
                      });
                    },
                  ),
                ),
              ],
            ),
            if (_hasError) _buildErrorOverlay(),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: AppColors.cardWhite,
        height: 52,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
              color: (_canGoBack && !_hasError)
                  ? AppColors.maroon
                  : AppColors.textMuted,
              onPressed:
              (_canGoBack && !_hasError) ? () => _controller?.goBack() : null,
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios_rounded, size: 18),
              color: (_canGoForward && !_hasError)
                  ? AppColors.maroon
                  : AppColors.textMuted,
              onPressed: (_canGoForward && !_hasError)
                  ? () => _controller?.goForward()
                  : null,
            ),
            IconButton(
              icon: const Icon(Icons.home_rounded, size: 20),
              color: AppColors.maroon,
              onPressed: _reload,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorOverlay() {
    return Container(
      color: AppColors.cream,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.pinkTint,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.wifi_off_rounded,
              color: AppColors.maroon,
              size: 34,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Couldn\'t load this page',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            _errorMessage,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13.5,
              color: AppColors.textSecondary,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _reload,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: const Text('Try Again'),
          ),
        ],
      ),
    );
  }
}