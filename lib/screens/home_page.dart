import 'package:flutter/material.dart';
import 'package:furneture_app/model/chairs_model.dart';
import 'package:furneture_app/screens/product_detalis.dart';
import 'package:furneture_app/screens/cart_page.dart';
import 'package:furneture_app/screens/profile_page.dart';
import 'package:furneture_app/screens/favorites_page.dart';
import 'package:furneture_app/model/seller.model.dart';
import 'package:furneture_app/widgets/custom_container.dart';
import 'package:furneture_app/widgets/custom_text.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:furneture_app/screens/product_detalis.dart';

// Main Home Page with Bottom Navigation
class MainHomePage extends StatefulWidget {
  const MainHomePage({super.key});

  @override
  State<MainHomePage> createState() => _MainHomePageState();
}

class _MainHomePageState extends State<MainHomePage> {
  int _selectedIndex = 2; // Default to Home tab

  // List of pages to show for each tab
  late final List<Widget> _pages = [
    // Profile Page
    const ProfilePage(),
    // Cart Page
    const CartPage(),
    // Home Page
    const HomePage(),
    // Favorites Page (uses global favoriteSellers list)
    FavoritesPage(
      favoriteItems: favoriteSellers,
      onBack: () {
        setState(() {
          _selectedIndex = 2; // Switch back to Home tab
        });
      },
    ),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xff416954),
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}

// Original Home Page Content
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

int selectContanier = -1;

List<String> categories = ['Chairs', 'Cupboard', 'Tables', 'Lamps'];
List<Product> Products = [
  Product(
    name: 'Modern Chair',
    image:
        'assets/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1.png',
    price: 1200,
    suptitle: 'Armchair',
    rate: '20%',
  ),
  Product(
    name: 'Minimalist Chair',
    image:
        'assets/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 1 (1).png',
    price: 800,
    suptitle: 'Armchair',
    rate: '15%',
  ),
  Product(
    name: 'Brown Chair',
    image: 'assets/images/Rectangle 35 (1).png',
    price: 900,
    suptitle: 'Armchair',
    rate: '13%',
  ),
];

List<Seller> Sellers = [
  Seller(
    name: 'Yellow Chair',
    image: 'assets/images/Rectangle 29.png',
    price: 10500.0,
    suptitle: 'Armchair',
    rate: '10%',
  ),
  Seller(
    name: 'Brown Chair',
    image: 'assets/images/Rectangle 35.png',
    price: 900,
    suptitle: 'Armchair',
    rate: '15%',
  ),
  Seller(
    name: 'Minimalist Chair',
    image:
        'assets/images/c7d2674006d4e14181d44a5ffd4a714b-removebg-preview 2.png',
    price: 800.0,
    suptitle: 'Armchair',
    rate: '15%',
  ),
];

// Original HomePage class
class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                text: 'Discover The Best\nFurniture..',
                size: 20,
                fontWeight: FontWeight.w600,
                textAlign: TextAlign.start,
              ),
              Container(
                height: 55,
                width: 55,
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xff416954)),
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(
                      'assets/images/c7699c438402da3eb0e2784061394b81c17241b9.png',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      body: Column(
        children: [
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              height: 52,
              width: 362,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: Colors.grey, width: 0.9),
              ),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  hintText: 'Search For Furniture',
                  hintStyle: GoogleFonts.inter(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(right: 250),
            child: CustomText(
              text: 'Categories',
              textAlign: TextAlign.start,
              size: 20,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  bool isSelected = selectContanier == index;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        print('you clicked on $index');
                        selectContanier = index;
                      });
                    },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 300),
                      width: 95,
                      height: 37,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: isSelected
                            ? Color(0xff416954)
                            : Color(0xffF2F2F2),
                      ),
                      child: Center(
                        child: Text(
                          categories[index],
                          style: GoogleFonts.inter(
                            color: isSelected
                                ? Colors.white
                                : Color(0xff416954),
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(width: 10),
                itemCount: categories.length,
              ),
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            height: 305,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: Products.length,
              separatorBuilder: (context, index) => SizedBox(width: 15),

              itemBuilder: (context, index) {
                final product = Products[index];
                return SizedBox(
                  width: 200,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetalis(
                            image: product.image,
                            rate: product.rate,
                            title: product.name,
                            subtitle: product.suptitle,
                            price: product.price.toInt().toString(),
                          ),
                        ),
                      );
                    },
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                      color: Colors.white,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(9),
                            child: Container(
                              height: 190,
                              width: 177,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Color(0xffE3E3E3),
                              ),
                              child: Column(
                                children: [
                                  Image.asset(
                                    height: 160,
                                    width: 130,
                                    product.image,
                                  ),
                                  Row(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          left: 10,
                                        ),
                                        child: CustomContainer(
                                          text: 'NEW',
                                          color: Colors.red,
                                        ),
                                      ),
                                      Spacer(),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          right: 10,
                                        ),
                                        child: CustomContainer(
                                          text: product.rate,
                                          color: Color(0xffF9C200),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: Text(
                              product.name,
                              style: GoogleFonts.inter(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 12),
                            child: Text(
                              product.suptitle,
                              style: GoogleFonts.roboto(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xff828282),
                              ),
                            ),
                          ),
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(left: 12),
                                child: Text(
                                  '₹${product.price.toInt()}',
                                  style: GoogleFonts.inter(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              SizedBox(width: 70),
                              CircleAvatar(
                                radius: 15,
                                backgroundColor: Color(0xff416954),
                                child: Icon(Icons.add, color: Colors.white),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(right: 250),
            child: CustomText(
              text: 'Best Seller',
              size: 20,
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.start,
            ),
          ),
          SizedBox(height: 23),
          SizedBox(
            height: 130,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: Sellers.length,
              separatorBuilder: (context, index) => SizedBox(width: 10),

              itemBuilder: (context, index) {
                final seller = Sellers[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetalis(
                          image: Sellers[index].image,
                          rate: Sellers[index].rate,
                          title: Sellers[index].name,
                          subtitle: Sellers[index].suptitle,
                          price: Sellers[index].price.toInt().toString(),
                        ),
                      ),
                    );
                  },
                  child: Container(
                    width: 250,
                    child: Card(
                      elevation: 0.1,
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 90,
                              height: 100,
                              decoration: BoxDecoration(
                                color: Color(0xffE3E3E3),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    seller.image,
                                    height: 50,
                                    fit: BoxFit.contain,
                                  ),
                                  SizedBox(height: 4),
                                  CustomContainer(
                                    text: seller.rate,
                                    color: Color(0xffF9C200),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    seller.name,
                                    style: GoogleFonts.inter(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 2),
                                  Text(
                                    seller.suptitle,
                                    style: GoogleFonts.inter(
                                      color: Color(0xff828282),
                                      fontSize: 11,
                                      fontWeight: FontWeight.w400,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Text(
                                        '₹${seller.price.toInt()}',
                                        style: GoogleFonts.inter(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      Spacer(),
                                      Container(
                                        width: 34,
                                        height: 34,
                                        decoration: BoxDecoration(
                                          color: Color(0xff416954),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          Icons.add,
                                          color: Colors.white,
                                          size: 18,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
