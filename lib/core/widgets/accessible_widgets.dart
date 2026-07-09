import 'package:flutter/material.dart';
import '../utils/accessibility_utils.dart';

/// Accessible widgets with semantic support
/// All widgets include TalkBack/VoiceOver labels
class AccessibleButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String label;
  final String? hint;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final bool largeMode;

  const AccessibleButton({
    Key? key,
    required this.onPressed,
    required this.label,
    this.hint,
    this.width,
    this.height,
    this.backgroundColor,
    this.largeMode = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      hint: hint,
      button: true,
      enabled: true,
      onTap: onPressed,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          padding: AccessibilityUtils.getButtonPadding(largeMode),
          minimumSize: Size(width ?? 100, height ?? 56),
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

/// Accessible counter display with semantic support
class AccessibleCounter extends StatelessWidget {
  final int count;
  final String zikrName;
  final double size;
  final Color color;

  const AccessibleCounter({
    Key? key,
    required this.count,
    required this.zikrName,
    this.size = 200,
    this.color = const Color(0xFF00897B),
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AccessibilityUtils.counterLabel(count, zikrName),
      container: true,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withOpacity(0.2),
          border: Border.all(color: color, width: 2),
        ),
        child: Center(
          child: Text(
            '$count',
            style: TextStyle(
              fontSize: size * 0.4,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ),
      ),
    );
  }
}
