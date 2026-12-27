enum TableStatus {
  available,
  occupied;

  String get label => switch (this) {
    TableStatus.available => 'Tersedia',
    TableStatus.occupied => 'Sedang terisi',
  };
}

enum CafeZone {
  indoor,
  outdoor;

  String get label => switch (this) {
    CafeZone.indoor => 'Indoor',
    CafeZone.outdoor => 'Outdoor',
  };
}

class CafeTable {
  const CafeTable({
    required this.id,
    required this.seats,
    required this.zone,
    required this.status,
    required this.minOrder,
  });

  final String id;
  final int seats;
  final CafeZone zone;
  final TableStatus status;
  final int minOrder;

  bool get isAvailable => status == TableStatus.available;

  CafeTable copyWith({TableStatus? status}) {
    return CafeTable(
      id: id,
      seats: seats,
      zone: zone,
      status: status ?? this.status,
      minOrder: minOrder,
    );
  }
}
