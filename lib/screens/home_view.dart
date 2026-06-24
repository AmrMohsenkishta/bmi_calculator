import 'package:bmi_calculator/constants.dart';
import 'package:bmi_calculator/screens/height_selector_card.dart';
import 'package:bmi_calculator/screens/result_view.dart';
import 'package:bmi_calculator/screens/widgets/bmi_input_card.dart';
import 'package:bmi_calculator/screens/widgets/gender_selection_card.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E21),
      appBar: AppBar(
        backgroundColor: kPrimaryColor,
        title: const Text(
          'BMI Calculator',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView( 
          child: Column(
            children: [
              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GenderSelectionCard(
                      title: 'FEMALE',
                      image: 'assets/female.png',
                    ),
                    GenderSelectionCard(title: 'MALE', image: 'assets/male.png'),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const HeightSelectorCard(),
              ),

              const SizedBox(height: 30),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    BmiInputCard(title: 'Weight', value: 20),
                    BmiInputCard(title: 'Age', value: 20),
                  ],
                ),
              ),

              const SizedBox(height: 40), 

              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const ResultView()),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 65,
                  decoration: const BoxDecoration(color: Color(0xFFF10606)),
                  child: const Center(
                    child: Text(
                      'CALCULATE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}