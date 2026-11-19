import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vorapicks/core/extension/context.extensions.dart';

class BackgroundWrapper extends StatelessWidget {
  const BackgroundWrapper({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: RepaintBoundary(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [context.colors.vpPrimary, context.colors.vpSecondary],
            ),
          ),
          child: RepaintBoundary(child: child),
        ),
      ),
    );
  }
}
