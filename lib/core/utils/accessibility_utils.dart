import 'package:flutter/material.dart';

/// Accessibility utilities for semantic widgets and screen reader support
class AccessibilityUtils {
  /// Build semantic label for counter with current count
  static String counterLabel(int count, String zikrName) {
    return '$zikrName, count $count';
  }

  /// Build semantic label for buttons
  static String buttonLabel(String action, [String? description]) {
    return description != null ? '$action, $description' : action;
  }

  /// Get text scale for extra large text mode
  static double getTextScale(bool extraLarge) {
    return extraLarge ? 1.3 : 1.0;
  }

  /// Get button padding for large button mode
  static EdgeInsets getButtonPadding(bool largeButtons) {
    if (largeButtons) {
      return const EdgeInsets.symmetric(horizontal: 48, vertical: 24);
    }
    return const EdgeInsets.symmetric(horizontal: 40, vertical: 20);
  }

  /// Create accessible container for counter display
  static Semantics createAccessibleContainer({
    required int count,
    required String zikrName,
    required Widget child,
  }) {
    return Semantics(
      label: counterLabel(count, zikrName),
      button: false,
      enabled: true,
      child: child,
    );
  }
}
