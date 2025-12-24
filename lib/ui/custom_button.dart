import 'package:calculator/core/colors/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String numberOfButton;
  final Color? backGroundColor;
  final Color? numberColor;
  final void Function(String value) onTap;
  const CustomButton({
    super.key,
    required this.numberOfButton,
    this.backGroundColor,
    this.numberColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: FloatingActionButton(
        backgroundColor: backGroundColor ?? AppColors.gray,
        onPressed: () {
          onTap(numberOfButton);
        },
        child: Text(
          numberOfButton,
          style: TextStyle(
            color: numberColor ?? AppColors.darkBlue,
            fontSize: 32,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
