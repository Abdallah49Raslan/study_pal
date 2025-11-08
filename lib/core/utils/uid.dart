import 'dart:math';

class Uid {
  static final _rng = Random();
  static String make([String prefix = 'id']) =>
      '$prefix-${DateTime.now().millisecondsSinceEpoch}-${_rng.nextInt(1<<20)}';
}
