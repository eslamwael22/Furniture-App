class Seller {
  final String name;
  final String image;
  final double price;
  final String suptitle;
  final String rate;

  Seller({
    required this.rate,
    required this.name,
    required this.image,
    required this.price,
    required this.suptitle,
  });
}

// Global list to store favorite sellers across the app
List<Seller> favoriteSellers = [];
