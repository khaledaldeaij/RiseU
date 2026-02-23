import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:studentapp/colors/AppColors.dart';
import 'package:studentapp/models/subject.dart';
import 'package:studentapp/service/subject_service.dart';

class SubjectScreen extends StatefulWidget{
  SubjectScreen({super.key});

  @override 
  State<SubjectScreen> createState() => _SubjectScreenState();
}

class _SubjectScreenState extends State<SubjectScreen> {
  List<Subject> subjects = [];
  bool isLoading = true ;

  final nameController = TextEditingController();
  final instructorController = TextEditingController();
  final hoursController = TextEditingController();
  final notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadSubjects();
  }

  Future<void> loadSubjects() async {
    subjects = await SubjectService().getSubjects();
    setState(() {
      isLoading = false;
    });
  }
Future<void> addSubject() async {
    if (nameController.text.isEmpty || hoursController.text.isEmpty) 
    return;
   int? hours = int.tryParse(hoursController.text);
   if (hours == null) return;
    await SubjectService().addSubject(
      subjectName: nameController.text ,
      hours: hours,
      instructor: instructorController.text.isEmpty ? null : instructorController.text ,
      notes: notesController.text.isEmpty ? null : notesController.text
    );
    nameController.clear();
    hoursController.clear();
    instructorController.clear();
    notesController.clear();

    loadSubjects();

}
 @override
  void dispose() {
    nameController.dispose();
    instructorController.dispose();
    hoursController.dispose();
    notesController.dispose();
    super.dispose();
  }

@override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color.fromARGB(0, 255, 254, 254),
      appBar: AppBar(title: Text("My Subjects / موادي" , style: TextStyle(color: Colors.white),),  backgroundColor: const Color.fromARGB(255, 0, 0, 0), iconTheme: IconThemeData(color: Colors.indigoAccent),),
      body: isLoading ? Center(child: CircularProgressIndicator()) 
      : ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: subjects.length +1,
        itemBuilder: (context , index) {
          if (index == 0) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                TextField(
                  controller: nameController,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText:"Subject Name / اسم المادة", 
                  ),
                ),
                SizedBox(height: 10) ,
                TextField(
                  controller: instructorController,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: "Instructor (Optional) / الأستاذ (اختياري)" ,
                  ),
                ),
                SizedBox(height: 10) ,

                TextField(
                  controller: hoursController,
                  style: TextStyle(color: Colors.white),
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Hours / الساعات" ,
                  ),
                ),
                SizedBox(height: 10) ,

                TextField(
                  controller: notesController,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    labelText: "Notes (Optional) / الملاحظات (اختياري)"
                  ),
                  maxLines: 2 ,
                ),
                SizedBox(height: 15) ,
                ElevatedButton(
              style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryPurple,   
  ),
               onPressed: addSubject,
               child: Text("Add Subject / اضف المادة" , style: TextStyle(color: Colors.white),),
                ), 
                SizedBox(height: 25,)
              ],
            );
          }
          var subject = subjects[index - 1] ;
          return Container(
            margin: EdgeInsets.only(bottom: 12),
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.textSecondary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subject.subjectName ,
                  style: TextStyle(
                    fontSize: 16 ,
                    fontWeight: FontWeight.bold
                  ),
                ),
                Text("${subject.hours} Hours"),
                if(subject.instructor !=null)
                Text("Dr: ${subject.instructor}"),
                if(subject.notes!=null) 
                Text("Notes: ${subject.notes}") ,
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: () async {
                      await SubjectService().deleteSubject(subject.id!);
                      loadSubjects();
                    },
                    icon: Icon(Icons.delete)),
                    
                    ),
                  ],
                ),
             );
           }
        )
    );
  }
}