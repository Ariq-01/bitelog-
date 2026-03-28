import 'package:flutter/foundation.dart';

class LogMacros extends ChangeNotifier {
  int _protein = 0;
  int _carbs = 0;
  int _fat = 0;
  List<MacroEntry> _entries = [];

  LogMacros();

  int get protein => _protein;
  int get carbs => _carbs;
  int get fat => _fat;
  List<MacroEntry> get entries => List.unmodifiable(_entries);

  int get totalCalories => (_protein * 4) + (_carbs * 4) + (_fat * 9);

  void addEntry(MacroEntry entry) {
    _entries.add(entry);
    _protein += entry.protein;
    _carbs += entry.carbs;
    _fat += entry.fat;
    notifyListeners();
  }

  void removeEntry(MacroEntry entry) {
    _entries.remove(entry);
    _protein -= entry.protein;
    _carbs -= entry.carbs;
    _fat -= entry.fat;
    notifyListeners();
  }

  void updateEntry(MacroEntry oldEntry, MacroEntry newEntry) {
    final int index = _entries.indexOf(oldEntry);
    if (index != -1) {
      _protein -= oldEntry.protein;
      _carbs -= oldEntry.carbs;
      _fat -= oldEntry.fat;

      _entries[index] = newEntry;

      _protein += newEntry.protein;
      _carbs += newEntry.carbs;
      _fat += newEntry.fat;
      notifyListeners();
    }
  }

  void clear() {
    _entries.clear();
    _protein = 0;
    _carbs = 0;
    _fat = 0;
    notifyListeners();
  }

  int get entryCount => _entries.length;

  MacroTotals get totals => MacroTotals(
        protein: _protein,
        carbs: _carbs,
        fat: _fat,
        totalCalories: totalCalories,
      );
}

class MacroEntry {
  final String id;
  final String name;
  final int protein;
  final int carbs;
  final int fat;
  final DateTime timestamp;

  MacroEntry({
    required this.id,
    required this.name,
    required this.protein,
    required this.carbs,
    required this.fat,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  int get calories => (protein * 4) + (carbs * 4) + (fat * 9);
}

class MacroTotals {
  final int protein;
  final int carbs;
  final int fat;
  final int totalCalories;

  MacroTotals({
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.totalCalories,
  });
}
