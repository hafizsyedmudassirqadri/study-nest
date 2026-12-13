import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:study_nest/controller/session_controller.dart';
import 'package:study_nest/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SessionController controller = Get.put(SessionController(), permanent: true);

  await controller.loadSessions();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StudyNest',
      home: LoginScreen(),
    );
  }
}
