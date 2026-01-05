import 'package:course_recommendation_app/screens/homescreen.dart';
import 'package:course_recommendation_app/screens/login.dart';
import 'package:course_recommendation_app/screens/mainshell.dart';
import 'package:course_recommendation_app/screens/register.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://ufcpfdohorfznilidlcw.supabase.co',
    anonKey: 'sb_publishable_EQH6cI9WOs3kpSePvVUJfA_2-AV_IQr',
  );

  runApp(GetMaterialApp(
    getPages: [
      GetPage(name: '/login', page: () => LoginScreen()),
      GetPage(name: '/register', page: () => RegisterScreen()),
      GetPage(name: '/home', page: () => HomeScreen()),
      GetPage(name: '/mainshell', page: () => MainShell())
    ],
    debugShowCheckedModeBanner: false,
    home: LoginScreen(),
  ));
}
