import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:vorapicks/core/extension/context_extensions.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({this.onTap, super.key});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'app_back+button',
      child: GestureDetector(
        onTap: onTap ?? () => context.router.maybePop(),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: context.colors.vpLightGrey,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            PhosphorIcons.arrowLeft(),
            color: context.colors.vpTextColor,
            size: 20,
          ),
        ),
      ),
    );
  }
}
