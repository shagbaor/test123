import 'dart:ui';

extension SizeExt on num {
  /// Base design width used for scaling.
  static const double _designWidth = 440;

  /// Base design height used for scaling.
  static const double _designHeight = 956;

  /// Returns the screen width.
  double get _screenWidth =>
      PlatformDispatcher.instance.views.first.physicalSize.width /
      PlatformDispatcher.instance.views.first.devicePixelRatio;

  /// Returns the screen height.
  double get _screenHeight =>
      PlatformDispatcher.instance.views.first.physicalSize.height /
      PlatformDispatcher.instance.views.first.devicePixelRatio;

  /// Gets a proportional width relative to the screen width and design width.
  /// Usage: `20.sw`
  double get sw => (this / _designWidth) * _screenWidth;

  /// Gets a proportional height relative to the screen height and design height.
  /// Usage: `20.sh`
  double get sh => (this / _designHeight) * _screenHeight;
}
