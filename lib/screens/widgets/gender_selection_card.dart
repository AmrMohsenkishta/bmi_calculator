import 'package:bmi_calculator/constants.dart';
import 'package:flutter/material.dart';

class GenderSelectionCard extends StatelessWidget {
  const GenderSelectionCard({
    super.key,
    required this.title,
    required this.image,
  });

  final String title;

  final String image;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 165,
      width: 150,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: kPrimaryColor,
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 62, width: 68),

          const SizedBox(height: 15),

          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
