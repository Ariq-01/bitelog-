import 'package:flutter/foundation.dart';

class LogWeight extends ChangeNotifier {
  double _currentWeight = 0.0;
  double _targetWeight = 0.0;
  List<WeightEntry> _entries = [];
  WeightTimeFilter _filter = WeightTimeFilter.allTime;

  LogWeight();

  double get currentWeight => _currentWeight;
  double get targetWeight => _targetWeight;
  List<WeightEntry> get entries => List.unmodifiable(_entries);
  WeightTimeFilter get filter => _filter;

  void setCurrentWeight(double weight) {
    _currentWeight = weight;
    notifyListeners();
  }

  void setTargetWeight(double weight) {
    _targetWeight = weight;
    notifyListeners();
  }

  void addEntry(WeightEntry entry) {
    _entries.add(entry);
    _currentWeight = entry.weightLb;
    notifyListeners();
  }

  void removeEntry(WeightEntry entry) {
    _entries.remove(entry);
    if (_entries.isNotEmpty) {
      _currentWeight = _entries.last.weightLb;
    } else {
      _currentWeight = 0.0;
    }
    notifyListeners();
  }

  void setFilter(WeightTimeFilter filter) {
    _filter = filter;
    notifyListeners();
  }

  List<WeightEntry> get filteredEntries {
    final now = DateTime.now();
    
    switch (_filter) {
      case WeightTimeFilter.today:
        return _entries.where((entry) {
          return entry.dateTime.day == now.day &&
              entry.dateTime.month == now.month &&
              entry.dateTime.year == now.year;
        }).toList();
      
      case WeightTimeFilter.week:
        final weekAgo = now.subtract(const Duration(days: 7));
        return _entries.where((entry) {
          return entry.dateTime.isAfter(weekAgo);
        }).toList();
      
      case WeightTimeFilter.month:
        return _entries.where((entry) {
          return entry.dateTime.month == now.month &&
              entry.dateTime.year == now.year;
        }).toList();
      
      case WeightTimeFilter.year:
        return _entries.where((entry) {
          return entry.dateTime.year == now.year;
        }).toList();
      
      case WeightTimeFilter.allTime:
        return _entries;
    }
  }

  void clear() {
    _entries.clear();
    _currentWeight = 0.0;
    notifyListeners();
  }

  int get entryCount => _entries.length;

  double get weightDifference => _currentWeight - _targetWeight;

  bool isTargetReached => _currentWeight <= _targetWeight && _targetWeight > 0;
}

enum WeightTimeFilter {
  today,
  week,
  month,
  year,
  allTime,
}

class WeightEntry {
  final String id;
  final double weightLb;
  final DateTime dateTime;

  WeightEntry({
    required this.id,
    required this.weightLb,
    DateTime? dateTime,
  }) : dateTime = dateTime ?? DateTime.now();

  // Get day name (e.g., "Monday")
  String get dayName {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    return days[dateTime.weekday - 1];
  }

  // Get short day name (e.g., "Mon")
  String get shortDayName {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[dateTime.weekday - 1];
  }

  // Get month name (e.g., "March")
  String get monthName {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    return months[dateTime.month - 1];
  }

  // Get short month name (e.g., "Mar")
  String get shortMonthName {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[dateTime.month - 1];
  }

  // Get date (day of month)
  int get date => dateTime.day;

  // Get year
  int get year => dateTime.year;

  // Get hour (12-hour format)
  int get hour12 {
    int hour = dateTime.hour;
    if (hour == 0) return 12;
    if (hour > 12) return hour - 12;
    return hour;
  }

  // Get AM/PM
  String get period => dateTime.hour < 12 ? 'AM' : 'PM';

  // Get formatted time (e.g., "3:30 PM")
  String get formattedTime => '$hour12:${dateTime.minute.toString().padLeft(2, '0')} $period';

  // Get full formatted string (e.g., "Monday, March 28, 2026 at 3:30 PM")
  String get formattedFull => '$dayName, $monthName $date, $year at $formattedTime';

  // Get short formatted string (e.g., "Mon, Mar 28, 2026")
  String get formattedShort => '$shortDayName, $shortMonthName $date, $year';
}
