import 'dart:math' as math;

/// Reflect a moving point into [0, extent], even after a large delta.
double reflectedPosition(double travel, double extent) {
  if (!extent.isFinite || !travel.isFinite || extent <= 0) return 0;
  final period = extent * 2;
  final offset = travel % period;
  return math.min(offset, period - offset);
}
