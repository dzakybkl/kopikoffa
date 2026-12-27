import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/order_record.dart';
import '../providers/koffa_provider.dart';
import '../theme/app_theme.dart';
import '../utils/currency_formatter.dart';

class QrisDialog extends StatefulWidget {
  const QrisDialog({super.key});

  @override
  State<QrisDialog> createState() => _QrisDialogState();
}

class _QrisDialogState extends State<QrisDialog> {
  static const int _initialSeconds = 19 * 60 + 59;

  int _remainingSeconds = _initialSeconds;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (Timer timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_remainingSeconds <= 0) {
        timer.cancel();
        return;
      }
      setState(() {
        _remainingSeconds -= 1;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _formatRemaining() {
    final int minutes = _remainingSeconds ~/ 60;
    final int seconds = _remainingSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  void _showDownloaded() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('QRIS berhasil diunduh'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _checkPaymentStatus() {
    final KoffaProvider provider = context.read<KoffaProvider>();
    final int orderCountBefore = provider.orders.length;
    provider.completeCheckout();

    if (provider.orders.length == orderCountBefore) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pesanan belum dapat diproses.'),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final OrderRecord newOrder = provider.orders.first;
    Navigator.of(context).pop<OrderRecord>(newOrder);
  }

  @override
  Widget build(BuildContext context) {
    final KoffaProvider provider = context.watch<KoffaProvider>();

    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.warmLatte,
            borderRadius: BorderRadius.circular(16),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                color: Color(0x332B1D17),
                blurRadius: 24,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.timerPink,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'Sisa Waktu : ${_formatRemaining()}',
                      style: AppFonts.timer,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'PT Kopi Koffa',
                  textAlign: TextAlign.center,
                  style: AppFonts.qrisTitle,
                ),
                const SizedBox(height: 4),
                Text(
                  'Nominal : ${formatRupiah(provider.totalAmount)}',
                  textAlign: TextAlign.center,
                  style: AppFonts.qrisNominal,
                ),
                const SizedBox(height: 12),
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.subtleBorder),
                    ),
                    child: SizedBox(
                      width: 180,
                      height: 180,
                      child: CustomPaint(
                        painter: _QrCodePainter(seed: provider.totalAmount),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Unduh QRIS, lalu unggah di aplikasi m-banking atau e-wallet pilihanmu.',
                  textAlign: TextAlign.center,
                  style: AppFonts.infoMuted.copyWith(height: 1.4),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _showDownloaded,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.roastBrown,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: AppFonts.qrisButton(Colors.white),
                    ),
                    child: const Text('Download QRIS'),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 48,
                  child: OutlinedButton(
                    onPressed: _checkPaymentStatus,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: AppColors.creamSurface,
                      foregroundColor: Colors.black,
                      side: const BorderSide(color: AppColors.espressoDark),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      textStyle: AppFonts.qrisButton(Colors.black),
                    ),
                    child: const Text('Cek Status Pembayaran'),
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

class _QrCodePainter extends CustomPainter {
  _QrCodePainter({required this.seed});

  final int seed;

  static const int _modules = 25;

  @override
  void paint(Canvas canvas, Size size) {
    final double cell = size.width / _modules;
    final Paint blackPaint = Paint()..color = Colors.black;
    final Paint whitePaint = Paint()..color = Colors.white;

    int state = (seed * 2654435761 + 12345) & 0x7FFFFFFF;
    bool nextBit() {
      state = (state * 1103515245 + 12345) & 0x7FFFFFFF;
      return ((state >> 16) & 1) == 1;
    }

    bool isReserved(int row, int col) {
      final bool topLeft = row < 8 && col < 8;
      final bool topRight = row < 8 && col >= _modules - 8;
      final bool bottomLeft = row >= _modules - 8 && col < 8;
      return topLeft || topRight || bottomLeft;
    }

    bool isTiming(int row, int col) {
      final bool horizontal =
          row == 6 && col >= 8 && col <= _modules - 9;
      final bool vertical =
          col == 6 && row >= 8 && row <= _modules - 9;
      return horizontal || vertical;
    }

    for (int row = 0; row < _modules; row++) {
      for (int col = 0; col < _modules; col++) {
        if (isReserved(row, col)) {
          continue;
        }
        if (isTiming(row, col)) {
          if ((row + col).isEven) {
            canvas.drawRect(
              Rect.fromLTWH(col * cell, row * cell, cell, cell),
              blackPaint,
            );
          }
          continue;
        }
        if (nextBit()) {
          canvas.drawRect(
            Rect.fromLTWH(col * cell, row * cell, cell, cell),
            blackPaint,
          );
        }
      }
    }

    const List<List<int>> finderOrigins = <List<int>>[
      <int>[0, 0],
      <int>[0, _modules - 7],
      <int>[_modules - 7, 0],
    ];

    for (final List<int> origin in finderOrigins) {
      final int row = origin[0];
      final int col = origin[1];
      canvas.drawRect(
        Rect.fromLTWH(col * cell, row * cell, 7 * cell, 7 * cell),
        blackPaint,
      );
      canvas.drawRect(
        Rect.fromLTWH((col + 1) * cell, (row + 1) * cell, 5 * cell, 5 * cell),
        whitePaint,
      );
      canvas.drawRect(
        Rect.fromLTWH((col + 2) * cell, (row + 2) * cell, 3 * cell, 3 * cell),
        blackPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _QrCodePainter oldDelegate) {
    return oldDelegate.seed != seed;
  }
}
