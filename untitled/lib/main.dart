import 'package:flutter/material.dart';
import 'package:untitled/Screens/Welcome/welcome_screen.dart';
import 'package:untitled/constants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: "https://qkbukxzrkwutiubzpxzh.supabase.co",
    anonKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFrYnVreHpya3d1dGl1YnpweHpoIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjQwMDM4MjEsImV4cCI6MjA3OTU3OTgyMX0.03TNIj6s8afUWAG9ikxevilmvSPvmCsIFp95pNK3nLs",
  );

  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Savore',
      theme: ThemeData(
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: WelcomeScreen(),
    );
  }
}
