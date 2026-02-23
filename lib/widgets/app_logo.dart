import 'package:flutter/material.dart';
import 'package:studentapp/colors/AppColors.dart';

class AppLogo extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Center(
      child: ShaderMask(
        shaderCallback: (bounds) =>
            AppColors.primaryGradient.createShader(bounds),
        child: const Text(
          "RiseU",
          style: TextStyle(
            fontSize: 48,
            fontWeight: FontWeight.w300, 
            letterSpacing: 2,
            color: Colors.white,
          ),
        ),
      ),
    );

  }
}