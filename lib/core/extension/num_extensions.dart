import 'dart:ui';

extension NumExtension on num {
  static const double _designWidth = 440;
  static const double _designHeight = 956;

  double get _screenWidth =>
      PlatformDispatcher.instance.views.first.physicalSize.width /
      PlatformDispatcher.instance.views.first.devicePixelRatio;

  double get _screenHeight =>
      PlatformDispatcher.instance.views.first.physicalSize.height /
      PlatformDispatcher.instance.views.first.devicePixelRatio;

  double get sw => (this / _designWidth) * _screenWidth;
  double get sh => (this / _designHeight) * _screenHeight;
  double get sp => (this / _designWidth) * _screenWidth;

  Duration get milliseconds => Duration(milliseconds: round());
  Duration get seconds => Duration(seconds: round());
  Duration get minutes => Duration(minutes: round());
  Duration get hours => Duration(hours: round());
}
