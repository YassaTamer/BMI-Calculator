import 'package:bmi/constant/colors.dart';
import 'package:bmi/pages/informationPage.dart';
import 'package:bmi/widgets/custom_botton.dart';
import 'package:bmi/widgets/gender_widget.dart';
import 'package:flutter/material.dart';

class GenderPage extends StatefulWidget {
  const GenderPage({super.key});

  @override
  State<GenderPage> createState() => _GenderPageState();
}

class _GenderPageState extends State<GenderPage> {
  String? isSelected;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "BMI ",
              style: TextStyle(
                color: Color(0xFFFFB534),
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              "Calculator ",
              style: TextStyle(
                color: Color(0xFF65B741),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),

      body: Column(
        children: [
          SizedBox(height: 32),
          Center(
            child: Text(
              "Please choose your gender",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
          ),
          SizedBox(height: 64),

          GenderWidget(
            gender: "Male",
            iconPath: 'assets/Group.png',
            color: AppColors.maleCardBackground,
            isSelected: isSelected == 'Male',
            onTap: () {
              setState(() {
                isSelected = 'Male';
              });
            },
          ),
          SizedBox(height: 16),
          GenderWidget(
            gender: 'Female',
            iconPath: "assets/Group (1).png",
            color: AppColors.femaleCardBackground,
            isSelected: isSelected == 'Female',
            onTap: () {
              setState(() {
                isSelected = 'Female';
              });
            },
          ),
          SizedBox(height: 32),
          GestureDetector(
            onTap: () {
              if (isSelected != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => InformationPage(gender: isSelected!),
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Please select your gender first")),
                );
              }
            },
            child: CustomButton(text: 'Continue'),
          ),
        ],
      ),
    );
  }
}
