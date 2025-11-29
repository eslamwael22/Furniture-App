import 'package:flutter/material.dart';
import 'package:furneture_app/widgets/custom_text.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({
    super.key,
    required this.text,
    required this.icon,
    required this.color,
  });
  final String text;
  final IconData icon;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        color: Color(0xfff9f8f8),
        elevation: 0,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(color.hashCode),
                  borderRadius: BorderRadius.circular(9),
                ),
                width: 42,
                height: 42,

                child: Icon(icon, color: Color(0xff416954)),
              ),
            ),
            SizedBox(width: 20),
            CustomText(
              text: text,
              size: 15,
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.start,
            ),
            SizedBox(width: 140),
            Icon(Icons.arrow_forward_ios, color: Color(0xff416954)),
          ],
        ),
      ),
    );
  }
}
