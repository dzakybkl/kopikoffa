import '../models/cafe_table.dart';
import '../models/menu_item.dart';
import '../utils/app_assets.dart';

const List<CafeTable> dummyTables = <CafeTable>[
  CafeTable(
    id: '01',
    seats: 2,
    zone: CafeZone.indoor,
    status: TableStatus.available,
    minOrder: 30000,
  ),
  CafeTable(
    id: '02',
    seats: 2,
    zone: CafeZone.outdoor,
    status: TableStatus.occupied,
    minOrder: 30000,
  ),
  CafeTable(
    id: '03',
    seats: 4,
    zone: CafeZone.indoor,
    status: TableStatus.available,
    minOrder: 50000,
  ),
  CafeTable(
    id: '04',
    seats: 4,
    zone: CafeZone.outdoor,
    status: TableStatus.available,
    minOrder: 50000,
  ),
  CafeTable(
    id: '05',
    seats: 6,
    zone: CafeZone.indoor,
    status: TableStatus.occupied,
    minOrder: 80000,
  ),
  CafeTable(
    id: '06',
    seats: 6,
    zone: CafeZone.outdoor,
    status: TableStatus.occupied,
    minOrder: 80000,
  ),
];

const List<MenuItem> dummyMenuItems = <MenuItem>[
  MenuItem(
    id: 'kopi_koffa_aren',
    name: 'Kopi Koffa Aren',
    category: MenuCategory.kopi,
    description: 'Espreso, susu & gula aren',
    price: 28000,
    imageAsset: AppAssets.menuKopiKoffaAren,
  ),
  MenuItem(
    id: 'karamel_latte',
    name: 'Karamel Latte',
    category: MenuCategory.kopi,
    description: 'Espreso & karamel',
    price: 34000,
    imageAsset: AppAssets.menuKaramelLatte,
  ),
  MenuItem(
    id: 'matcha_latte',
    name: 'Matcha Latte',
    category: MenuCategory.nonkopi,
    description: 'Matcha & susu segar',
    price: 32000,
    imageAsset: AppAssets.menuMatchaLatte,
  ),
  MenuItem(
    id: 'butter_croissant',
    name: 'Butter Croissant',
    category: MenuCategory.camilan,
    description: 'Renyah, harum mentega',
    price: 25000,
    imageAsset: AppAssets.menuButterCroissant,
  ),
];
