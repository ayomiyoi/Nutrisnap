import 'package:flutter/material.dart';

abstract class AppColors {
  // ── Primary ──────────────────────────────────────────────────────────────
  static const primary       = Color(0xFF4CAF50);
  static const primaryDark   = Color(0xFF388E3C);
  static const primaryLight  = Color(0xFFC8E6C9);
  static const primarySoft   = Color(0xFFF1F8F1);
  static const primarySplash = Color(0xFFE8F5E9);

  // ── Accent ───────────────────────────────────────────────────────────────
  static const accent        = Color(0xFFFF7043); // oranye — kontras hangat
  static const accentLight   = Color(0xFFFBE9E7);
  static const accentYellow  = Color(0xFFFFC107);
  static const accentBlue    = Color(0xFF42A5F5);

  // ── Background & Surface ─────────────────────────────────────────────────
  static const background    = Color(0xFFF7FAF7);
  static const surface       = Colors.white;
  static const surfaceGrey   = Color(0xFFF4F6F4);

  // ── Text ─────────────────────────────────────────────────────────────────
  static const textPrimary   = Color(0xFF1B2B1C);
  static const textSecondary = Color(0xFF5A7A5C);
  static const textMuted     = Color(0xFFADBFAE);

  // ── Misc ─────────────────────────────────────────────────────────────────
  static const divider       = Color(0xFFEEF2EE);
  static const cardShadow    = Color(0x184CAF50);

  static const border        = Color(0xFFE0E0E0);
  static const error         = Color(0xFFD32F2F);
  static const success       = Color(0xFF388E3C);
  static const grey          = Color(0xFF9E9E9E);
  static const lightGrey     = Color(0xFFF5F5F5);
  static const darkGrey      = Color(0xFF616161);
  static const textDark      = Color(0xFF212121);
}