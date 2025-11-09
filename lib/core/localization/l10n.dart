import 'package:flutter/material.dart';
import 'package:flutter_localization/flutter_localization.dart';
// بعدين هتولّد AppLocalizations من ARB (flutter gen-l10n)
// دلوقتي هنحط واجهة بسيطة لحد ما تضيف ARB
typedef T = L10n;

class L10n {
  final Locale locale;
  L10n(this.locale);

  static const supportedLocales = [
    Locale('en'),
    Locale('ar'),
  ];

  // static  localizationsDelegates = [
  //   GlobalMaterialLocalizations.delegate,
  //   GlobalWidgetsLocalizations.delegate,
  //   GlobalCupertinoLocalizations.delegate,
  //   // لما تضيف gen-l10n، زوّد: AppLocalizations.delegate
  // ];

  static bool isRTL(Locale l) => l.languageCode == 'ar';

  // مفاتيح مؤقتة لحد ما تضيف gen-l10n
  String get appName => locale.languageCode == 'ar' ? 'StudyPal' : 'StudyPal';
  String get subjects => locale.languageCode == 'ar' ? 'المواد' : 'Subjects';
  String get tasks => locale.languageCode == 'ar' ? 'المهام' : 'Tasks';
  String get exams => locale.languageCode == 'ar' ? 'الامتحانات' : 'Exams';
}
