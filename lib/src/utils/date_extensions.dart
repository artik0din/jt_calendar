import 'date_utils.dart';

/// Convenience extensions on [DateTime] for calendar operations.
extension JTDateTimeExtension on DateTime {
  /// Returns this date normalized to midnight (00:00:00).
  DateTime get dateOnly => JTDateUtils.normalizeDate(this);

  /// Returns `true` if this date is the same calendar day as [other].
  bool isSameDayAs(DateTime other) => JTDateUtils.isSameDay(this, other);

  /// Returns `true` if this date is in the same month as [other].
  bool isSameMonthAs(DateTime other) => JTDateUtils.isSameMonth(this, other);

  /// Returns `true` if this date is today.
  bool get isToday => JTDateUtils.isSameDay(this, DateTime.now());
}
