const List<String> _namaHari = <String>[
  'Senin',
  'Selasa',
  'Rabu',
  'Kamis',
  'Jumat',
  'Sabtu',
  'Minggu',
];

const List<String> _namaBulan = <String>[
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'Mei',
  'Jun',
  'Jul',
  'Agu',
  'Sep',
  'Okt',
  'Nov',
  'Des',
];

String formatNumber(int value) {
  final bool isNegative = value < 0;
  final String digits = value.abs().toString();
  final StringBuffer buffer = StringBuffer();

  for (int i = 0; i < digits.length; i++) {
    final int remaining = digits.length - i;
    if (i > 0 && remaining % 3 == 0) {
      buffer.write('.');
    }
    buffer.write(digits[i]);
  }

  return '${isNegative ? '-' : ''}$buffer';
}

String formatRupiah(int value) => 'Rp${formatNumber(value)}';

String _duaDigit(int value) => value.toString().padLeft(2, '0');

String formatTanggalIndonesia(DateTime date) {
  final String hari = _namaHari[date.weekday - 1];
  final String bulan = _namaBulan[date.month - 1];
  return '$hari, ${_duaDigit(date.day)} $bulan ${date.year}';
}

String formatTanggalNumerik(DateTime date) {
  return '${_duaDigit(date.day)}/${_duaDigit(date.month)}/${date.year}';
}
