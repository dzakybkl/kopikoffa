import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class KoffaBottomNav extends StatelessWidget {
  const KoffaBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.warmLatte,
      child: SafeArea(
        top: false,
        child: Container(
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: AppColors.subtleBorder, width: 1),
            ),
          ),
          child: SizedBox(
            height: 64,
            child: Row(
              children: <Widget>[
                Expanded(
                  child: _NavItem(
                    label: 'Reservasi',
                    icon: Icons.weekend_outlined,
                    activeIcon: Icons.weekend,
                    selected: currentIndex == 0,
                    onTap: () => onTap(0),
                  ),
                ),
                Expanded(
                  child: _NavItem(
                    label: 'Menu',
                    icon: Icons.local_cafe_outlined,
                    activeIcon: Icons.local_cafe,
                    selected: currentIndex == 1,
                    onTap: () => onTap(1),
                  ),
                ),
                Expanded(
                  child: _NavItem(
                    label: 'Pesanan',
                    icon: Icons.assignment_outlined,
                    activeIcon: Icons.assignment,
                    selected: currentIndex == 2,
                    onTap: () => onTap(2),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.activeIcon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final IconData activeIcon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Icon(
            selected ? activeIcon : icon,
            size: 24,
            color: selected ? AppColors.roastBrown : AppColors.textMuted,
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: AppFonts.inter(
              fontSize: 11,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected ? AppColors.espressoDark : AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
