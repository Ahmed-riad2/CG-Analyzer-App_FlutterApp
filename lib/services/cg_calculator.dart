import 'dart:math' as math;

class CGCalculator {
  static Map<String, double> calculate({
    required double w,
    required double wb,
    required double f2,
    required double f3,
    required double f5,
    required double tr,
  }) {
    // Alpha is now a constant 20 degrees as requested
    const double alphaDeg = 20.0;
    double aRad = alphaDeg * (math.pi / 180.0);

    // 1. Calculate Xcg: (F2 * WB) / W
    double xcg = (f2 * wb) / w;

    // 2. Calculate Ycg: ((F3 * cos(alpha) * WB) - (W * cos(alpha) * Xcg)) / (W * sin(alpha))
    double part1 = f3 * math.cos(aRad) * wb;
    double part2 = w * math.cos(aRad) * xcg;
    double ycg = (part1 - part2) / (w * math.sin(aRad));

    // 3. Calculate Zcg: (Tr / 2) - (F5 * Tr / W)
    double zcg = (tr / 2) - ((f5 * tr) / w);

    return {
      'xcg': xcg,
      'ycg': ycg,
      'zcg': zcg,
    };
  }
}