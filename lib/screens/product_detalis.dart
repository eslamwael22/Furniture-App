import 'package:flutter/material.dart';
import 'package:furneture_app/screens/cart_page.dart';
import 'package:furneture_app/screens/favorites_page.dart';
import 'package:furneture_app/model/seller.model.dart';
import 'package:furneture_app/widgets/custom_container.dart';

class ProductDetalis extends StatefulWidget {
  const ProductDetalis({
    super.key,
    required this.image,
    required this.rate,
    required this.title,
    required this.subtitle,
    required this.price,
  });
  final String image;
  final String rate;
  final String title;
  final String subtitle;
  final String price;

  @override
  State<ProductDetalis> createState() => _ProductDetalisState();
}

class _ProductDetalisState extends State<ProductDetalis> {
  int counter = 1;

  int selectedColorIndex = 0;
  final List<Color> colors = [
    const Color(0xff243B31), // Dark Green
    const Color(0xff8E8E8E), // Gray
    const Color(0xffF9C200), // Yellow
    const Color(0xffE3E3E3), // Light Gray
  ];

  final List<String> colorNames = [
    'Dark Green',
    'Gray',
    'Yellow',
    'Light Gray',
  ];

  @override
  Widget build(BuildContext context) {
    final double priceValue = double.tryParse(widget.price) ?? 0.0;
    final double totalPrice = priceValue * counter;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Product Image Section
              Container(
                width: double.infinity,
                height: 400,
                color: const Color(0xffE3E3E3),
                child: Stack(
                  children: [
                    Center(
                      child: Image.asset(
                        widget.image,
                        width: 300,
                        height: 300,
                        fit: BoxFit.contain,
                      ),
                    ),
                    // Back button on the left
                    Positioned(
                      top: 50,
                      left: 20,
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: Color(0xff416954),
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                    // Favorite button on the right
                    Positioned(
                      top: 50,
                      right: 20,
                      child: IconButton(
                        icon: const Icon(
                          Icons.favorite_border,
                          color: Color(0xff416954),
                        ),
                        onPressed: () {
                          final favoriteItem = Seller(
                            name: widget.title,
                            image: widget.image,
                            price: double.tryParse(widget.price) ?? 0.0,
                            suptitle: widget.subtitle,
                            rate: widget.rate,
                          );

                          // Add to global favorites list if not already added
                          final exists = favoriteSellers.any(
                            (s) =>
                                s.name == favoriteItem.name &&
                                s.image == favoriteItem.image,
                          );
                          if (!exists) {
                            favoriteSellers.add(favoriteItem);
                          }

                          // Navigate to FavoritesPage showing all favorites
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FavoritesPage(
                                favoriteItems: favoriteSellers,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),

              // Product Details Section
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Title and Rating
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.title,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.left,
                          ),
                        ),
                        CustomContainer(
                          text: widget.rate,
                          color: const Color(0xffF9C200),
                        ),
                      ],
                    ),

                    const SizedBox(height: 8),

                    // Subtitle
                    Text(
                      widget.subtitle,
                      style: const TextStyle(
                        color: Color(0xff8E8E8E),
                        fontSize: 16,
                      ),
                      textAlign: TextAlign.left,
                    ),

                    const SizedBox(height: 8),

                    // Description
                    const Text(
                      'The simple and elegant shape makes it very suitable for those who want a minimalist room',
                      style: TextStyle(color: Color(0xff8E8E8E), fontSize: 16),
                      textAlign: TextAlign.left,
                    ),

                    const SizedBox(height: 16),

                    // Price
                    Text(
                      '\$${widget.price}',
                      style: const TextStyle(
                        color: Color(0xff416954),
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.left,
                    ),
                    SizedBox(height: 16),
                    Container(
                      width: 53,
                      height: 50,
                      child: Row(
                        children: [
                          Image.asset('assets/images/Rectangle 36.png'),
                          SizedBox(width: 7),
                          Image.asset('assets/images/Rectangle 37.png'),
                          SizedBox(width: 7),
                          Image.asset('assets/images/Rectangle 38.png'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Color and Quantity Section
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Color Selection
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Colors',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.left,
                              ),
                              const SizedBox(height: 12),
                              // Color Circles
                              Wrap(
                                spacing: 12,
                                runSpacing: 8,
                                textDirection: TextDirection.rtl,
                                children: List.generate(colors.length, (index) {
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedColorIndex = index;
                                      });
                                    },
                                    child: Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        color: colors[index],
                                        shape: BoxShape.circle,
                                        border: selectedColorIndex == index
                                            ? Border.all(
                                                color: const Color(0xff416954),
                                                width: 2,
                                              )
                                            : null,
                                      ),
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 10),
                              // Color Name
                              Text(
                                colorNames[selectedColorIndex],
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Color(0xff828282),
                                ),
                                textAlign: TextAlign.left,
                              ),
                            ],
                          ),
                        ),

                        // Quantity Selector
                        Container(
                          width: 150,
                          padding: const EdgeInsets.only(left: 15),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Center(
                                child: const Text(
                                  'Quantity',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.right,
                                ),
                              ),
                              const SizedBox(height: 9),
                              Container(
                                decoration: BoxDecoration(
                                  color: const Color(0xffF5F5F5),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.remove,
                                        size: 18,
                                        color: Color(0xff243B31),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          if (counter > 1) counter--;
                                        });
                                      },
                                    ),
                                    Text(
                                      '$counter',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.add,
                                        size: 18,
                                        color: Color(0xff243B31),
                                      ),
                                      onPressed: () {
                                        setState(() {
                                          counter++;
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                    GestureDetector(
                      onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const CartPage(),
                            ),
                          );
                      },
                      child: Container(
                        width: 100,
                        height: 50,
                        decoration: BoxDecoration(
                          color: const Color(0xff243B31),
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: Center(
                          child: Text(
                            'Add to Cart | \$${totalPrice.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
