import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

class NativeAdWidget extends StatefulWidget {
  final String? adUnitId;

  const NativeAdWidget({super.key, required this.adUnitId});

  @override
  State<NativeAdWidget> createState() => _NativeAdWidgetState();
}

class _NativeAdWidgetState extends State<NativeAdWidget> {
  NativeAd? _nativeAd;
  bool _isLoaded = false;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) return;

    if (widget.adUnitId == null) return;

    final factoryId =
        defaultTargetPlatform == TargetPlatform.android ? 'listTile' : null;

    _nativeAd = NativeAd(
      adUnitId: widget.adUnitId!,
      factoryId: factoryId,
      request: const AdRequest(),
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          if (kDebugMode) {
            debugPrint('[ADS] native loaded successfully (${widget.adUnitId})');
          }
          if (mounted) setState(() => _isLoaded = true);
        },
        onAdFailedToLoad: (ad, error) {
          if (kDebugMode) {
            debugPrint(
              '[ADS] native failed to load: ${error.code} ${error.message}',
            );
          }
          ad.dispose();
          _nativeAd = null;
        },
      ),
    )..load();
  }

  @override
  void dispose() {
    _nativeAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isLoaded || _nativeAd == null) return const SizedBox.shrink();
    return Container(
      height: 152,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: AdWidget(ad: _nativeAd!),
    );
  }
}
