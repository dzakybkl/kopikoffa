import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/dummy_data.dart';
import '../models/menu_item.dart';
import '../providers/koffa_provider.dart';
import '../theme/app_theme.dart';
import '../utils/currency_formatter.dart';
import '../widgets/asset_image_box.dart';
import 'cart_screen.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  MenuCategory? _selectedCategory;

  void _selectCategory(MenuCategory? category) {
    if (_selectedCategory == category) return;
    setState(() {
      _selectedCategory = category;
    });
  }

  void _openCart() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const CartScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final KoffaProvider provider = context.watch<KoffaProvider>();
    final List<MenuItem> filteredMenu = dummyMenuItems
        .where(
          (MenuItem item) =>
              _selectedCategory == null || item.category == _selectedCategory,
        )
        .toList();

    return Stack(
      children: <Widget>[
        SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                'DAFTAR MENU',
                style: AppFonts.eyebrow,
              ),
              const SizedBox(height: 6),
              Text(
                'Teman ngopimu',
                style: AppFonts.pageHeading,
              ),
              const SizedBox(height: 6),
              Text(
                'Dari seduhan klasik hingga racikan khas Koffa.',
                style: AppFonts.bodyMuted,
              ),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: <Widget>[
                    _CategoryChip(
                      label: 'Semua',
                      selected: _selectedCategory == null,
                      onTap: () => _selectCategory(null),
                    ),
                    const SizedBox(width: 8),
                    _CategoryChip(
                      label: 'Kopi',
                      selected: _selectedCategory == MenuCategory.kopi,
                      onTap: () => _selectCategory(MenuCategory.kopi),
                    ),
                    const SizedBox(width: 8),
                    _CategoryChip(
                      label: 'Nonkopi',
                      selected: _selectedCategory == MenuCategory.nonkopi,
                      onTap: () => _selectCategory(MenuCategory.nonkopi),
                    ),
                    const SizedBox(width: 8),
                    _CategoryChip(
                      label: 'Camilan',
                      selected: _selectedCategory == MenuCategory.camilan,
                      onTap: () => _selectCategory(MenuCategory.camilan),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _MinOrderCard(provider: provider),
              const SizedBox(height: 18),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filteredMenu.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 222,
                ),
                itemBuilder: (BuildContext context, int index) {
                  final MenuItem item = filteredMenu[index];
                  return _MenuCard(
                    item: item,
                    quantity: provider.getItemQuantity(item),
                    onAdd: () => provider.tambahItem(item),
                  );
                },
              ),
            ],
          ),
        ),
        Positioned(
          left: 20,
          right: 20,
          bottom: 16,
          child: _CartFloatingBar(provider: provider, onTap: _openCart),
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.espressoDark : AppColors.creamSurface,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: selected
                  ? AppColors.espressoDark
                  : AppColors.subtleBorder,
            ),
          ),
          child: Text(
            label,
            style: AppFonts.categoryChip.copyWith(
              color: selected ? Colors.white : AppColors.espressoDark,
            ),
          ),
        ),
      ),
    );
  }
}

class _MinOrderCard extends StatelessWidget {
  const _MinOrderCard({required this.provider});

  final KoffaProvider provider;

  @override
  Widget build(BuildContext context) {
    final bool met = provider.isMinOrderMet;
    final Color statusColor = met
        ? AppColors.textSuccess
        : AppColors.dangerRed;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.minOrderBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.caramelAccent),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            'Min. Order Meja : ${formatRupiah(provider.minOrderTarget)}',
            style: AppFonts.inputLabel,
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: SizedBox(
              height: 9,
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  const ColoredBox(color: Color(0x33C48A5A)),
                  FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: provider.minOrderProgress,
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: <Color>[
                            AppColors.roastBrown,
                            AppColors.progressOrange,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '${formatRupiah(provider.totalAmount)}/${formatRupiah(provider.minOrderTarget)}',
              style: AppFonts.inter(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.textHeading,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(top: 1),
                child: Icon(
                  met ? Icons.check_circle : Icons.error_outline,
                  size: 16,
                  color: statusColor,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  met
                      ? 'Minimum Order Terpenuhi'
                      : 'Kurang ${formatRupiah(provider.minOrderDeficit)} lagi untuk memenuhi Minimum Order',
                  style: AppFonts.minOrderStatus(statusColor),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({
    required this.item,
    required this.quantity,
    required this.onAdd,
  });

  final MenuItem item;
  final int quantity;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Container(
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
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(15),
            ),
            child: SizedBox(
              height: 96,
              // TODO ASSET: Masukkan file gambar [nama_file] ke folder kopikoffa/assets/images/
              child: AssetImageBox(
                assetPath: item.imageAsset,
                fit: BoxFit.cover,
                placeholder: AssetPlaceholderStyle.menu,
              ),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.menuName,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.bodyMuted,
                  ),
                  const Spacer(),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          formatRupiah(item.price),
                          style: AppFonts.menuPrice,
                        ),
                      ),
                      const SizedBox(width: 6),
                      SizedBox(
                        width: 34,
                        height: 34,
                        child: Material(
                          color: AppColors.roastBrown,
                          borderRadius: BorderRadius.circular(10),
                          child: InkWell(
                            onTap: onAdd,
                            borderRadius: BorderRadius.circular(10),
                            child: Center(
                              child: Text(
                                quantity > 0 ? '$quantity' : '+',
                                style: AppFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CartFloatingBar extends StatelessWidget {
  const _CartFloatingBar({required this.provider, required this.onTap});

  final KoffaProvider provider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.espressoDark,
      borderRadius: BorderRadius.circular(18),
      elevation: 0,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          child: Row(
            children: <Widget>[
              const Icon(
                Icons.local_cafe,
                color: AppColors.creamSurface,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Lihat keranjang',
                      style: AppFonts.floatingTitle,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${provider.totalItemCount} item · ${formatRupiah(provider.subtotal)}',
                      style: AppFonts.floatingSubtext,
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward,
                color: AppColors.creamSurface,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
