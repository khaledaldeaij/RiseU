class GpaCalculator {
  static Map <String, double> gradeMap = {
    "A+": 5.0,
    "A": 4.75,
    "B+": 4.5,
    "B": 4.0,
    "C+": 3.5,
    "C": 3.0,
    "D+": 2.5,
    "D": 2.0,
    "F": 1.0,
  };
   static double convertGrade(String grade) {
    return gradeMap[grade.toUpperCase()] ?? 0.0;
  }
  static double calculateCmulativeGpa ({
    required double oldGpa ,
    required int oldHours,
    required List<double> grades ,
    required List<int> hours , 
  })

  {
   double oldPoints = oldGpa * oldHours ;

   double newPoits = 0 ; 
   int newHours = 0 ;

   for (int i = 0 ; i < grades.length ; i++) {
    newPoits += grades[i] * hours[i];
    newHours += hours[i];
   }

   int totalHours = oldHours + newHours ;

   if(totalHours == 0) return 0 ;

   return (oldPoints + newPoits) / totalHours ;
  }
}