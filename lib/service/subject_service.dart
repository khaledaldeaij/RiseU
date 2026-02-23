import '../../models/subject.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SubjectService {
  final supabase = Supabase.instance.client;

  Future <List<Subject>> getSubjects () async {

    final user = supabase.auth.currentUser;

    final data = await supabase.from("subjects").select().eq("user_id", user!.id);

    List <Subject> subjectList = [];

    for (var element in  data) {
     Subject subject = Subject.fromJson(element);
     subjectList.add(subject) ;
    }
    return subjectList ;
    
  }
  addSubject ({required String subjectName , required int hours ,  String? instructor,String? notes}) async {
   final user = supabase.auth.currentUser;
    await supabase.from("subjects").insert(
    {
      "user_id": user!.id ,
      "subject_name" : subjectName ,
      "hours" : hours ,
      "instructor" : instructor ,
      "notes" : notes ,


   }
    );
  }

  updateSubject ({required String subjectName , required int hours ,  String? instructor,String? notes, required String id , required int cardColor}) async {
        final user = supabase.auth.currentUser;
    await supabase.from("subjects").update( {
       "subject_name" : subjectName ,
      "hours" : hours ,
      "instructor" : instructor ,
      "notes" : notes ,
    
  }).eq("id", id).eq("user_id",user!.id) ;
  }

  deleteSubject (String id) async {
        final user = supabase.auth.currentUser;
    await supabase.from("subjects").delete().eq("id", id).eq("user_id", user!.id);
  }
}