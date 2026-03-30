import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class DateFormatter {
  static String formatDate(dynamic date) {
    if (date == null) return '';

    DateTime? dateTime;

    if (date is Timestamp) {
      dateTime = date.toDate();
    } else if (date is DateTime) {
      dateTime = date;
    } else if (date is String) {
      dateTime = DateTime.tryParse(date);
    }

    if (dateTime == null) return '';

    return DateFormat('dd MMM yyyy').format(dateTime);
  }

  static String formatYear(dynamic date) {
    if (date == null) return '';

    DateTime? dateTime;

    if (date is Timestamp) {
      dateTime = date.toDate();
    } else if (date is DateTime) {
      dateTime = date;
    } else if (date is String) {
      dateTime = DateTime.tryParse(date);
    }

    if (dateTime == null) return '';

    return DateFormat('yyyy').format(dateTime);
  }

  static String formatCustom(dynamic date, String pattern) {
    if (date == null) return '';

    DateTime? dateTime;

    if (date is Timestamp) {
      dateTime = date.toDate();
    } else if (date is DateTime) {
      dateTime = date;
    } else if (date is String) {
      dateTime = DateTime.tryParse(date);
    }

    if (dateTime == null) return '';

    return DateFormat(pattern).format(dateTime);
  }
}
