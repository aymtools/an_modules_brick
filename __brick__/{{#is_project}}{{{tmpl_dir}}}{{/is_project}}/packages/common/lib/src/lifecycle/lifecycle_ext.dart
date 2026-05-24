import 'package:anlifecycle/anlifecycle.dart';
import 'package:flutter/widgets.dart';

extension BuildContextLifecycleExt on BuildContext {
  Lifecycle get lifecycle => Lifecycle.of(this);
}
