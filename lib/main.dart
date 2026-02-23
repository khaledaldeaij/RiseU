import 'package:flutter/material.dart';
import 'package:studentapp/screens/gpa_screen.dart';
import 'package:studentapp/screens/signup_screen.dart';
import 'package:studentapp/screens/subject_screen.dart';
import 'package:studentapp/widgets/app_logo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:studentapp/screens/login_screen.dart';
import 'package:studentapp/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://tznxzbunbpuehdryrwom.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InR6bnh6YnVuYnB1ZWhkcnlyd29tIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzAzOTQzNTUsImV4cCI6MjA4NTk3MDM1NX0.eLpah337WLxJG7bjH7oJEZIbKzfIKW9Hscrid3XEg-Y'
  );

  runApp(MainApp());
}

final supabase = Supabase.instance.client;

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginScreen(),
    );
  }
}
