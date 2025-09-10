import 'package:bmi/constant/colors.dart';
import 'package:flutter/material.dart';

class InfoItem extends StatelessWidget {
  const InfoItem({super.key, required this.label, required this.value});

  final String label;
  final dynamic value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            '$value',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.maleName,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              color: Color(0xffACACAC),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
