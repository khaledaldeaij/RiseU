import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:studentapp/colors/AppColors.dart';

class TextFieldWidget extends StatelessWidget {
  final String hint ;
  final IconData icon ; 
  final bool isPassword ;
  final TextEditingController controller ;

  TextFieldWidget ({
    super.key ,
    required this.hint ,
    required this.icon ,
    required this.controller ,
    this.isPassword = false 

  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      style:  TextStyle(color: AppColors.textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle:  TextStyle(color: AppColors.textSecondary),

        prefixIcon: Icon(icon ,
        color: AppColors.primaryPurple,
        ),

        filled: true,
        fillColor:  const Color.fromARGB(255, 46, 15, 117),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}