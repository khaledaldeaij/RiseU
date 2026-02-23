import 'package:flutter/material.dart';
import 'package:studentapp/colors/AppColors.dart';
import 'package:studentapp/gpa_calculator.dart';
import 'package:studentapp/widgets/text_field_gpa.dart';
import 'package:studentapp/widgets/app_logo.dart';


class GpaScreen extends StatefulWidget{
  const GpaScreen ({super.key});

  @override 
    State<GpaScreen> createState() => _GpaScreenState();
}

class _GpaScreenState extends State<GpaScreen> {
  var oldGpaController = TextEditingController();
  var oldHoursController = TextEditingController();

  final List <TextEditingController> gradeControllers = List.generate(9, (_)=> TextEditingController());
  final List <TextEditingController> hoursControllers = List.generate(9, (_)=> TextEditingController());

  double cumulativeGPA = 0 ;

  void calculate () {
    double oldGpa = double.tryParse(oldGpaController.text) ?? 0 ;

    int oldHours = int.tryParse(oldHoursController.text) ?? 0 ;

    List<double> grades = [] ;
    List<int> hours = [] ;

    for(int i = 0 ; i < 9 ; i++){
      double grade = 
      GpaCalculator.convertGrade(gradeControllers[i].text);

      int subjectHours = int.tryParse(hoursControllers[i].text) ?? 0 ;

      grades.add(grade);
      hours.add(subjectHours);
    }

    double result = 
    GpaCalculator.calculateCmulativeGpa(
      oldGpa: oldGpa,
       oldHours: oldHours, 
       grades: grades,
        hours: hours
      );

      setState(() {
        cumulativeGPA = result ;
      });
  }

    void dispose() {

    oldGpaController.dispose();
    oldHoursController.dispose();

    for (int i = 0; i < gradeControllers.length; i++) {
      gradeControllers[i].dispose();
      hoursControllers[i].dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundBlack,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 40) ,
              Center(child: AppLogo(),),

              SizedBox(height: 30) ,

              GpaTextField(
                label: "Old GPA / المعدل السابق", 
                controller: oldGpaController ,
                keyboardType: TextInputType.number,
                ),
              SizedBox(height: 10) ,
              

              GpaTextField(
                label: "Old Hours / الساعات السابقة", 
                controller: oldHoursController ,
                keyboardType: TextInputType.number,
                ),
              SizedBox(height: 30) ,

              for(int i = 0 ;  i < 9 ; i++) ...[
                GpaTextField(
                  label: "Subject ${i+1} Grade (A+, A , B+...)", 
                  controller: gradeControllers[i] ,
                  ),

                  SizedBox(height: 8) ,

                  GpaTextField(
                    label: "Subject ${i + 1} Credit Hours", 
                    controller: hoursControllers[i] ,
                    keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 20) ,
              ],
              SizedBox(height: 10) ,

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryPurple ,
                  minimumSize: Size.fromHeight(55) ,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14) ,
                  ),
                ),
                onPressed: calculate,
                 child: Text(
                  "Calculate Cumulative GPA / احسب المعدل التراكمي"  ,
                  style: TextStyle(
                    color: Colors.white ,
                    fontWeight: FontWeight.bold,
                  ),
                 ),
                ),
                SizedBox(height: 30) ,

                 Center(
                child: Text(
                  cumulativeGPA.toStringAsFixed(2),
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

               SizedBox(height: 40),
            ],
          ),
        ),
        ),
    );
  }

  }


