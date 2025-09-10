import 'package:bmi/constant/colors.dart';
import 'package:flutter/material.dart';

class GenderWidget extends StatelessWidget {
  const GenderWidget({
    super.key,
    required this.gender,
    required this.iconPath,
    required this.color,
    required this.isSelected,
    required this.onTap,
  });

  final String gender;
  final String iconPath;
  final Color color;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        decoration: BoxDecoration(
          border:
              isSelected
                  ? Border.all(color: AppColors.selectedBorder, width: 3)
                  : Border.all(
                    color:
                        gender == 'Female'
                            ? AppColors.femaleCardBackground
                            : AppColors.maleCardBackground,
                  ),
          borderRadius: BorderRadius.circular(12),
          color:
              gender == 'Female'
                  ? AppColors.femaleCardBackground
                  : AppColors.maleCardBackground,
        ),
        height: 180,
        width: 340,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(flex: 3),

            Text(
              gender,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color:
                    gender == 'Female'
                        ? AppColors.femaleName
                        : AppColors.maleName,
              ),
            ),
            Spacer(flex: 4),
            Image.asset(iconPath),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
