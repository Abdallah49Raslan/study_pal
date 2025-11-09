import 'package:flutter/material.dart';
import 'package:study_pal/core/services/notification_service.dart';
import 'package:study_pal/home_page.dart';
import 'package:timezone/data/latest_all.dart' as tz;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  tz.initializeTimeZones();
  await NotificationService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Builder(
        builder: (context) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            NotificationService.ensurePermission(context);
          });
          return const HomePage();
        },
      ),
    );
  }
}
