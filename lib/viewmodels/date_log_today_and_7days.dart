import 'package:flutter/foundation.dart';

class DateViewModel extends ChangeNotifier {
  DateTime _today = DateTime.now();
  List<DateTime> _weekDays = [];

  DateViewModel() {
    _generateWeekDays();
  }

  DateTime get today => _today;
  List<DateTime> get weekDays => List.unmodifiable(_weekDays);

  String get todayLabel => _getDayLabel(_today);

  void _generateWeekDays() {
    _weekDays.clear();
    
    // Start from Wednesday (3) and go to Tuesday (2)
    // Wednesday = 3, Thursday = 4, Friday = 5, Saturday = 6, 
    // Sunday = 7, Monday = 1, Tuesday = 2
    
    final int currentWeekday = _today.weekday;
    
    // Calculate the start of the week (Wednesday)
    // If today is Wednesday (3), start from today
    // If today is Thursday (4), start from yesterday
    // etc.
    int daysSinceWednesday = currentWeekday - DateTime.wednesday;
    if (daysSinceWednesday < 0) {
      daysSinceWednesday += 7;
    }
    
    final DateTime weekStart = _today.subtract(Duration(days: daysSinceWednesday));
    
    // Generate 7 days starting from Wednesday
    for (int i = 0; i < 7; i++) {
      _weekDays.add(weekStart.add(Duration(days: i)));
    }
    
    notifyListeners();
  }

  String _getDayLabel(DateTime date) {
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[date.weekday - 1];
  }

  String getFormattedDate(DateTime date) {
    return '${date.day}';
  }

  String getDayName(DateTime date) {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    return days[date.weekday - 1];
  }

  bool isToday(DateTime date) {
    return date.day == _today.day;
  }

  void refresh() {
    _today = DateTime.now();
    _generateWeekDays();
  }
}
