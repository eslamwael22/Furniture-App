class Product {
  final String name;
  final String image;
  final double price;
  final String suptitle;
  final String rate;

  Product({
    required this.rate,
    required this.name,
    required this.image,
    required this.price,
    required this.suptitle,
  });

  void operator [](int other) {}
}
