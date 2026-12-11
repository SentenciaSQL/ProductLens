import 'package:flutter/material.dart';

class AppShadows {
  const AppShadows._();

  static List<BoxShadow> card(Brightness brightness) {
    final Color color = brightness == Brightness.dark
        ? const Color(0x66000000)
        : const Color(0x140B1B33);
    return [
      BoxShadow(
        color: color,
        blurRadius: 24,
        offset: const Offset(0, 10),
      ),
    ];
  }
}
