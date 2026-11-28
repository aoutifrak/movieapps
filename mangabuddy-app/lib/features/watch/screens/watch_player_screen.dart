import 'package:adblocker_webview/adblocker_webview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mangabuddy/core/performance/resource_cleanup.dart';

class WatchPlayerScreen extends StatefulWidget {
  final String url;
  final String? title;

  const WatchPlayerScreen({super.key, required this.url, this.title});

  @override
  State<WatchPlayerScreen> createState() => _WatchPlayerScreenState();
}

class _WatchPlayerScreenState extends State<WatchPlayerScreen> {
  bool _isLoading = true;
  bool _showControls = true;
  bool _showTitle = true;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _scheduleHideControls();
  }

  void _scheduleHideControls() {
    Future<void>.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      setState(() {
        _showControls = false;
        _showTitle = false;
      });
    });
  }

  void _revealControlsTemporarily() {
    setState(() {
      _showControls = true;
      _showTitle = true;
    });
    _scheduleHideControls();
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    ResourceCleanup.trimAfterHeavyScreen();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _revealControlsTemporarily,
              onHorizontalDragEnd: (details) {
                if ((details.primaryVelocity ?? 0) > 500) {
                  Navigator.of(context).maybePop();
                }
              },
              child: AdBlockerWebview(
                url: Uri.parse(widget.url),
                shouldBlockAds: true,
                adBlockerWebviewController: AdBlockerWebviewController.instance,
                onLoadStart: (_) {
                  if (!mounted) return;
                  setState(() => _isLoading = true);
                },
                onLoadFinished: (_) {
                  if (!mounted) return;
                  setState(() => _isLoading = false);
                },
                onLoadError: (_, __) {
                  if (!mounted) return;
                  setState(() => _isLoading = false);
                },
              ),
            ),
          ),
          if (_showTitle)
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              child: IgnorePointer(
                child: Container(
                  height: 96,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xCC000000), Color(0x00000000)],
                    ),
                  ),
                  alignment: Alignment.topCenter,
                  padding: const EdgeInsets.only(top: 44, left: 64, right: 64),
                  child: Text(
                    widget.title?.trim().isNotEmpty == true
                        ? widget.title!
                        : 'Now Watching',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          if (_isLoading) const Center(child: CircularProgressIndicator()),
          if (_showControls)
            Positioned(
              top: 40,
              left: 12,
              child: Material(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => Navigator.of(context).maybePop(),
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(Icons.close, color: Colors.white),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
