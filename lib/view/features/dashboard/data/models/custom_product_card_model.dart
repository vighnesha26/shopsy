
class CustomProductCardModel {
  final String title;
  final int price;
  final String imageString;
  final int weight;
  final int quantity;
  final bool isWishlisted;
  final bool isAddedToCart;

  CustomProductCardModel({
    required this.title,
    required this.price,
    required this.imageString,
    required this.weight,this.quantity=1,
    this.isWishlisted = false,
    this.isAddedToCart = false,
  });

  Map<String, dynamic> toJson() => {
    "title": title,
    "price": price,
    "imageString": imageString,
    "weight": weight,
    "quantity":quantity,
    "isWishlisted": isWishlisted,
    "isAddedToCart": isAddedToCart,
  };

  factory CustomProductCardModel.fromJson(Map<String, dynamic> json) {
    return CustomProductCardModel(
      title: json["title"],
      price: json["price"],
      imageString: json["imageString"],
      weight: json["weight"],
      quantity: json["quantity"]??1,
      isWishlisted: json["isWishlisted"] ?? false,
      isAddedToCart: json["isAddedToCart"] ?? false,
    );
  }
}
