import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

abstract class UiUtils {
  static EdgeInsetsGeometry contentPadding(MediaQueryData mediaQuery) {
    final width = mediaQuery.size.width;
    final padding =
        kIsWeb || defaultTargetPlatform == TargetPlatform.windows
            ? width < 400.0
                ? 0.0
                : (width - 400.0) / 2
            : 15.0;
    return EdgeInsets.fromLTRB(padding, mediaQuery.padding.top, padding, 0);
  }
}
