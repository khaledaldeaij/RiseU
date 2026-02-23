import 'package:studentapp/screens/login_screen.dart';
import 'package:studentapp/service/auth_service.dart';
import 'package:studentapp/colors/AppColors.dart';
import 'package:flutter/material.dart';
import 'package:studentapp/widgets/app_logo.dart';
import 'package:studentapp/widgets/text_field_widget.dart';
import 'package:studentapp/extension/nav.dart';
import 'package:studentapp/screens/home_screen.dart';
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override 
    State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  var emailController = TextEditingController();
  var passwordController= TextEditingController();

@override
  void dispose () {
    emailController.dispose() ;
    passwordController.dispose();
    super.dispose();
  }
final AuthService authService = AuthService();
bool isLoading = false ;

  @override 
  Widget build (BuildContext context) {
    var height = MediaQuery.of(context).size.height;
   return Scaffold(
  backgroundColor: AppColors.backgroundBlack,
  body : SafeArea(
    child: SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 60) , 
          Center(child: AppLogo()) ,

          SizedBox(height: 40) ,

          Text(
  "Create Account",
  style: TextStyle(
    color: Colors.white,
    fontSize: 32,
    fontWeight: FontWeight.bold,
  ),
),
SizedBox(height: 4),
Text(
  "إنشاء الحساب",
  style: TextStyle(
    color: AppColors.primaryPurple,
    fontSize: 18,
    fontWeight: FontWeight.w500,
  ),
),
          SizedBox(height: 30) ,

          TextFieldWidget(
            hint: "Email", 
            icon: Icons.email,
             controller: emailController
            ),

            SizedBox(height: 16) ,

            TextFieldWidget(
              hint: "Password", 
              icon: Icons.lock,
               controller: passwordController,
               isPassword: true,
              ),

              SizedBox(height: 30) ,


              ElevatedButton(
              style: ElevatedButton.styleFrom(
    backgroundColor: AppColors.primaryPurple,   // لون الخلفية
  ),
  onPressed: isLoading
      ? null
      : () async {

          setState(() => isLoading = true);

          try {
            await authService.signUp(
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
  child:  Text("Sign up / إنشاء الحساب" , style: TextStyle(color:Colors.white , fontWeight: FontWeight.bold),),
),
       SizedBox(height: 10) ,

        TextButton(
                  onPressed: () async {
                    context.pushAndDelete(LoginScreen());
                  },
                  child: Text("have an account? login / لديك حساب ؟ سجل الدخول" , 
                  style: TextStyle(
                    fontWeight: FontWeight.bold ,
                    color: AppColors.primaryPurple,
                  ),),
                  
                ),

        ],
      
      ),
    )
    )
   );
  }
}
