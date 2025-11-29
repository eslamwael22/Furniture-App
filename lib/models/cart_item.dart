class CartItem {
  final String id;
  final String name;
  final String image;
  final double price;
  final String description;
  int quantity;

  CartItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.description,
    this.quantity = 1,
  });
}
