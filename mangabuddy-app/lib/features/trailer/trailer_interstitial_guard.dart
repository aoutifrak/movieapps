import 'package:url_launcher/url_launcher.dart';

/// Utility to open a YouTube trailer without an interstitial interruption.
class TrailerInterstitialGuard {
  static void openTrailer({
    required String videoKey,
  }) {
    _launchYouTube(videoKey);
  }

  static Future<void> _launchYouTube(String videoKey) async {
    final uri = Uri.parse('https://www.youtube.com/watch?v=$videoKey');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
