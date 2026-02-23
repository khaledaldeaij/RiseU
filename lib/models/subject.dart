class Subject {
  final String? id;
  final String userId;
  final String subjectName;
  final String? instructor;
  final int hours;
  final String? notes;


  Subject({
     this.id,
    required this.userId,
    required this.subjectName,
    this.instructor,
    required this.hours,
    this.notes,
  });

factory Subject.fromJson(Map<String, dynamic> json) {
    return Subject(
      id: json['id'],
      userId: json['user_id'],
      subjectName: json['subject_name'],
      instructor: json['instructor'],
      hours: json['hours'],
      notes: json['notes'],
      
    );
  }

  Map<String, dynamic> toJson() {
     final Map<String, dynamic> data = <String, dynamic>{};
    
      data['id'] = id;
      data['user_id'] = userId;
      data['subject_name']= subjectName;
      data ['instructor'] = instructor;
      data ['hours'] =  hours;
      data ['notes'] = notes;
      
      return data ;
  }
}