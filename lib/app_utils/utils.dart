
import 'package:cloud_firestore/cloud_firestore.dart';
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

  static String formatLastTimeStamp(Timestamp? timestamp) {
    if (timestamp == null) return '';

    final DateTime dateTime = timestamp.toDate();
    final now = DateTime.now();

    final isToday = now.year == dateTime.year &&
        now.month == dateTime.month &&
        now.day == dateTime.day;

    if (isToday) {
      final hour = dateTime.hour > 12
          ? dateTime.hour - 12
          : dateTime.hour == 0
          ? 12
          : dateTime.hour;

      final minute = dateTime.minute.toString().padLeft(2, '0');
      final amPm = dateTime.hour >= 12 ? 'PM' : 'AM';

      return '$hour:$minute $amPm';
    }

    return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  }

}