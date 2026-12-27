import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../models/cafe_table.dart';
import '../providers/koffa_provider.dart';
import '../theme/app_theme.dart';
import '../utils/app_assets.dart';
import '../utils/currency_formatter.dart';
import '../widgets/asset_image_box.dart';

class ReservationScreen extends StatefulWidget {
  const ReservationScreen({super.key});

  @override
  State<ReservationScreen> createState() => _ReservationScreenState();
}

class _ReservationScreenState extends State<ReservationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  bool _isInitialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      final KoffaProvider provider = context.read<KoffaProvider>();
      _nameController.text = provider.customerName;
      _phoneController.text = provider.customerPhone;
      _isInitialized = true;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final KoffaProvider provider = context.read<KoffaProvider>();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: provider.arrivalDate,
      firstDate: DateTime(2024, 1, 1),
      lastDate: DateTime(2030, 12, 31),
    );
    if (picked != null) {
      provider.setArrivalDate(picked);
    }
  }

  Future<void> _pickTime() async {
    final KoffaProvider provider = context.read<KoffaProvider>();
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: provider.arrivalTime,
    );
    if (picked != null) {
      provider.setArrivalTime(picked);
    }
  }

  String _formatTime(TimeOfDay time) {
    final String hour = time.hour.toString().padLeft(2, '0');
    final String minute = time.minute.toString().padLeft(2, '0');
    return '$hour.$minute';
  }

  void _continueToMenu() {
    final bool isValid = _formKey.currentState?.validate() ?? false;
    final KoffaProvider provider = context.read<KoffaProvider>();

    if (!isValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lengkapi data pemesan terlebih dahulu.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (provider.selectedTable == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih meja yang tersedia terlebih dahulu.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    provider.updateCustomerName(_nameController.text.trim());
    FocusScope.of(context).unfocus();
    provider.setTabIndex(1);
  }

  @override
  Widget build(BuildContext context) {
    final KoffaProvider provider = context.watch<KoffaProvider>();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const _HeroBanner(),
          const SizedBox(height: 22),
          Text(
            'Mau duduk di mana?',
            style: AppFonts.sectionHeading,
          ),
          const SizedBox(height: 6),
          Text(
            'Tempat duduk nyaman, menantimu',
            style: AppFonts.reservationSubtitle,
          ),
          const SizedBox(height: 16),
          Row(
            children: <Widget>[
              Expanded(
                child: _PickerField(
                  label: 'Tanggal',
                  icon: Icons.calendar_today_outlined,
                  value: formatTanggalNumerik(provider.arrivalDate),
                  onTap: _pickDate,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _PickerField(
                  label: 'Jam Datang',
                  icon: Icons.access_time,
                  value: _formatTime(provider.arrivalTime),
                  onTap: _pickTime,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Row(
            children: <Widget>[
              Text(
                'Pilih Mejamu',
                style: AppFonts.sectionLabel,
              ),
              const Spacer(),
              Text(
                '• ${provider.availableTableCount} Tersedia',
                style: AppFonts.tableAvailability,
              ),
            ],
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: provider.tables.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 138,
            ),
            itemBuilder: (BuildContext context, int index) {
              final CafeTable table = provider.tables[index];
              return _TableCard(
                table: table,
                isSelected: provider.selectedTableId == table.id,
                onTap: table.isAvailable
                    ? () => provider.setSelectedTable(table.id)
                    : null,
              );
            },
          ),
          const SizedBox(height: 22),
          Form(
            key: _formKey,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const _FieldLabel('Nama Pemesan'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _nameController,
                        textCapitalization: TextCapitalization.words,
                        style: AppFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textHeading,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Masukkan nama',
                          hintStyle: AppFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textMuted,
                          ),
                        ),
                        onChanged: provider.updateCustomerName,
                        validator: (String? value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Nama wajib diisi';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const _FieldLabel('No WhatsApp'),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        style: AppFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textHeading,
                        ),
                        decoration: InputDecoration(
                          hintText: '08xxxxxxxxxx',
                          hintStyle: AppFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textMuted,
                          ),
                        ),
                        onChanged: provider.updateCustomerPhone,
                        validator: (String? value) {
                          final String digits = value?.trim() ?? '';
                          if (digits.isEmpty) {
                            return 'No WA wajib diisi';
                          }
                          if (digits.length < 10 || digits.length > 15) {
                            return 'No WA 10–15 digit';
                          }
                          return null;
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          _SummaryCard(
            selectedTable: provider.selectedTable,
            onContinue: _continueToMenu,
          ),
        ],
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        height: 178,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            // TODO ASSET: Masukkan file gambar hero_cafe.jpg ke folder kopikoffa/assets/images/
            const AssetImageBox(
              assetPath: AppAssets.heroCafe,
              placeholder: AssetPlaceholderStyle.banner,
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomLeft,
                  end: Alignment.topRight,
                  colors: <Color>[Color(0xCC2B1D17), Color(0x402B1D17)],
                ),
              ),
            ),
            Positioned(
              left: 20,
              right: 20,
              bottom: 18,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Jeda Kecil,\nCerita Besar.',
                    style: AppFonts.heroHeading,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Kopi Koffa Buka 24 Jam',
                    style: AppFonts.heroSubtext,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.label,
    required this.icon,
    required this.value,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.creamSurface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.subtleBorder),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                label,
                style: AppFonts.fieldCaption,
              ),
              const SizedBox(height: 6),
              Row(
                children: <Widget>[
                  Icon(icon, size: 18, color: AppColors.roastBrown),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      value,
                      overflow: TextOverflow.ellipsis,
                      style: AppFonts.inter(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textHeading,
                      ),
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

class _TableCard extends StatelessWidget {
  const _TableCard({
    required this.table,
    required this.isSelected,
    this.onTap,
  });

  final CafeTable table;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bool available = table.isAvailable;
    final Color statusColor = available
        ? AppColors.successGreen
        : AppColors.unavailableGrey;

    return Opacity(
      opacity: available ? 1 : 0.55,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.creamSurface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? AppColors.roastBrown
                    : AppColors.subtleBorder,
                width: isSelected ? 2 : 1,
              ),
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
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              table.id,
                              style: AppFonts.tableNumber,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${table.seats} Kursi',
                              style: AppFonts.tableMeta,
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '• ${table.status.label}',
                              style: AppFonts.tableMeta.copyWith(
                                color: statusColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: <Widget>[
                          Icon(
                            Icons.chair_outlined,
                            size: 22,
                            color: available
                                ? AppColors.roastBrown
                                : AppColors.unavailableGrey,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            table.zone.label,
                            style: AppFonts.tableMeta,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Min. Order : ${formatRupiah(table.minOrder)}',
                  style: AppFonts.tableMinOrder,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: AppFonts.inputLabel,
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.selectedTable,
    required this.onContinue,
  });

  final CafeTable? selectedTable;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final CafeTable? table = selectedTable;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.summarySurface,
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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const Padding(
                padding: EdgeInsets.only(top: 1),
                child: Icon(
                  Icons.check_circle_outline,
                  color: AppColors.espressoDark,
                  size: 22,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: table != null
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            'Meja ${table.id}',
                            style: AppFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textHeading,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${table.seats} Kursi',
                            style: AppFonts.inter(
                              fontSize: 11,
                              fontWeight: FontWeight.w400,
                              color: AppColors.textMuted,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Syarat Min.Order : ${formatRupiah(table.minOrder)}',
                            style: AppFonts.inputLabel,
                          ),
                        ],
                      )
                    : Text(
                        'Belum ada meja tersedia',
                        style: AppFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textHeading,
                        ),
                      ),
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  'Bebas Biaya\nReservasi',
                  textAlign: TextAlign.right,
                  style: AppFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppColors.espressoDark,
                    height: 1.3,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 54,
            child: ElevatedButton(
              onPressed: onContinue,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.roastBrown,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                textStyle: AppFonts.ctaButton,
              ),
              child: const Text('Lanjut pilih Menu →'),
            ),
          ),
        ],
      ),
    );
  }
}
