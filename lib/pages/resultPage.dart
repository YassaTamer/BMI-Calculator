import 'package:bmi/constant/colors.dart';
import 'package:bmi/widgets/bmi_range_bar.dart';
import 'package:bmi/widgets/custom_botton.dart';
import 'package:bmi/widgets/info_item.dart';
import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  const ResultPage({
    super.key,
    required this.weight,
    required this.height,
    required this.age,
    required this.gender,
  });
  final int weight;
  final double height;
  final int age;
  final String gender;
  double get bmi => weight / ((height / 100) * (height / 100));
  String get bmiRounded => bmi.toStringAsFixed(1);

  String get bmiCategory {
    if (bmi < 18.5)
      return "Underweight";
    else if (bmi < 24.9)
      return "Normal";
    else if (bmi < 29.9)
      return "Overweight";
    else
      return "Obese";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          decoration: BoxDecoration(
            color: Color(0xff78B060).withAlpha(74),
            borderRadius: BorderRadius.circular(12),
          ),
          height: 480,
          width: 420,
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(height: 12),
              Text(
                "Your BMI",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 16),
              Text(
                bmiRounded,
                style: TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  color: AppColors.maleName,
                ),
              ),
              SizedBox(height: 16),
              BMIRangeBar(bmi: bmi),
              SizedBox(height: 22),

              Row(
                children: [
                  InfoItem(label: 'Weight', value: weight),
                  InfoItem(label: 'height', value: height.toInt()),
                  InfoItem(label: 'Age', value: age),
                  InfoItem(label: 'Gender', value: gender),
                ],
              ),
              SizedBox(height: 24),
              Text(
                bmiCategory,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 64),
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: CustomButton(text: 'Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
