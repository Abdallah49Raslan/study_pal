import 'package:intl/intl.dart';

class DateFormatters {
  static String dayShort(DateTime d) => DateFormat('EEE, d MMM').format(d);
  static String timeHM(DateTime d) => DateFormat('HH:mm').format(d);
  static String full(DateTime d) => DateFormat('yyyy-MM-dd HH:mm').format(d);
}
