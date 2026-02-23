import 'package:studentapp/screens/signup_screen.dart';
import 'package:studentapp/service/auth_service.dart';
import 'package:studentapp/colors/AppColors.dart';
import 'package:flutter/material.dart';
import 'package:studentapp/widgets/app_logo.dart';
import 'package:studentapp/widgets/text_field_widget.dart';
import 'package:studentapp/extension/nav.dart';
import 'package:studentapp/screens/home_screen.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  final AuthService authService = AuthService();
  bool isLoading = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBlack,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:  EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

               SizedBox(height: 60),
               Center(child: AppLogo()),

               SizedBox(height: 40),

               Text(
                "Welcome Back",
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 40,
                  fontWeight: FontWeight.w200,
                ),
              ),

               SizedBox(height: 30),

              TextFieldWidget(
                hint: "Email",
                icon: Icons.email,
                controller: emailController,
              ),

               SizedBox(height: 16),

              TextFieldWidget(
                hint: "Password",
                icon: Icons.lock,
                controller: passwordController,
                isPassword: true,
              ),

               SizedBox(height: 30),

              ElevatedButton(
                        style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.primaryPurple,   
  ),
                onPressed: isLoading
                    ? null
                    : () async {

                        setState(() => isLoading = true);

                        try {
                          await authService.login(
                            email: emailController.text.trim(),
                            password: passwordController.text.trim(),
                          );
                         context.pushAndDelete(HomeScreen());
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Error: $e"),
                            ),
                          );
                        }

                        setState(() => isLoading = false);
                      },
                  child:  Text("Login / تسجيل الدخول" , style: TextStyle(color :Colors.white,),

              ),
              ),

               SizedBox(height: 10) ,

        TextButton(
                  onPressed: () async {
                    context.pushAndDelete(SignupScreen());
                  },
                  child: Text("don't have an account? signup / ليس لديك حساب ؟ انشاء الحساب" ,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryPurple
                  ),
                  ),
                ),

                SizedBox(height: 50) ,

                Text(
                "              طريقك لحياة جامعية أيسر  \n           Organize Your Semester" ,
                style: TextStyle(
                  color: AppColors.accentGlow,
                  fontSize: 20 ,
                  fontWeight: FontWeight.w200 ,
                  
                ),
                ),

            ],
          ),
        ),
      ),
      
    );
  }
  
}
