import 'package:equatable/equatable.dart';

import '../utils/date_utils.dart';

/// Represents a range of dates with a [start] and [end].
///
/// Both [start] and [end] are inclusive. The time component is normalized
/// to midnight for consistent comparison.
///
/// ```dart
/// final range = JTDateRange(
///   start: DateTime(2024, 1, 1),
///   end: DateTime(2024, 12, 31),
/// );
/// ```
class JTDateRange extends Equatable {
  /// Creates a date range from [start] to [end].
  ///
  /// Both dates are normalized to midnight. Throws [AssertionError] if
  /// [start] is after [end].
  JTDateRange({
    required DateTime start,
    required DateTime end,
  })  : start = JTDateUtils.normalizeDate(start),
        end = JTDateUtils.normalizeDate(end),
        assert(
          !start.isAfter(end),
          'Start date must be before or equal to end date',
        );

  /// The inclusive start date of the range (normalized to midnight).
  final DateTime start;

  /// The inclusive end date of the range (normalized to midnight).
  final DateTime end;

  /// Returns `true` if [date] falls within this range (inclusive).
  bool contains(DateTime date) {
    final DateTime normalized = JTDateUtils.normalizeDate(date);
    return !normalized.isBefore(start) && !normalized.isAfter(end);
  }

  /// Returns the number of days in this range (inclusive).
  int get dayCount => end.difference(start).inDays + 1;

  @override
  List<Object?> get props => [start, end];
}
