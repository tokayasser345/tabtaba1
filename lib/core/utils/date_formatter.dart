import 'package:intl/intl.dart';

/// ISO 8601 date/time helpers per Tabtaba API Documentation.
///
/// Default format: `yyyy-MM-ddTHH:mm:ssZ` for DateTime fields.
class ApiDateFormatter {
  ApiDateFormatter._();

  static final DateFormat _iso8601Utc = DateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'");

  /// Formats [dateTime] as ISO 8601 UTC (`yyyy-MM-ddTHH:mm:ssZ`).
  static String toIso8601Utc(DateTime dateTime) =>
      _iso8601Utc.format(dateTime.toUtc());

  /// Date-only format for fields such as DateOfBirth when the API expects `yyyy-MM-dd`.
  static String toDateOnly(DateTime dateTime) =>
      DateFormat('yyyy-MM-dd').format(dateTime);
}
