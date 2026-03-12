
import 'package:intl/intl.dart';

class Utils {

  static String format(DateTime time) {
    final now = DateTime.now();

    if (now.day == time.day &&
        now.month == time.month &&
        now.year == time.year) {
      return DateFormat('hh:mm a').format(time);
    }

    return DateFormat('dd MMM').format(time);
  }

}