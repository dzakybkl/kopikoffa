import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/app_assets.dart';
import 'asset_image_box.dart';

class KoffaHeader extends StatelessWidget implements PreferredSizeWidget {
  const KoffaHeader({super.key, this.trailing, this.onBack});

  final Widget? trailing;
  final VoidCallback? onBack;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.warmLatte,
      child: SafeArea(
        bottom: false,
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: const BoxDecoration(
            border: Border(
              bottom: BorderSide(color: AppColors.subtleBorder, width: 1),
            ),
          ),
          child: Row(
            children: <Widget>[
              if (onBack != null) ...<Widget>[
                IconButton(
                  onPressed: onBack,
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
                  color: AppColors.espressoDark,
                  tooltip: 'Kembali',
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(
                    minWidth: 36,
                    minHeight: 36,
                  ),
                  visualDensity: VisualDensity.compact,
                ),
                const SizedBox(width: 4),
              ],
              const AssetImageBox(
                assetPath: AppAssets.logoKopikoffa,
                width: 38,
                height: 38,
                fit: BoxFit.contain,
                borderRadius: BorderRadius.all(Radius.circular(19)),
                placeholder: AssetPlaceholderStyle.logo,
              ),
              const SizedBox(width: 10),
              Text(
                'Kopi Koffa',
                style: AppFonts.brandHeader,
              ),
              const Spacer(),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
