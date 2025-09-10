import 'package:bmi/pages/resultPage.dart';
import 'package:bmi/widgets/custom_botton.dart';
import 'package:flutter/material.dart';

class InformationPage extends StatefulWidget {
  final String gender;
  const InformationPage({super.key, required this.gender});

  @override
  State<InformationPage> createState() => _InformationPageState();
}

class _InformationPageState extends State<InformationPage> {
  double height = 170;
  int weight = 50;
  int age = 20;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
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
            Spacer(flex: 2),
          ],
        ),
      ),

      body: Column(
        children: [
          SizedBox(height: 32),
          Center(
            child: Text(
              "Please Modify the values",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
            ),
          ),
          SizedBox(height: 64),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                child: Column(
                  children: [
                    SizedBox(height: 12),
                    Text(
                      "Weight (kg)",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xffACACAC),
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "$weight",
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              weight--;
                            });
                          },
                          child: Icon(
                            Icons.remove_circle_outline_sharp,
                            size: 38,
                          ),
                        ),
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              weight++;
                            });
                          },
                          child: Icon(Icons.add_circle_outline_sharp, size: 38),
                        ),
                        Spacer(),
                      ],
                    ),
                  ],
                ),
                height: 180,
                width: 170,
                decoration: BoxDecoration(
                  color: Color(0xff9D6F1F).withAlpha(64),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              SizedBox(width: 12),
              Container(
                child: Column(
                  children: [
                    SizedBox(height: 12),
                    Text(
                      "Age ",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xffACACAC),
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "$age",
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              age--;
                            });
                          },
                          child: Icon(
                            Icons.remove_circle_outline_sharp,
                            size: 38,
                          ),
                        ),
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              age++;
                            });
                          },
                          child: Icon(Icons.add_circle_outline_sharp, size: 38),
                        ),
                        Spacer(),
                      ],
                    ),
                  ],
                ),
                height: 180,
                width: 170,
                decoration: BoxDecoration(
                  color: Color(0xff9D6F1F).withAlpha(64),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ],
          ),
          SizedBox(height: 32),
          Container(
            decoration: BoxDecoration(
              color: Color(0xff9D6F1F).withAlpha(64),
              borderRadius: BorderRadius.circular(12),
            ),
            height: 200,
            width: 360,
            child: Column(
              children: [
                SizedBox(height: 12),
                Text(
                  "Height (cm) ",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xffACACAC),
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  "$height",
                  style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                ),
                Slider(
                  value: height,
                  max: 220,
                  min: 100,
                  label: height.round().toString(),
                  divisions: 120,
                  activeColor: const Color(0xff65B741),
                  inactiveColor: Colors.grey,
                  onChanged: (double value) {
                    setState(() {
                      height = value;
                    });
                  },
                ),
              ], 
            ),
          ),
          SizedBox(height: 32),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (context) => ResultPage(
                        weight: weight,
                        height: height,
                        age: age,
                        gender: widget.gender,
                      ),
                ),
              );
            },
            child: CustomButton(text: 'Calculate'),
          ),
        ],
      ),
    );
  }
}
