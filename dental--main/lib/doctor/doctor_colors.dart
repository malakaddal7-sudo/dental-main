import 'package:flutter/material.dart';

class DC {
  // ─────────────────────────────
  // BACKGROUND
  // ─────────────────────────────
  static const Color bg = Color(0xFF0F172A);
  static const Color surface = Color(0xFF1E293B);
  static const Color card = Color(0xFF1E293B);

  static const LinearGradient bgGrad = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF0F172A),
      Color(0xFF020617),
    ],
  );

  // ─────────────────────────────
  // BORDERS
  // ─────────────────────────────
  static const Color border = Color(0xFF334155);
  static const Color borderFaint = Color(0xFF1E293B);

  // ─────────────────────────────
  // MAIN COLORS
  // ─────────────────────────────
  static const Color green = Color(0xFF22C55E);
  static const Color greenGlow = Color(0x3322C55E);

  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);
  static const Color info = Color(0xFF38BDF8);

  // ─────────────────────────────
  // TEXT
  // ─────────────────────────────
  static const Color text = Colors.white;
  static const Color textSub = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);

  // ─────────────────────────────
  // CARD STYLE
  // ─────────────────────────────
  static final BoxDecoration cardDecoration = BoxDecoration(
    color: card,
    borderRadius: BorderRadius.circular(14),
    border: Border.all(color: border),
  );
}