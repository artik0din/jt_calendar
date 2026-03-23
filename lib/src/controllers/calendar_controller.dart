import 'package:flutter/foundation.dart';

import '../models/calendar_event.dart';
import '../models/calendar_mode.dart';
import '../models/date_range.dart';
import '../models/selection_mode.dart';
import '../utils/date_utils.dart';

/// Controls the state and behaviour of a [JTCalendar] widget.
///
/// Manages the focused date, selected dates, display mode, and events.
/// Attach this controller to a [JTCalendar] and use its methods to
/// programmatically navigate and modify state.
///
/// ```dart
/// final controller = CalendarController(
///   initialDate: DateTime.now(),
///   selectionMode: SelectionMode.single,
/// );
/// ```
///
/// Remember to [dispose] the controller when no longer needed.
class CalendarController extends ChangeNotifier {
  /// Creates a calendar controller.
  ///
  /// [initialDate] defaults to today. [calendarMode] defaults to month view.
  /// [selectionMode] defaults to single selection.
  CalendarController({
    DateTime? initialDate,
    CalendarMode calendarMode = CalendarMode.month,
    SelectionMode selectionMode = SelectionMode.single,
    Map<DateTime, List<CalendarEvent>>? events,
  })  : _focusedDate = JTDateUtils.normalizeDate(initialDate ?? DateTime.now()),
        _calendarMode = calendarMode,
        _selectionMode = selectionMode,
        _events = _normalizeEventKeys(
            events ?? const <DateTime, List<CalendarEvent>>{});

  DateTime _focusedDate;
  CalendarMode _calendarMode;
  SelectionMode _selectionMode;
  final Set<DateTime> _selectedDates = <DateTime>{};
  JTDateRange? _selectedRange;
  DateTime? _rangeStart;
  Map<DateTime, List<CalendarEvent>> _events;

  /// The currently focused date (determines which month/week is visible).
  DateTime get focusedDate => _focusedDate;

  /// The current display mode (month or week).
  CalendarMode get calendarMode => _calendarMode;

  /// The current selection mode.
  SelectionMode get selectionMode => _selectionMode;

  /// The set of currently selected dates.
  Set<DateTime> get selectedDates => Set<DateTime>.unmodifiable(_selectedDates);

  /// The currently selected date range (only in [SelectionMode.range]).
  JTDateRange? get selectedRange => _selectedRange;

  /// The events map keyed by normalized dates.
  Map<DateTime, List<CalendarEvent>> get events =>
      Map<DateTime, List<CalendarEvent>>.unmodifiable(_events);

  /// Navigates to the given [date], updating the focused date.
  void goToDate(DateTime date) {
    _focusedDate = JTDateUtils.normalizeDate(date);
    notifyListeners();
  }

  /// Navigates to the next month (in month mode) or next week (in week mode).
  void goToNext() {
    if (_calendarMode == CalendarMode.month) {
      _focusedDate = DateTime(
        _focusedDate.year,
        _focusedDate.month + 1,
        _focusedDate.day,
      );
    } else {
      _focusedDate = _focusedDate.add(const Duration(days: 7));
    }
    notifyListeners();
  }

  /// Navigates to the previous month or week.
  void goToPrevious() {
    if (_calendarMode == CalendarMode.month) {
      _focusedDate = DateTime(
        _focusedDate.year,
        _focusedDate.month - 1,
        _focusedDate.day,
      );
    } else {
      _focusedDate = _focusedDate.subtract(const Duration(days: 7));
    }
    notifyListeners();
  }

  /// Switches the calendar display mode and notifies listeners.
  void setCalendarMode(CalendarMode mode) {
    if (_calendarMode == mode) return;
    _calendarMode = mode;
    notifyListeners();
  }

  /// Toggles between month and week modes.
  void toggleMode() {
    _calendarMode = _calendarMode == CalendarMode.month
        ? CalendarMode.week
        : CalendarMode.month;
    notifyListeners();
  }

  /// Selects [date] according to the current [selectionMode].
  void selectDate(DateTime date) {
    final DateTime normalized = JTDateUtils.normalizeDate(date);

    switch (_selectionMode) {
      case SelectionMode.single:
        _selectedDates
          ..clear()
          ..add(normalized);
      case SelectionMode.multiple:
        if (_selectedDates.contains(normalized)) {
          _selectedDates.remove(normalized);
        } else {
          _selectedDates.add(normalized);
        }
      case SelectionMode.range:
        _handleRangeSelection(normalized);
    }
    notifyListeners();
  }

  void _handleRangeSelection(DateTime date) {
    if (_rangeStart == null) {
      _rangeStart = date;
      _selectedRange = null;
      _selectedDates
        ..clear()
        ..add(date);
    } else {
      final DateTime start = _rangeStart!.isBefore(date) ? _rangeStart! : date;
      final DateTime end = _rangeStart!.isBefore(date) ? date : _rangeStart!;
      _selectedRange = JTDateRange(start: start, end: end);
      _selectedDates.clear();
      // Populate selected dates within range
      DateTime current = start;
      while (!current.isAfter(end)) {
        _selectedDates.add(current);
        current = current.add(const Duration(days: 1));
      }
      _rangeStart = null;
    }
  }

  /// Clears all selected dates and range.
  void clearSelection() {
    _selectedDates.clear();
    _selectedRange = null;
    _rangeStart = null;
    notifyListeners();
  }

  /// Returns `true` if [date] is currently selected.
  bool isSelected(DateTime date) {
    return _selectedDates.contains(JTDateUtils.normalizeDate(date));
  }

  /// Updates the selection mode and clears current selection.
  void setSelectionMode(SelectionMode mode) {
    if (_selectionMode == mode) return;
    _selectionMode = mode;
    clearSelection();
  }

  /// Returns events for the given [date], or an empty list.
  List<CalendarEvent> eventsFor(DateTime date) {
    return _events[JTDateUtils.normalizeDate(date)] ?? const <CalendarEvent>[];
  }

  /// Replaces the entire events map.
  void setEvents(Map<DateTime, List<CalendarEvent>> events) {
    _events = _normalizeEventKeys(events);
    notifyListeners();
  }

  /// Adds events for a specific [date].
  void addEvents(DateTime date, List<CalendarEvent> events) {
    final DateTime key = JTDateUtils.normalizeDate(date);
    _events[key] = [...(_events[key] ?? <CalendarEvent>[]), ...events];
    notifyListeners();
  }

  static Map<DateTime, List<CalendarEvent>> _normalizeEventKeys(
    Map<DateTime, List<CalendarEvent>> events,
  ) {
    return events.map(
      (DateTime key, List<CalendarEvent> value) =>
          MapEntry<DateTime, List<CalendarEvent>>(
        JTDateUtils.normalizeDate(key),
        value,
      ),
    );
  }
}
