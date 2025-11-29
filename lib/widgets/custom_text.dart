import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    required this.size,
    required this.fontWeight,
    required this.textAlign,
  });
  final String text;
  final double size;
  final TextAlign textAlign;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontWeight: fontWeight,
        color: Color(0xff416954),
        fontSize: size,
      ),
    );
  }
}
