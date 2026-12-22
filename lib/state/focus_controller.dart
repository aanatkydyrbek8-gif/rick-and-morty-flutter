import 'dart:async';

import 'package:flutter/foundation.dart';

import '../core/constants/app_constants.dart';
import '../models/app_enums.dart';

class FocusController {
  FocusController({required this.onChanged});

  final VoidCallback onChanged;

  FocusMode _mode = FocusMode.study;
  int _secondsRemaining = AppConstants.defaultFocusMinutes * 60;
  bool _isRunning = false;
  int _totalFocusSeconds = 0;
  Timer? _timer;

  FocusMode get mode => _mode;
  int get secondsRemaining => _secondsRemaining;
  bool get isRunning => _isRunning;
  int get totalFocusSeconds => _totalFocusSeconds;

  String get formattedTime {
    final m = (_secondsRemaining ~/ 60).toString().padLeft(2, '0');
    final s = (_secondsRemaining % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  void setMode(FocusMode mode) {
    if (_mode == mode) return;
    _mode = mode;
    onChanged();
  }

  void start() {
    if (_isRunning) return;
    _isRunning = true;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    onChanged();
  }

  void pause() {
    _isRunning = false;
    _timer?.cancel();
    onChanged();
  }

  void reset() {
    pause();
    _secondsRemaining = AppConstants.defaultFocusMinutes * 60;
    onChanged();
  }

  void _tick() {
    if (_secondsRemaining <= 0) {
      pause();
      _totalFocusSeconds += AppConstants.defaultFocusMinutes * 60;
      _secondsRemaining = AppConstants.defaultFocusMinutes * 60;
      onChanged();
      return;
    }
    _secondsRemaining--;
    onChanged();
  }

  void dispose() => _timer?.cancel();
}
