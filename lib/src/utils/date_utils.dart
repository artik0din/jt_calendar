/// Utility class for common date operations.
///
/// All methods normalize dates by stripping the time component,
/// ensuring consistent day-level comparisons.
abstract final class JTDateUtils {
  /// Returns [date] with time set to midnight (00:00:00).
  static DateTime normalizeDate(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  /// Returns `true` if [a] and [b] represent the same calendar day.
  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  /// Returns `true` if [a] and [b] are in the same month and year.
  static bool isSameMonth(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month;
  }

  /// Returns the number of days in the given [month] of [year].
  static int daysInMonth(int year, int month) {
    return DateTime(year, month + 1, 0).day;
  }

  /// Returns the first day of the month containing [date].
  static DateTime firstDayOfMonth(DateTime date) {
    return DateTime(date.year, date.month);
  }

  /// Returns the last day of the month containing [date].
  static DateTime lastDayOfMonth(DateTime date) {
    return DateTime(date.year, date.month + 1, 0);
  }

  /// Returns the first day of the week containing [date].
  ///
  /// [startOfWeek] is the weekday that starts the week (1 = Monday, 7 = Sunday).
  /// Defaults to Monday (1) per ISO 8601.
  static DateTime firstDayOfWeek(DateTime date, {int startOfWeek = 1}) {
    final int diff = (date.weekday - startOfWeek) % 7;
    return normalizeDate(date.subtract(Duration(days: diff)));
  }

  /// Returns a list of dates for the week containing [date].
  ///
  /// Always returns exactly 7 dates starting from [startOfWeek].
  static List<DateTime> weekDates(DateTime date, {int startOfWeek = 1}) {
    final DateTime first = firstDayOfWeek(date, startOfWeek: startOfWeek);
    return List<DateTime>.generate(
      7,
      (int i) => first.add(Duration(days: i)),
    );
  }

  /// Returns all dates needed to display a month grid.
  ///
  /// Includes leading days from the previous month and trailing days
  /// from the next month to fill complete weeks.
  static List<DateTime> monthGridDates(
    int year,
    int month, {
    int startOfWeek = 1,
  }) {
    final DateTime first = DateTime(year, month);
    final DateTime last = DateTime(year, month + 1, 0);
    final DateTime gridStart = firstDayOfWeek(first, startOfWeek: startOfWeek);

    // Calculate total cells needed (complete weeks)
    final int daysFromStart = last.difference(gridStart).inDays + 1;
    final int totalCells = ((daysFromStart / 7).ceil()) * 7;

    return List<DateTime>.generate(
      totalCells,
      (int i) => gridStart.add(Duration(days: i)),
    );
  }

  /// Returns a list of months between [start] and [end] inclusive.
  ///
  /// Each entry is the first day of that month.
  static List<DateTime> monthsBetween(DateTime start, DateTime end) {
    final List<DateTime> months = <DateTime>[];
    DateTime current = DateTime(start.year, start.month);
    final DateTime limit = DateTime(end.year, end.month);

    while (!current.isAfter(limit)) {
      months.add(current);
      current = DateTime(current.year, current.month + 1);
    }
    return months;
  }

  /// Returns a list of week-start dates between [start] and [end].
  static List<DateTime> weeksBetween(
    DateTime start,
    DateTime end, {
    int startOfWeek = 1,
  }) {
    final List<DateTime> weeks = <DateTime>[];
    DateTime current = firstDayOfWeek(start, startOfWeek: startOfWeek);
    final DateTime limit = normalizeDate(end);

    while (!current.isAfter(limit)) {
      weeks.add(current);
      current = current.add(const Duration(days: 7));
    }
    return weeks;
  }
}
