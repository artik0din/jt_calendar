# JT Calendar

[![CI](https://github.com/artik0din/jt_calendar/actions/workflows/ci.yml/badge.svg)](https://github.com/artik0din/jt_calendar/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![Flutter](https://img.shields.io/badge/Flutter-3.10+-02569B?logo=flutter)](https://flutter.dev)

A modern Flutter calendar widget inspired by [JTCalendar](https://github.com/johnvuko/JTCalendar) for iOS. Elegant API, full customization, and production-ready.

## ✨ Features

- 📅 **Month & Week views** — switch seamlessly with smooth animations
- ↔️ **Horizontal & Vertical scroll** — configurable scroll direction
- 🎯 **Date selection** — single, multiple, or range selection modes
- 🔵 **Event markers** — colored dots with custom max display count
- 📏 **Date range limiting** — constrain navigable/selectable dates
- 🌍 **Internationalization** — full i18n via `intl` (all locales)
- 🎨 **Highly customizable** — themes, builders, colors, shapes
- 🌙 **Dark mode** — native light/dark theme support
- ⚡ **Smooth animations** — page transitions and mode switching
- 🧪 **Well tested** — unit + widget tests included

## 📦 Installation

Add to your `pubspec.yaml`:

```yaml
dependencies:
  jt_calendar:
    git:
      url: https://github.com/artik0din/jt_calendar.git
```

Then run:

```bash
flutter pub get
```

## 🚀 Quick Start

```dart
import 'package:jt_calendar/jt_calendar.dart';

class MyCalendarPage extends StatefulWidget {
  const MyCalendarPage({super.key});

  @override
  State<MyCalendarPage> createState() => _MyCalendarPageState();
}

class _MyCalendarPageState extends State<MyCalendarPage> {
  final _controller = CalendarController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return JTCalendar(
      controller: _controller,
      onDateSelected: (date) => print('Selected: $date'),
    );
  }
}
```

## 📖 API Reference

### JTCalendar

| Parameter | Type | Default | Description |
|---|---|---|---|
| `controller` | `CalendarController` | **required** | Manages calendar state |
| `onDateSelected` | `ValueChanged<DateTime>?` | `null` | Date tap callback |
| `onPageChanged` | `ValueChanged<DateTime>?` | `null` | Page change callback |
| `scrollDirection` | `Axis` | `horizontal` | Scroll direction |
| `startDate` | `DateTime?` | `null` | Earliest allowed date |
| `endDate` | `DateTime?` | `null` | Latest allowed date |
| `theme` | `CalendarTheme` | default | Theme configuration |
| `dayBuilder` | `DayBuilder?` | `null` | Custom day cell builder |
| `headerBuilder` | `HeaderBuilder?` | `null` | Custom header builder |
| `locale` | `String` | `'en_US'` | Locale for formatting |
| `startOfWeek` | `int` | `1` (Monday) | First day of week |
| `showHeader` | `bool` | `true` | Show navigation header |
| `showWeekdayHeader` | `bool` | `true` | Show weekday names |
| `monthViewHeight` | `double` | `320.0` | Month view height |
| `weekViewHeight` | `double` | `80.0` | Week view height |

### CalendarController

```dart
final controller = CalendarController(
  initialDate: DateTime.now(),
  calendarMode: CalendarMode.month,
  selectionMode: SelectionMode.single,
  events: { ... },
);

// Navigation
controller.goToDate(DateTime(2024, 6, 1));
controller.goToNext();
controller.goToPrevious();

// Mode
controller.toggleMode();
controller.setCalendarMode(CalendarMode.week);

// Selection
controller.selectDate(DateTime(2024, 3, 15));
controller.clearSelection();
controller.setSelectionMode(SelectionMode.range);

// Events
controller.setEvents({ ... });
controller.addEvents(DateTime(2024, 3, 15), [CalendarEvent(color: Colors.red)]);
```

### CalendarTheme

```dart
CalendarTheme(
  selectedColor: Colors.blue,
  todayColor: Colors.red,
  dotColor: Colors.green,
  weekdayColor: Colors.grey,
  weekendColor: Colors.grey[600],
  outsideMonthColor: Colors.grey[400],
  disabledColor: Colors.grey[300],
  selectedTextColor: Colors.white,
  todayTextColor: Colors.red,
  selectedShape: BoxShape.circle,
  dotSize: 6.0,
  rangeColor: Colors.blue.withOpacity(0.2),
)
```

## 🎨 Customization

### Custom Day Builder

```dart
JTCalendar(
  controller: _controller,
  dayBuilder: (context, date, isSelected, isToday) {
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? Colors.purple : null,
        borderRadius: BorderRadius.circular(8),
      ),
      alignment: Alignment.center,
      child: Text(
        '${date.day}',
        style: TextStyle(
          color: isToday ? Colors.orange : null,
          fontWeight: isSelected ? FontWeight.bold : null,
        ),
      ),
    );
  },
)
```

### Custom Header Builder

```dart
JTCalendar(
  controller: _controller,
  headerBuilder: (context, currentMonth) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Text(
        DateFormat.yMMMM('fr_FR').format(currentMonth),
        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
      ),
    );
  },
)
```

### Events/Markers

```dart
final controller = CalendarController(
  events: {
    DateTime(2024, 3, 15): [
      CalendarEvent(color: Colors.red, label: 'Meeting'),
      CalendarEvent(color: Colors.blue, label: 'Lunch'),
    ],
    DateTime(2024, 3, 20): [
      CalendarEvent(color: Colors.green),
    ],
  },
);
```

### Range Selection

```dart
final controller = CalendarController(
  selectionMode: SelectionMode.range,
);

// User taps start date, then end date
// controller.selectedRange gives you the JTDateRange
```

## 🌍 Localization

```dart
JTCalendar(
  controller: _controller,
  locale: 'fr_FR', // French
  startOfWeek: 1,  // Monday
)
```

Supports all locales provided by the `intl` package.

## 🏗️ Architecture

```
lib/src/
├── models/         # CalendarEvent, JTDateRange, enums
├── controllers/    # CalendarController (ChangeNotifier)
├── widgets/        # JTCalendar, Month, Week, Menu, DayCell
├── painters/       # DotIndicator
├── utils/          # Date utilities and extensions
└── theme/          # CalendarTheme
```

## 🤝 Contributing

Contributions are welcome! Please read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting a PR.

## 📄 License

MIT License — see [LICENSE](LICENSE) for details.

---

Built with ❤️ by [Kevin Valfin](https://github.com/artik0din)
