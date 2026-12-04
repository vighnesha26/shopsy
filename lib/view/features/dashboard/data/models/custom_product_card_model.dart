class CustomProductCardModel {
  final String title;
  final int price;
  final String imageString;
  final int weight;
  final int quantity;
  final bool isWishlisted;
  final bool isAddedToCart;
  final String subtitle;
  final String displayPrice;
  final String section;
  final String category;
  final String description;
  final String nutritionBadge;
  final double rating;
  final String? artworkKey;

  CustomProductCardModel({
    required this.title,
    required this.price,
    required this.imageString,
    required this.weight,
    this.quantity = 1,
    this.isWishlisted = false,
    this.isAddedToCart = false,
    this.subtitle = '',
    this.displayPrice = '',
    this.section = 'exclusive',
    this.category = 'fruits_veg',
    this.description = '',
    this.nutritionBadge = '100gr',
    this.rating = 5.0,
    this.artworkKey,
  });

  String get formattedSubtitle =>
      subtitle.isNotEmpty ? subtitle : '${weight}kg, Price';

  String get formattedPrice =>
      displayPrice.isNotEmpty ? displayPrice : '\$${(price / 15).toStringAsFixed(2)}';

  double get numericUnitPrice {
    final cleaned = displayPrice.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? price.toDouble();
  }

  String formatTotalPrice(int qty) {
    final currency = displayPrice.startsWith('₹') ? '₹' : '\$';
    final total = numericUnitPrice * qty;
    if (currency == '₹') {
      return '$currency${total.toStringAsFixed(0)}';
    }
    return '$currency${total.toStringAsFixed(2)}';
  }

  String get formattedDescription => description.isNotEmpty
      ? description
      : '$title are fresh, carefully sourced, and packed for peak quality. Great for everyday cooking and a balanced diet.';

  CustomProductCardModel copyWith({
    String? title,
    int? price,
    String? imageString,
    int? weight,
    int? quantity,
    bool? isWishlisted,
    bool? isAddedToCart,
    String? subtitle,
    String? displayPrice,
    String? section,
    String? category,
    String? description,
    String? nutritionBadge,
    double? rating,
    String? artworkKey,
  }) {
    return CustomProductCardModel(
      title: title ?? this.title,
      price: price ?? this.price,
      imageString: imageString ?? this.imageString,
      weight: weight ?? this.weight,
      quantity: quantity ?? this.quantity,
      isWishlisted: isWishlisted ?? this.isWishlisted,
      isAddedToCart: isAddedToCart ?? this.isAddedToCart,
      subtitle: subtitle ?? this.subtitle,
      displayPrice: displayPrice ?? this.displayPrice,
      section: section ?? this.section,
      category: category ?? this.category,
      description: description ?? this.description,
      nutritionBadge: nutritionBadge ?? this.nutritionBadge,
      rating: rating ?? this.rating,
      artworkKey: artworkKey ?? this.artworkKey,
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'price': price,
        'imageString': imageString,
        'weight': weight,
        'quantity': quantity,
        'isWishlisted': isWishlisted,
        'isAddedToCart': isAddedToCart,
        'subtitle': subtitle,
        'displayPrice': displayPrice,
        'section': section,
        'category': category,
        'description': description,
        'nutritionBadge': nutritionBadge,
        'rating': rating,
        'artworkKey': artworkKey,
      };

  factory CustomProductCardModel.fromJson(Map<String, dynamic> json) {
    return CustomProductCardModel(
      title: json['title'],
      price: json['price'],
      imageString: json['imageString'],
      weight: json['weight'],
      quantity: json['quantity'] ?? 1,
      isWishlisted: json['isWishlisted'] ?? false,
      isAddedToCart: json['isAddedToCart'] ?? false,
      subtitle: json['subtitle'] ?? '',
      displayPrice: json['displayPrice'] ?? '',
      section: json['section'] ?? 'exclusive',
      category: json['category'] ?? 'fruits_veg',
      description: json['description'] ?? '',
      nutritionBadge: json['nutritionBadge'] ?? '100gr',
      rating: (json['rating'] as num?)?.toDouble() ?? 5.0,
      artworkKey: json['artworkKey'],
    );
  }
}
