import 'package:flutter/foundation.dart';

class LogCalories extends ChangeNotifier {
  int _totalCalories = 0;
  List<CalorieEntry> _entries = [];

  LogCalories();

  int get totalCalories => _totalCalories;
  List<CalorieEntry> get entries => List.unmodifiable(_entries);

  void addEntry(CalorieEntry entry) {
    _entries.add(entry);
    _totalCalories += entry.calories;
    notifyListeners();
  }

  void removeEntry(CalorieEntry entry) {
    _entries.remove(entry);
    _totalCalories -= entry.calories;
    notifyListeners();
  }

  void updateEntry(CalorieEntry oldEntry, CalorieEntry newEntry) {
    final int index = _entries.indexOf(oldEntry);
    if (index != -1) {
      _totalCalories -= oldEntry.calories;
      _entries[index] = newEntry;
      _totalCalories += newEntry.calories;
      notifyListeners();
    }
  }

  void clear() {
    _entries.clear();
    _totalCalories = 0;
    notifyListeners();
  }

  int get entryCount => _entries.length;
}

class CalorieEntry {
  final String id;
  final String name;
  final int calories;
  final DateTime timestamp;

  CalorieEntry({
    required this.id,
    required this.name,
    required this.calories,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}
