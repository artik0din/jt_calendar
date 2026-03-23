/// A modern Flutter calendar widget inspired by JTCalendar (iOS).
///
/// Provides month and week views with horizontal/vertical scrolling,
/// event markers, date selection (single, multiple, range),
/// full customization via builders, and i18n support.
///
/// ```dart
/// import 'package:jt_calendar/jt_calendar.dart';
///
/// JTCalendar(
///   controller: CalendarController(),
///   onDateSelected: (date) => print(date),
/// )
/// ```
library;

export 'src/controllers/calendar_controller.dart';
export 'src/models/calendar_event.dart';
export 'src/models/calendar_mode.dart';
export 'src/models/date_range.dart';
export 'src/models/selection_mode.dart';
export 'src/painters/dot_painter.dart';
export 'src/theme/calendar_theme.dart';
export 'src/utils/date_extensions.dart';
export 'src/utils/date_utils.dart';
export 'src/widgets/day_cell.dart' show DayBuilder, DayCell;
export 'src/widgets/jt_calendar.dart';
export 'src/widgets/jt_calendar_menu.dart' show HeaderBuilder, JTCalendarMenu;
export 'src/widgets/jt_calendar_month.dart';
export 'src/widgets/jt_calendar_week.dart';
export 'src/widgets/weekday_header.dart';
