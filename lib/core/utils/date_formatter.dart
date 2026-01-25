import 'package:intl/intl.dart';

/// Centralized Date & Time formatting utility
///
/// PURPOSE:
/// - Avoid repeating DateFormat logic everywhere
/// - Keep UI code clean
/// - Easy to switch formats globally
///
/// INPUT  : DateTime
/// OUTPUT : String (formatted date/time)
class AppDateFormatter {
  AppDateFormatter._(); // Prevent instantiation

  /// ======================
  /// DATE FORMATS
  /// ======================

  /// Input  : DateTime(2025, 12, 23)
  /// Output : 23-12-2025
  static String ddMMyyyy(DateTime date) {
    return DateFormat('dd-MM-yyyy').format(date);
  }

  /// Input  : DateTime(2025, 12, 23)
  /// Output : 23 Dec 2025
  static String ddMMMMyyyy(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  /// Input  : DateTime(2025, 12, 23)
  /// Output : Dec 23, 2025
  static String mmmddyyyy(DateTime date) {
    return DateFormat('MMM dd, yyyy').format(date);
  }

  /// ======================
  /// TIME FORMATS
  /// ======================

  /// Input  : DateTime(2025, 12, 23, 9, 47)
  /// Output : 09:47 AM
  static String timeWithAmPm(DateTime date) {
    return DateFormat('hh:mm a').format(date);
  }

  /// Input  : DateTime(2025, 12, 23, 9, 47)
  /// Output : 09:47
  static String time24Hour(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }

  /// Input  : DateTime(2025, 12, 23, 9, 47)
  /// Output : 9:47 AM
  static String timeWithoutLeadingZero(DateTime date) {
    return DateFormat('h:mm a').format(date);
  }

  /// ======================
  /// DATE + TIME
  /// ======================

  /// Input  : DateTime(2025, 12, 23, 9, 47)
  /// Output : 23-12-2025 09:47 AM
  static String dateTimeWithAmPm(DateTime date) {
    return DateFormat('dd-MM-yyyy hh:mm a').format(date);
  }

  /// ======================
  /// SAFE FORMATTERS
  /// ======================

  /// Input  : nullable DateTime
  /// Output : formatted string or '--'
  static String safeDate(DateTime? date, {String fallback = '--'}) {
    if (date == null) return fallback;
    return ddMMyyyy(date);
  }

  static String safeTime(DateTime? date, {String fallback = '--'}) {
    if (date == null) return fallback;
    return timeWithAmPm(date);
  }

  static String isoToLocalAmPm(String? isoString, {String fallback = '--'}) {
    if (isoString == null || isoString.isEmpty) {
      return fallback;
    }

    try {
      final dateTime = DateTime.parse(isoString).toLocal();
      return DateFormat('hh:mm a').format(dateTime);
    } catch (e) {
      return fallback;
    }
  }
}
