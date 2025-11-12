import 'package:flutter/material.dart';
import 'package:note_app/core/constant/colors.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    this.istitle = true,
    required this.name,
    super.key,
    required this.controrller,
  });
  final bool istitle;
  final TextEditingController controrller;
  final String name;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value!.isEmpty) {
          return ('لا يمكن ان يكون هذا الحقل فارغاً ');
        }
        return null;
      },

      maxLines: istitle ? 1 : 5,
      controller: controrller,
      decoration: InputDecoration(
        hintText: name,
        contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: AppColors.primary),
        ),
        focusedBorder: (OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: AppColors.inversePrimary),
        )),
        errorBorder: (OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: AppColors.error),
        )),
        focusedErrorBorder: (OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: AppColors.error),
        )),
      ),
    );
  }
}
