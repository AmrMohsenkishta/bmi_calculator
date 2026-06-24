import 'package:bmi_calculator/constants.dart';
import 'package:flutter/material.dart';

class HeightSelectorCard extends StatelessWidget {
  const HeightSelectorCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
      decoration: BoxDecoration(
        color: kPrimaryColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: 'HIEGHT',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                TextSpan(
                  text: ' CM',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
              activeTrackColor: Colors.purple,
              inactiveTrackColor: Colors.purple.withOpacity(.3),
              thumbColor: Colors.red,
              overlayColor: Colors.transparent,
            ),
            child: Slider(value: 30, min: 0, max: 100, onChanged: (value) {}),
          ),
        ],
      ),
    );
  }
}
