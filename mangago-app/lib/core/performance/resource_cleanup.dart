import 'package:flutter/painting.dart';

class ResourceCleanup {
  static void trimOnNavigation() {
    final cache = PaintingBinding.instance.imageCache;
    cache.clearLiveImages();
  }

  static void trimAfterHeavyScreen() {
    final cache = PaintingBinding.instance.imageCache;
    cache.clear();
    cache.clearLiveImages();
  }
}
