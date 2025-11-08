import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static Future<void> init() async {
    await Hive.initFlutter();
    // هنا بعدين: Hive.registerAdapter(SubjectAdapter()); وهكذا
  }

  static Future<void> close() async => Hive.close();

  // أسماء الصناديق المعيارية:
  static const subjectsBox = 'subjectsBox';
  static const tasksBox = 'tasksBox';
  static const examsBox = 'examsBox';
  static const settingsBox = 'settingsBox';
}
