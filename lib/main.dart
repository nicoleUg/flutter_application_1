import 'package:flutter/material.dart';
//import 'package:flutter_application_1/features/home/home.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/features/semester/presentation/pages/semester.page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SemesterPage(),
      //home: Homepage()
    );
  }
}
