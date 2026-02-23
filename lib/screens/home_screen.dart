 import 'package:flutter/material.dart';
import 'package:studentapp/colors/AppColors.dart';
import 'package:studentapp/screens/subject_screen.dart';
import 'gpa_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_screen.dart';
import 'package:studentapp/widgets/app_logo.dart';

class HomeScreen extends StatelessWidget{
  const HomeScreen ({super.key});

  @override
  Widget build(BuildContext context) {
return Scaffold(
  backgroundColor: AppColors.backgroundBlack,
   appBar: AppBar(
    backgroundColor: AppColors.backgroundBlack,
    elevation: 0,
    actions: [
      IconButton(
        icon: const Icon(Icons.logout, color: Colors.white),
        onPressed: () async {
          await Supabase.instance.client.auth.signOut();

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
               builder: (_) => const LoginScreen(),
            ),
          );
        },
      ),
    ],
  ),

  body: SafeArea(
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 25),
      
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Center(child: AppLogo() ),
          
          SizedBox(height: 200) ,

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryPurple ,
              maximumSize: Size.fromHeight(55)
            ),
            onPressed: () {
              Navigator.push(
                context ,
                MaterialPageRoute(
                  builder: (_) => GpaScreen(),
                  ),
              );
            },
            child: Text(
              "GPA Calculator / حاسبة المعدل" ,
              style: TextStyle(
                color: Colors.white ,
                fontWeight: FontWeight.bold,
              ),
              ),
            ),

            SizedBox(height: 24) ,

             ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryPurple ,
              maximumSize: Size.fromHeight(55)
            ),
            onPressed: () {
              Navigator.push(
                context ,
                MaterialPageRoute(
                  builder: (_) => SubjectScreen(),
                  ),
              );
            },
            child: Text(
              "Add Subjects / اضافة مواد" ,
              style: TextStyle(
                color: Colors.white ,
                fontWeight: FontWeight.bold,
              ),
              ),
              
            ),
        ],
      ),
      )

    ),
);   
  }
}