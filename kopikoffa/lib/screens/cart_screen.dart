import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/cart_item.dart';
import '../models/order_record.dart';
import '../providers/koffa_provider.dart';
import '../theme/app_theme.dart';
import '../utils/currency_formatter.dart';
import '../widgets/asset_image_box.dart';
import '../widgets/koffa_bottom_nav.dart';
import '../widgets/koffa_header.dart';
import '../widgets/mobile_frame.dart';
import '../widgets/qris_dialog.dart';
import 'order_detail_screen.dart';

OutlineInputBorder _noteBorder(Color color, {double width = 1}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(8),
    borderSide: BorderSide(color: color, width: width),
  );
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void _goToMenu() {
    final KoffaProvider provider = context.read<KoffaProvider>();
    provider.setTabIndex(1);
    Navigator.of(context).pop();
  }

  void _handleNavTap(int index) {
    final KoffaProvider provider = context.read<KoffaProvider>();
    provider.setTabIndex(index);
    Navigator.of(context).pop();
  }

  void _handleMinus(CartItem item) {
    final KoffaProvider provider = context.read<KoffaProvider>();
    if (item.quantity > 1) {
      provider.kurangiItem(item.menu);
      return;
    }

    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.creamSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Hapus item?',
            style: AppFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textHeading,
            ),
          ),
          content: Text(
            'Yakin ingin menghapus ${item.menu.name} dari keranjang?',
            style: AppFonts.bodyMuted,
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                'Batal',
                style: AppFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.roastBrown,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                provider.hapusItem(item.menu);
              },
              child: Text(
                'Hapus',
                style: AppFonts.inter(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.dangerRed,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _openQris() async {
    final NavigatorState navigator = Navigator.of(context);
    final OrderRecord? newOrder = await showDialog<OrderRecord>(
      context: context,
      builder: (BuildContext dialogContext) => const QrisDialog(),
    );
    if (!mounted || newOrder == null) return;
    navigator.pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => OrderDetailScreen(order: newOrder),
      ),
    );
  }

  Widget _buildItemCard(KoffaProvider provider, int index, CartItem item) {
    return _CartItemCard(
      item: item,
      isFirst: index == 0,
      headerLabel: '${provider.totalItemCount} ITEM PESANAN',
      onMinus: () => _handleMinus(item),
      onPlus: () => provider.tambahItem(item.menu),
      onNotesChanged: (String value) {
        provider.ubahCatatanItem(item.menu, value);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final KoffaProvider provider = context.watch<KoffaProvider>();

    return MobileFrame(
      child: Scaffold(
        backgroundColor: AppColors.warmLatte,
        appBar: KoffaHeader(
          onBack: () => Navigator.of(context).pop(),
        ),
        bottomNavigationBar: KoffaBottomNav(
          currentIndex: provider.currentTabIndex,
          onTap: _handleNavTap,
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                'PESAN & AMBIL',
                style: AppFonts.eyebrow,
              ),
              const SizedBox(height: 6),
              Text(
                'Keranjang',
                style: AppFonts.pageHeading,
              ),
              const SizedBox(height: 6),
              Text(
                'Cek kembali pesanan sebelum melanjutkan.',
                style: AppFonts.bodyMuted,
              ),
              const SizedBox(height: 18),
              if (provider.cartItems.isEmpty)
                _EmptyCart(onBackToMenu: _goToMenu)
              else ...<Widget>[
                for (
                  int index = 0;
                  index < provider.cartItems.length;
                  index++
                ) ...<Widget>[
                  _buildItemCard(
                    provider,
                    index,
                    provider.cartItems[index],
                  ),
                  const SizedBox(height: 12),
                ],
                const SizedBox(height: 6),
                _PaymentSummaryCard(provider: provider),
                if (!provider.isMinOrderMet) ...<Widget>[
                  const SizedBox(height: 12),
                  _MinOrderWarning(provider: provider),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  height: 54,
                  child: ElevatedButton(
                    onPressed: provider.isMinOrderMet ? _openQris : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.roastBrown,
                      foregroundColor: Colors.white,
                      disabledBackgroundColor: const Color(0xFFBDBDBD),
                      disabledForegroundColor: Colors.white70,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: AppFonts.ctaButton,
                    ),
                    child: const Text('Bayar Sekarang →'),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart({required this.onBackToMenu});

  final VoidCallback onBackToMenu;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.creamSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.subtleBorder),
      ),
      child: Column(
        children: <Widget>[
          const Icon(
            Icons.local_cafe_outlined,
            size: 56,
            color: AppColors.caramelAccent,
          ),
          const SizedBox(height: 12),
          Text(
            'Keranjang masih kosong',
            textAlign: TextAlign.center,
            style: AppFonts.playfairDisplay(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              height: 1.08,
              color: AppColors.textHeading,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Yuk pilih kopi favoritmu dulu di halaman Menu.',
            textAlign: TextAlign.center,
            style: AppFonts.bodyMuted,
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: onBackToMenu,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.roastBrown,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                textStyle: AppFonts.ctaButton,
              ),
              child: const Text('Kembali ke Menu →'),
            ),
          ),
        ],
      ),
    );
  }
}

class _CartItemCard extends StatelessWidget {
  const _CartItemCard({
    required this.item,
    required this.isFirst,
    required this.headerLabel,
    required this.onMinus,
    required this.onPlus,
    required this.onNotesChanged,
  });

  final CartItem item;
  final bool isFirst;
  final String headerLabel;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
  final ValueChanged<String> onNotesChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.creamSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.subtleBorder),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x0D2B1D17),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (isFirst) ...<Widget>[
            Text(
              headerLabel,
              style: AppFonts.eyebrow,
            ),
            const SizedBox(height: 10),
          ],
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              // TODO ASSET: Masukkan file gambar [nama_file] ke folder kopikoffa/assets/images/
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AssetImageBox(
                  assetPath: item.menu.imageAsset,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  placeholder: AssetPlaceholderStyle.menu,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      item.menu.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppFonts.itemName,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      formatRupiah(item.menu.price),
                      style: AppFonts.menuPrice,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              _QuantityStepper(
                quantity: item.quantity,
                onMinus: onMinus,
                onPlus: onPlus,
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(color: AppColors.subtleBorder),
          const SizedBox(height: 12),
          Text(
            'Catatan :',
            style: AppFonts.inputLabel,
          ),
          const SizedBox(height: 6),
          TextFormField(
            key: ValueKey<String>('note_${item.menu.id}'),
            initialValue: item.notes,
            onChanged: onNotesChanged,
            decoration: InputDecoration(
              hintText: 'Contoh: Tanpa es',
              hintStyle: AppFonts.infoMuted,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              isDense: true,
              border: _noteBorder(AppColors.subtleBorder),
              enabledBorder: _noteBorder(AppColors.subtleBorder),
              focusedBorder: _noteBorder(
                AppColors.roastBrown,
                width: 1.5,
              ),
              errorBorder: _noteBorder(AppColors.dangerRed),
              focusedErrorBorder: _noteBorder(AppColors.dangerRed),
            ),
            style: AppFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: AppColors.textHeading,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({
    required this.quantity,
    required this.onMinus,
    required this.onPlus,
  });

  final int quantity;
  final VoidCallback onMinus;
  final VoidCallback onPlus;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.creamSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.subtleBorder),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          _StepperButton(
            icon: Icons.remove,
            tooltip: 'Kurangi jumlah',
            onTap: onMinus,
          ),
          SizedBox(
            width: 26,
            child: Text(
              '$quantity',
              textAlign: TextAlign.center,
              style: AppFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppColors.textHeading,
              ),
            ),
          ),
          _StepperButton(
            icon: Icons.add,
            tooltip: 'Tambah jumlah',
            onTap: onPlus,
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 32,
      height: 32,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(9),
          child: Tooltip(
            message: tooltip,
            child: Icon(icon, size: 17, color: AppColors.roastBrown),
          ),
        ),
      ),
    );
  }
}

class _PaymentSummaryCard extends StatelessWidget {
  const _PaymentSummaryCard({required this.provider});

  final KoffaProvider provider;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.creamSurface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.subtleBorder),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x0D2B1D17),
            blurRadius: 12,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            'RINCIAN PEMBAYARAN',
            style: AppFonts.eyebrow,
          ),
          const SizedBox(height: 12),
          _PaymentRow(
            label: 'Subtotal',
            value: formatRupiah(provider.subtotal),
          ),
          const SizedBox(height: 8),
          _PaymentRow(
            label: 'Pajak (10%)',
            value: formatRupiah(provider.taxAmount),
          ),
          const SizedBox(height: 12),
          const Divider(color: AppColors.subtleBorder),
          const SizedBox(height: 12),
          _PaymentRow(
            label: 'Total',
            value: formatRupiah(provider.totalAmount),
            emphasized: true,
          ),
        ],
      ),
    );
  }
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({
    required this.label,
    required this.value,
    this.emphasized = false,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final TextStyle labelStyle = emphasized
        ? AppFonts.paymentLabel
        : AppFonts.bodyMuted;
    final TextStyle valueStyle = emphasized
        ? AppFonts.totalAmount
        : AppFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: AppColors.textHeading,
          );

    return Row(
      children: <Widget>[
        Text(label, style: labelStyle),
        const Spacer(),
        Text(value, style: valueStyle),
      ],
    );
  }
}

class _MinOrderWarning extends StatelessWidget {
  const _MinOrderWarning({required this.provider});

  final KoffaProvider provider;

  @override
  Widget build(BuildContext context) {
    final String? tableId = provider.selectedTable?.id;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFDE8E8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x66C62828)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(
              Icons.warning_amber_rounded,
              size: 18,
              color: AppColors.dangerRed,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Kurang ${formatRupiah(provider.minOrderDeficit)} lagi${tableId == null ? '' : ' untuk memenuhi Minimum Order Meja $tableId'}.',
              style: AppFonts.minOrderStatus(
                AppColors.dangerRed,
              ).copyWith(height: 1.35),
            ),
          ),
        ],
      ),
    );
  }
}
