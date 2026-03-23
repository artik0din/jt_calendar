import 'package:flutter/material.dart';

import '../controllers/calendar_controller.dart';
import '../models/calendar_mode.dart';
import '../theme/calendar_theme.dart';
import '../utils/date_utils.dart';
import 'day_cell.dart';
import 'jt_calendar_menu.dart';
import 'jt_calendar_month.dart';
import 'jt_calendar_week.dart';
import 'weekday_header.dart';

/// A highly customizable calendar widget inspired by JTCalendar (iOS).
///
/// Supports month and week views, horizontal and vertical scrolling,
/// event markers, date range selection, and full theming.
///
/// ```dart
/// JTCalendar(
///   controller: _controller,
///   onDateSelected: (date) => print(date),
///   theme: CalendarTheme(selectedColor: Colors.blue),
///   locale: 'fr_FR',
/// )
/// ```
class JTCalendar extends StatefulWidget {
  /// Creates a JTCalendar widget.
  const JTCalendar({
    required this.controller,
    super.key,
    this.onDateSelected,
    this.onPageChanged,
    this.scrollDirection = Axis.horizontal,
    this.startDate,
    this.endDate,
    this.theme = const CalendarTheme(),
    this.dayBuilder,
    this.headerBuilder,
    this.locale = 'en_US',
    this.startOfWeek = 1,
    this.showHeader = true,
    this.showWeekdayHeader = true,
    this.animationDuration = const Duration(milliseconds: 300),
    this.animationCurve = Curves.easeInOut,
    this.monthViewHeight = 320.0,
    this.weekViewHeight = 80.0,
  });

  /// The controller that manages calendar state.
  final CalendarController controller;

  /// Called when a date is selected.
  final ValueChanged<DateTime>? onDateSelected;

  /// Called when the visible page changes (month or week).
  final ValueChanged<DateTime>? onPageChanged;

  /// Scroll direction for page navigation.
  final Axis scrollDirection;

  /// Optional earliest date that can be displayed/selected.
  final DateTime? startDate;

  /// Optional latest date that can be displayed/selected.
  final DateTime? endDate;

  /// Theme configuration for the calendar.
  final CalendarTheme theme;

  /// Optional custom builder for day cells.
  final DayBuilder? dayBuilder;

  /// Optional custom builder for the header.
  final HeaderBuilder? headerBuilder;

  /// Locale for date formatting and weekday names.
  final String locale;

  /// First day of the week (1 = Monday, 7 = Sunday).
  final int startOfWeek;

  /// Whether to show the month/year navigation header.
  final bool showHeader;

  /// Whether to show the weekday names row.
  final bool showWeekdayHeader;

  /// Duration of mode transition animations.
  final Duration animationDuration;

  /// Curve for mode transition animations.
  final Curve animationCurve;

  /// Height of the calendar in month mode.
  final double monthViewHeight;

  /// Height of the calendar in week mode.
  final double weekViewHeight;

  @override
  State<JTCalendar> createState() => _JTCalendarState();
}

class _JTCalendarState extends State<JTCalendar> {
  late PageController _pageController;
  late int _currentPage;

  @override
  void initState() {
    super.initState();
    _currentPage = _initialPage();
    _pageController = PageController(initialPage: _currentPage);
    widget.controller.addListener(_onControllerChanged);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerChanged);
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didUpdateWidget(JTCalendar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onControllerChanged);
      widget.controller.addListener(_onControllerChanged);
      _resetPageController();
    }
  }

  void _onControllerChanged() {
    final int targetPage = _pageForDate(widget.controller.focusedDate);
    if (targetPage != _currentPage && _pageController.hasClients) {
      _pageController.animateToPage(
        targetPage,
        duration: widget.animationDuration,
        curve: widget.animationCurve,
      );
    }
    if (mounted) setState(() {});
  }

  void _resetPageController() {
    _currentPage = _initialPage();
    _pageController.dispose();
    _pageController = PageController(initialPage: _currentPage);
  }

  @override
  Widget build(BuildContext context) {
    final double height = widget.controller.calendarMode == CalendarMode.month
        ? widget.monthViewHeight
        : widget.weekViewHeight;

    return AnimatedContainer(
      duration: widget.animationDuration,
      curve: widget.animationCurve,
      height: height +
          (widget.showHeader ? 48.0 : 0.0) +
          (widget.showWeekdayHeader ? 24.0 : 0.0),
      child: Column(
        children: <Widget>[
          if (widget.showHeader)
            JTCalendarMenu(
              controller: widget.controller,
              theme: widget.theme,
              locale: widget.locale,
              headerBuilder: widget.headerBuilder,
            ),
          if (widget.showWeekdayHeader)
            WeekdayHeader(
              theme: widget.theme,
              locale: widget.locale,
              startOfWeek: widget.startOfWeek,
            ),
          Expanded(
            child: _buildPageView(height),
          ),
        ],
      ),
    );
  }

  Widget _buildPageView(double height) {
    return PageView.builder(
      controller: _pageController,
      scrollDirection: widget.scrollDirection,
      onPageChanged: _onPageChanged,
      itemCount: _pageCount(),
      itemBuilder: (BuildContext context, int index) {
        if (widget.controller.calendarMode == CalendarMode.month) {
          return _buildMonthPage(index);
        }
        return _buildWeekPage(index);
      },
    );
  }

  Widget _buildMonthPage(int index) {
    final DateTime month = _monthForPage(index);
    return JTCalendarMonth(
      year: month.year,
      month: month.month,
      controller: widget.controller,
      theme: widget.theme,
      startDate: widget.startDate,
      endDate: widget.endDate,
      startOfWeek: widget.startOfWeek,
      dayBuilder: widget.dayBuilder,
      onDateTap: widget.onDateSelected,
    );
  }

  Widget _buildWeekPage(int index) {
    final DateTime week = _weekForPage(index);
    return JTCalendarWeek(
      weekStart: week,
      controller: widget.controller,
      theme: widget.theme,
      startDate: widget.startDate,
      endDate: widget.endDate,
      startOfWeek: widget.startOfWeek,
      dayBuilder: widget.dayBuilder,
      onDateTap: widget.onDateSelected,
    );
  }

  void _onPageChanged(int page) {
    _currentPage = page;
    final DateTime date = widget.controller.calendarMode == CalendarMode.month
        ? _monthForPage(page)
        : _weekForPage(page);
    widget.controller.goToDate(date);
    widget.onPageChanged?.call(date);
  }

  // --- Page calculation helpers ---

  DateTime get _effectiveStart => widget.startDate ?? DateTime(2000);

  DateTime get _effectiveEnd => widget.endDate ?? DateTime(2100, 12, 31);

  int _initialPage() => _pageForDate(widget.controller.focusedDate);

  int _pageForDate(DateTime date) {
    if (widget.controller.calendarMode == CalendarMode.month) {
      final DateTime start = _effectiveStart;
      return (date.year - start.year) * 12 + (date.month - start.month);
    }
    final DateTime start = JTDateUtils.firstDayOfWeek(
      _effectiveStart,
      startOfWeek: widget.startOfWeek,
    );
    return date.difference(start).inDays ~/ 7;
  }

  int _pageCount() {
    if (widget.controller.calendarMode == CalendarMode.month) {
      final DateTime start = _effectiveStart;
      final DateTime end = _effectiveEnd;
      return (end.year - start.year) * 12 + (end.month - start.month) + 1;
    }
    final List<DateTime> weeks = JTDateUtils.weeksBetween(
      _effectiveStart,
      _effectiveEnd,
      startOfWeek: widget.startOfWeek,
    );
    return weeks.length;
  }

  DateTime _monthForPage(int page) {
    final DateTime start = _effectiveStart;
    return DateTime(start.year, start.month + page);
  }

  DateTime _weekForPage(int page) {
    final DateTime start = JTDateUtils.firstDayOfWeek(
      _effectiveStart,
      startOfWeek: widget.startOfWeek,
    );
    return start.add(Duration(days: page * 7));
  }
}
