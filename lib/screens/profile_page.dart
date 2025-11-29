import 'package:flutter/material.dart';
import 'package:furneture_app/widgets/custom_card.dart';
import 'package:furneture_app/widgets/custom_text.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff9f8f8),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 300,
            color: const Color(0xffFFFFFF),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // العنوان فوق
                const Positioned(
                  top: 60,
                  child: CustomText(
                    text: 'My Profile',
                    size: 22,
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.center,
                  ),
                ),

                Positioned(
                  top: 100,
                  child: CircleAvatar(
                    radius: 50,
                    child: Image.asset('assets/images/Group 24.png', width: 80),
                  ),
                ),

                const Positioned(
                  top: 210,
                  child: CustomText(
                    text: 'Richard Dan',
                    size: 22,
                    fontWeight: FontWeight.w600,
                    textAlign: TextAlign.center,
                  ),
                ),
                const Positioned(
                  left: 150,

                  width: 130,
                  top: 250,
                  child: CustomText(
                    text: 'richarddan11@gmail.com',
                    size: 9,
                    fontWeight: FontWeight.w400,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(right: 270),
            child: Text(
              'Account',
              style: GoogleFonts.inter(
                fontSize: 18,
                color: Color(0xff828282),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          CustomCard(
            text: 'Settings',
            icon: Icons.delete_rounded,
            color: Color(0xffD9D9D9),
          ),
          CustomCard(
            text: 'Notification',
            icon: Icons.notifications_on,
            color: Color(0xff1B94A1),
          ),
          CustomCard(
            text: 'Older History',
            icon: Icons.alarm_add,
            color: Color(0xffFD9F12),
          ),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(right: 270),
            child: Text(
              'Account',
              style: GoogleFonts.inter(
                fontSize: 18,
                color: Color(0xff828282),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          CustomCard(
            text: 'Privacy & policy',
            icon: Icons.lock_clock_outlined,
            color: Color(0xff008BD9),
          ),
          CustomCard(
            text: 'Condition',
            icon: Icons.history,
            color: Color(0xffFFCC471A),
          ),
          CustomCard(
            text: 'Log Out',
            icon: Icons.logout,
            color: Color(0xffF445451A),
          ),
        ],
      ),
    );
  }
}
