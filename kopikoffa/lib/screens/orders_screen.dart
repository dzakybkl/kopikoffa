import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/order_record.dart';
import '../providers/koffa_provider.dart';
import '../theme/app_theme.dart';
import '../utils/currency_formatter.dart';
import 'order_detail_screen.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  void _openDetail(BuildContext context, OrderRecord order) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => OrderDetailScreen(order: order),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final KoffaProvider provider = context.watch<KoffaProvider>();
    final List<OrderRecord> orders = provider.orders;

    if (orders.isEmpty) {
      return _EmptyOrders(
        onStartReservation: () => provider.setTabIndex(0),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      itemCount: orders.length,
      separatorBuilder: (BuildContext context, int index) =>
          const SizedBox(height: 12),
      itemBuilder: (BuildContext context, int index) {
        final OrderRecord order = orders[index];
        return _OrderListCard(
          order: order,
          onTap: () => _openDetail(context, order),
        );
      },
    );
  }
}

class _OrderListCard extends StatelessWidget {
  const _OrderListCard({
    required this.order,
    required this.onTap,
  });

  final OrderRecord order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.creamSurface,
      borderRadius: BorderRadius.circular(14),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.subtleBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                'NOMOR PESANAN',
                style: AppFonts.eyebrow,
              ),
              const SizedBox(height: 4),
              Text(
                order.code,
                style: AppFonts.noteCode,
              ),
              const SizedBox(height: 12),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      formatTanggalIndonesia(order.date),
                      style: AppFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Lihat Rincian →',
                    style: AppFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrice,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyOrders extends StatelessWidget {
  const _EmptyOrders({required this.onStartReservation});

  final VoidCallback onStartReservation;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const Icon(
              Icons.receipt_long_outlined,
              size: 64,
              color: AppColors.caramelAccent,
            ),
            const SizedBox(height: 16),
            Text(
              'Belum ada pesanan',
              textAlign: TextAlign.center,
              style: AppFonts.playfairDisplay(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                height: 1.08,
                color: AppColors.textHeading,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Pilih meja favoritmu lalu pre-order menu Kopi Koffa untuk mulai memesan.',
              textAlign: TextAlign.center,
              style: AppFonts.bodyMuted,
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: onStartReservation,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.roastBrown,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  textStyle: AppFonts.ctaButton,
                ),
                child: const Text('Reservasi Sekarang →'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
