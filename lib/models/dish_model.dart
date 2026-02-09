class AddonModel {
  final int id;
  final String name;
  final String price;

  AddonModel({
    required this.id,
    required this.name,
    required this.price,
  });

  factory AddonModel.fromJson(Map<String, dynamic> json) {
    return AddonModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      price: json['price']?.toString() ?? '0',
    );
  }
}

class DishModel {
  final int id;
  final String name;
  final String price;
  final String currency;
  final int calories;
  final String description;
  final String imageUrl;
  final bool isVeg;
  final bool customizationsAvailable;
  final List<AddonModel> addons;

  DishModel({
    required this.id,
    required this.name,
    required this.price,
    required this.currency,
    required this.calories,
    required this.description,
    required this.imageUrl,
    required this.isVeg,
    required this.customizationsAvailable,
    required this.addons,
  });

  factory DishModel.fromJson(Map<String, dynamic> json) {
    final addonList = (json['addons'] as List? ?? [])
        .map((e) => AddonModel.fromJson(e))
        .toList();
    final addoncatList = json['addoncat'] as List? ?? [];

    return DishModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      price: json['price']?.toString() ?? '0',
      currency: json['currency'] ?? 'INR',
      calories: json['calories'] ?? 0,
      description: json['description'] ?? '',
      imageUrl: json['image_url'] ?? '',
      isVeg: json['is_veg'] ?? true,
      customizationsAvailable: json['customizations_available'] ??
          addonList.isNotEmpty ||
          addoncatList.isNotEmpty,
      addons: addonList,
    );
  }
}
