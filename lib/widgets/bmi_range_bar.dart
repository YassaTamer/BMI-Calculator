import 'package:flutter/material.dart';

class BMIRangeBar extends StatelessWidget {
  final double bmi;

  const BMIRangeBar({super.key, required this.bmi});

  @override
  Widget build(BuildContext context) {
    double minBMI = 10;
    double maxBMI = 40;
    double percentage = ((bmi - minBMI) / (maxBMI - minBMI)).clamp(0.0, 1.0);

    return LayoutBuilder(
      builder: (context, constraints) {
        double barWidth = constraints.maxWidth;
        double indicatorX = percentage * barWidth;

        int segments = 40;

        return Stack(
          alignment: Alignment.centerLeft,
          children: [
            Row(
              children: List.generate(segments, (index) {
                double ratio = index / segments;
                Color color;
                if (ratio < 0.25) {
                  color = const Color(0xff84CDEE); // Underweight
                } else if (ratio < 0.5) {
                  color = const Color(0xff78B060); // Normal
                } else if (ratio < 0.75) {
                  color = const Color(0xffFFDF32); // Overweight
                } else {
                  color = const Color(0xffF5554A); // Obese
                }

                return Expanded(
                  child: Container(
                    height: 12,
                    margin: const EdgeInsets.symmetric(horizontal: 1),
                    color: color,
                  ),
                );
              }),
            ),

            Positioned(
              left: indicatorX - 6,
              top: 0,
              child: Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black,
                  border: Border.all(color: Colors.white, width: 2),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
