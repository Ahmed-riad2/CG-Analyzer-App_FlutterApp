import 'package:shared_preferences/shared_preferences.dart';
import '../models/calculation_entry.dart';

class StorageService {
  static const String _firstLaunchKey = 'is_first_launch';
  static const String _userNameKey = 'user_name';
  static const String _historyKey = 'calculation_history'; // New key for history!

  // --- FIRST LAUNCH & USER SETUP ---
  static Future<bool> isFirstLaunch() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_firstLaunchKey) ?? true;
  }

  static Future<void> setFirstLaunchCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_firstLaunchKey, false);
  }

  static Future<void> saveUserName(String name) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userNameKey, name);
  }

  static Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_userNameKey);
  }

  // --- CALCULATION HISTORY (NEW) ---
  
  // Save a new calculation to the list
  static Future<void> saveCalculation(CalculationEntry entry) async {
    final prefs = await SharedPreferences.getInstance();
    
    // 1. Get the existing history (or an empty list if none exists)
    List<String> historyStrings = prefs.getStringList(_historyKey) ?? [];
    
    // 2. Add the new entry to the START of the list (so newest is on top)
    historyStrings.insert(0, entry.toJson());
    
    // 3. Save the list back to the device
    await prefs.setStringList(_historyKey, historyStrings);
  }

  // Load all saved calculations
  static Future<List<CalculationEntry>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> historyStrings = prefs.getStringList(_historyKey) ?? [];
    
    // Convert the list of JSON strings back into CalculationEntry objects
    return historyStrings.map((str) => CalculationEntry.fromJson(str)).toList();
  }
}