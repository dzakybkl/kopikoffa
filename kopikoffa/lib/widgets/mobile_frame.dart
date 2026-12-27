import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class MobileFrame extends StatelessWidget {
  const MobileFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.outerBackdrop,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 430),
          child: SizedBox.expand(child: child),
        ),
      ),
    );
  }
}
