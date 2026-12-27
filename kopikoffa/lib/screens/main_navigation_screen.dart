import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/koffa_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/koffa_bottom_nav.dart';
import '../widgets/koffa_header.dart';
import '../widgets/mobile_frame.dart';
import 'menu_screen.dart';
import 'orders_screen.dart';
import 'reservation_screen.dart';

class MainNavigationScreen extends StatelessWidget {
  const MainNavigationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final KoffaProvider provider = context.watch<KoffaProvider>();

    return MobileFrame(
      child: Scaffold(
        backgroundColor: AppColors.warmLatte,
        appBar: const KoffaHeader(),
        body: IndexedStack(
          index: provider.currentTabIndex,
          children: const <Widget>[
            ReservationScreen(),
            MenuScreen(),
            OrdersScreen(),
          ],
        ),
        bottomNavigationBar: KoffaBottomNav(
          currentIndex: provider.currentTabIndex,
          onTap: provider.setTabIndex,
        ),
      ),
    );
  }
}
