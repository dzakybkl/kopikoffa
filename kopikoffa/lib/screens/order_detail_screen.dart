import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart_item.dart';
import '../models/order_record.dart';
import '../providers/koffa_provider.dart';
import '../theme/app_theme.dart';
import '../utils/currency_formatter.dart';
import '../widgets/koffa_bottom_nav.dart';
import '../widgets/koffa_header.dart';
import '../widgets/mobile_frame.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key, required this.order});

  final OrderRecord order;

  void _handleNavTap(BuildContext context, int index) {
    context.read<KoffaProvider>().setTabIndex(index);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return MobileFrame(
      child: Scaffold(
        backgroundColor: AppColors.warmLatte,
        appBar: const KoffaHeader(),
        bottomNavigationBar: KoffaBottomNav(
          currentIndex: 2,
          onTap: (int index) => _handleNavTap(context, index),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const _OrderAcceptedCard(),
              const SizedBox(height: 16),
              _OrderNotaCard(order: order),
              const SizedBox(height: 16),
              SizedBox(
                height: 54,
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.roastBrown,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    textStyle: AppFonts.ctaButton,
                  ),
                  child: const Text('Kembali →'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderAcceptedCard extends StatelessWidget {
  const _OrderAcceptedCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.espressoDark,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.warmLatte,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_rounded,
              color: AppColors.espressoDark,
              size: 26,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  'PESANAN DITERIMA',
                  style: AppFonts.eyebrowLight,
                ),
                const SizedBox(height: 6),
                Text(
                  'Tunjukkan nomor pesanan ini saat mengambil pesanan di kasir.',
                  style: AppFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    color: AppColors.textWarmLight,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderNotaCard extends StatelessWidget {
  const _OrderNotaCard({required this.order});

  final OrderRecord order;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.creamSurface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.subtleBorder),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x0D2B1D17),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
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
          const SizedBox(height: 14),
          const Divider(color: AppColors.subtleBorder),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              const Icon(
                Icons.calendar_today_outlined,
                size: 16,
                color: AppColors.roastBrown,
              ),
              const SizedBox(width: 8),
              Text(
                'Tanggal',
                style: AppFonts.fieldCaption,
              ),
              const Spacer(),
              Text(
                formatTanggalIndonesia(order.date),
                style: AppFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textHeading,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: AppColors.subtleBorder),
          const SizedBox(height: 12),
          for (int i = 0; i < order.items.length; i++) ...<Widget>[
            _OrderItemRow(item: order.items[i]),
            if (i < order.items.length - 1) ...<Widget>[
              const SizedBox(height: 12),
              const Divider(color: AppColors.subtleBorder),
              const SizedBox(height: 12),
            ],
          ],
          const SizedBox(height: 12),
          const Divider(color: AppColors.subtleBorder),
          const SizedBox(height: 12),
          _NotaRow(
            label: 'Jumlah item',
            value: '${order.itemCount} item',
          ),
          const SizedBox(height: 8),
          const _NotaRow(
            label: 'Perkiraan siap',
            value: '10–15 menit',
          ),
          const SizedBox(height: 12),
          const Divider(color: AppColors.subtleBorder),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Text(
                'Bayar Qris',
                style: AppFonts.paymentLabel,
              ),
              const Spacer(),
              Text(
                formatRupiah(order.total),
                style: AppFonts.totalAmount,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OrderItemRow extends StatelessWidget {
  const _OrderItemRow({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          item.menu.name,
          style: AppFonts.itemName,
        ),
        const SizedBox(height: 3),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Text(
                '${item.quantity}x  @${formatNumber(item.menu.price)}',
                style: AppFonts.inter(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: AppColors.textMuted,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              formatNumber(item.lineTotal),
              style: AppFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textHeading,
              ),
            ),
          ],
        ),
        if (item.notes.trim().isNotEmpty) ...<Widget>[
          const SizedBox(height: 3),
          Text(
            '(${item.notes.trim()})',
            style: AppFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w400,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ],
    );
  }
}

class _NotaRow extends StatelessWidget {
  const _NotaRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Text(
          label,
          style: AppFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w400,
            color: AppColors.textMuted,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: AppFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textHeading,
          ),
        ),
      ],
    );
  }
}
