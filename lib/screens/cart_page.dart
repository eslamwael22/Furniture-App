import 'package:flutter/material.dart';
import 'package:furneture_app/screens/home_page.dart';
import 'package:furneture_app/screens/product_detalis.dart';
import 'package:furneture_app/widgets/custom_container.dart';
import 'package:google_fonts/google_fonts.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

int counter = 0;

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 30),
            child: Row(
              children: [
                IconButton(
                  iconSize: 30,
                  icon: const Icon(Icons.arrow_back, color: Color(0xff416954)),
                  onPressed: () => Navigator.pop(context),
                ),
                SizedBox(width: 110),
                Text(
                  'Cart',
                  style: TextStyle(
                    color: Color(0xff416954),
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
                SizedBox(width: 102),
                IconButton(
                  iconSize: 30,
                  icon: const Icon(Icons.delete, color: Color(0xff416954)),
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 520,
            child: ListView.separated(
              scrollDirection: Axis.vertical,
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
                                      Row(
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
                                                if (counter > 0) counter--;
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
