import 'dart:convert';

class CalculationEntry {
  final DateTime date;
  final double weight;
  final double xcg;
  final double ycg;
  final double zcg; // NEW

  CalculationEntry({
    required this.date,
    required this.weight,
    required this.xcg,
    required this.ycg,
    required this.zcg, // NEW
  });

  Map<String, dynamic> toMap() {
    return {
      'date': date.toIso8601String(),
      'weight': weight,
      'xcg': xcg,
      'ycg': ycg,
      'zcg': zcg, // NEW
    };
  }

  factory CalculationEntry.fromMap(Map<String, dynamic> map) {
    return CalculationEntry(
      date: DateTime.parse(map['date']),
      weight: map['weight'],
      xcg: map['xcg'],
      ycg: map['ycg'],
      zcg: map['zcg'] ?? 0.0, // NEW (with a fallback just in case of old data)
    );
  }

  String toJson() => json.encode(toMap());
  factory CalculationEntry.fromJson(String source) => CalculationEntry.fromMap(json.decode(source));
}