import 'package:flutter_test/flutter_test.dart';
import 'package:kopikoffa/data/dummy_data.dart';
import 'package:kopikoffa/models/cafe_table.dart';
import 'package:kopikoffa/models/menu_item.dart';
import 'package:kopikoffa/providers/koffa_provider.dart';
import 'package:kopikoffa/utils/currency_formatter.dart';

void main() {
  group('format angka & tanggal', () {
    test('formatNumber dan formatRupiah memakai pemisah titik', () {
      expect(formatNumber(28000), '28.000');
      expect(formatRupiah(58300), 'Rp58.300');
      expect(formatNumber(0), '0');
    });

    test('format tanggal Indonesia', () {
      final DateTime date = DateTime(2026, 12, 7);
      expect(formatTanggalIndonesia(date), 'Senin, 07 Des 2026');
      expect(formatTanggalNumerik(date), '07/12/2026');
    });
  });

  group('KoffaProvider', () {
    test('state awal sesuai data dummy', () {
      final KoffaProvider provider = KoffaProvider();

      expect(provider.selectedTable?.id, '03');
      expect(provider.minOrderTarget, 50000);
      expect(provider.tables.where((CafeTable t) => t.isAvailable).length, 3);
      expect(provider.customerName, 'Yoga Kurniawan');
      expect(provider.customerPhone, '085912524632');
      expect(provider.currentTabIndex, 0);
    });

    test('riwayat awal #SL-015 tersedia', () {
      final KoffaProvider provider = KoffaProvider();

      expect(provider.orders, hasLength(1));
      final order = provider.latestOrder!;
      expect(order.code, '#SL-015');
      expect(formatTanggalIndonesia(order.date), 'Minggu, 06 Des 2026');
      expect(order.itemCount, 4);
      expect(order.subtotal, 109000);
      expect(order.tax, 10900);
      expect(order.total, 119900);
      expect(order.items[0].menu.name, 'Kopi Koffa Aren');
      expect(order.items[0].quantity, 3);
      expect(order.items[1].menu.name, 'Butter Croissant');
      expect(order.items[1].quantity, 1);
    });

    test('login mengisi nama pemesan hanya jika belum diubah', () {
      final KoffaProvider provider = KoffaProvider();

      provider.loginWithUsername('Budi');
      expect(provider.isLoggedIn, isTrue);
      expect(provider.customerName, 'Budi');

      provider.updateCustomerName('Nama Custom');
      provider.loginWithUsername('Siti');
      expect(provider.customerName, 'Nama Custom');
    });

    test('keranjang menghitung subtotal, pajak, total, dan minimum order', () {
      final KoffaProvider provider = KoffaProvider();
      final MenuItem kopi = dummyMenuItems.firstWhere(
        (MenuItem item) => item.name == 'Kopi Koffa Aren',
      );
      final MenuItem croissant = dummyMenuItems.firstWhere(
        (MenuItem item) => item.name == 'Butter Croissant',
      );

      provider.tambahItem(kopi);
      provider.tambahItem(croissant);

      expect(provider.totalItemCount, 2);
      expect(provider.subtotal, 53000);
      expect(provider.taxAmount, 5300);
      expect(provider.totalAmount, 58300);
      expect(provider.minOrderTarget, 50000);
      expect(provider.isMinOrderMet, isTrue);
      expect(provider.minOrderDeficit, 0);
      expect(provider.minOrderProgress, 1.0);
      expect(provider.getItemQuantity(kopi), 1);
    });

    test('checkout membuat #SL-024, menandai meja terisi, dan pindah tab', () {
      final KoffaProvider provider = KoffaProvider();
      final MenuItem kopi = dummyMenuItems.firstWhere(
        (MenuItem item) => item.name == 'Kopi Koffa Aren',
      );
      final MenuItem croissant = dummyMenuItems.firstWhere(
        (MenuItem item) => item.name == 'Butter Croissant',
      );

      provider.tambahItem(kopi);
      provider.tambahItem(croissant);
      provider.ubahCatatanItem(kopi, 'Less sugar');

      provider.completeCheckout();

      expect(provider.orders, hasLength(2));
      expect(provider.latestOrder?.code, '#SL-024');
      expect(provider.orders.last.code, '#SL-015');
      expect(provider.latestOrder?.itemCount, 2);
      expect(provider.latestOrder?.total, 58300);
      expect(provider.latestOrder?.items.first.notes, 'Less sugar');
      expect(
        provider.tables.firstWhere((CafeTable t) => t.id == '03').status,
        TableStatus.occupied,
      );
      expect(provider.cartItems, isEmpty);
      expect(provider.currentTabIndex, 2);

      provider.tambahItem(kopi);
      provider.tambahItem(croissant);
      provider.completeCheckout();
      expect(provider.latestOrder?.code, '#SL-025');
      expect(provider.orders, hasLength(3));
      expect(provider.orders.last.code, '#SL-015');
    });
  });
}
