import 'package:flutter/material.dart';
import 'package:furneture_app/screens/home_page.dart' show MainHomePage;
import 'package:google_fonts/google_fonts.dart';

class On_Boarding extends StatelessWidget {
  const On_Boarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Image.asset('assets/images/unsplash_FkKClUPUURU.png'),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(right: 150),
            child: Text(
              'Enjoy Your Online',
              style: GoogleFonts.inter(
                fontSize: 26,
                color: Color(0xff243B31),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 250),
            child: Text(
              'Shopping',
              style: GoogleFonts.inter(
                fontSize: 26,
                color: Color(0xff243B31),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(right: 22),
            child: Text(
              'Browser through all categories and shop the best furniture',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Color(0xff676767),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 243),
            child: Text(
              'for your dream house',
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Color(0xff676767),
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const MainHomePage();
                  },
                ),
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 30),
              child: Container(
                width: 300,
                height: 50,
                decoration: BoxDecoration(
                  color: Color(0xff243B31),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(
                    'Get Started',
                    style: GoogleFonts.inter(color: Colors.white, fontSize: 17),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
