enum MenuCategory {
  kopi('Kopi'),
  nonkopi('Nonkopi'),
  camilan('Camilan');

  const MenuCategory(this.label);

  final String label;
}

class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.imageAsset,
  });

  final String id;
  final String name;
  final MenuCategory category;
  final String description;
  final int price;
  final String imageAsset;
}
