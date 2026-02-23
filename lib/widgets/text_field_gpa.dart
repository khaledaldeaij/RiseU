import 'package:flutter/material.dart';
import 'package:studentapp/colors/AppColors.dart';

class GpaTextField extends StatelessWidget {

  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;

  const GpaTextField({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding:  EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,

        style: TextStyle(
          color: AppColors.textPrimary,
        ),

        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            color: AppColors.textSecondary,
          ),

          filled: true,
          fillColor: const Color.fromARGB(255, 50, 27, 104),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: AppColors.primaryPurple,
              width: 2,
            ),
          ),
        ),
      ),
    );
  }
}