class Category {
  final String id;
  final String name;
  final String icon;
  final bool active;

  const Category({
    required this.id,
    required this.name,
    required this.icon,
    this.active = true,
  });

  static const List<Category> defaults = [
    Category(id: '1', name: 'Tecnología', icon: 'devices'),
    Category(id: '2', name: 'Ropa', icon: 'checkroom'),
    Category(id: '3', name: 'Hogar', icon: 'home'),
    Category(id: '4', name: 'Vehículos', icon: 'directions_car'),
    Category(id: '5', name: 'Servicios', icon: 'build'),
    Category(id: '6', name: 'Otros', icon: 'more_horiz'),
  ];
}
