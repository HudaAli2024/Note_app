import 'package:flutter/material.dart';
import 'package:note_app/core/constant/colors.dart';

class CustomGeneralButton extends StatelessWidget {
  const CustomGeneralButton({
    super.key,
    required this.onPressed,
    required this.name,
  });
  final Function() onPressed;
  final String name;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      height: 50,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      textColor: AppColors.secondery,
      color: AppColors.primary,
      onPressed: onPressed,
      child: Text(name, style: TextStyle(fontSize: 20)),
    );
  }
}
