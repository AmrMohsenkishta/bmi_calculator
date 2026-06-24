import 'package:bmi_calculator/constants.dart';
import 'package:flutter/material.dart';

class BmiInputCard extends StatelessWidget {
  const BmiInputCard({super.key, required this.title, required this.value});

  final String title;

  final int value;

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
          Text(
            title,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 15),

          Text(
            value.toString(),
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add_circle, color: Colors.white, size: 30),

              const SizedBox(width: 10),

              Icon(Icons.remove_circle, color: Colors.white, size: 30),
            ],
          ),
        ],
      ),
    );
  }
}
