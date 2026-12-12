import 'package:flutter/material.dart';

/// The real-world LTO exam formats a user can simulate.
///
/// Item counts and passing marks follow the published LTO formats:
/// - Non-Professional written exam: 40 items, pass 30 (75%)
/// - Professional written exam: 60 items, pass 45 (75%)
/// - CDE online validation exam (license renewal): 25 items, pass 20 (80%)
///
/// Time limits are practice timers chosen for study pacing.
enum ExamType {
  nonPro(
    id: 'nonpro',
    itemCount: 40,
    passingScore: 30,
    minutes: 45,
    icon: Icons.badge_rounded,
    color: Color(0xFF0284C7),
  ),
  pro(
    id: 'pro',
    itemCount: 60,
    passingScore: 45,
    minutes: 60,
    icon: Icons.local_shipping_rounded,
    color: Color(0xFF6366F1),
  ),
  cde(
    id: 'cde',
    itemCount: 25,
    passingScore: 20,
    minutes: 30,
    icon: Icons.autorenew_rounded,
    color: Color(0xFF0D9488),
  ),
  quick(
    id: 'quick',
    itemCount: 20,
    passingScore: 15,
    minutes: 20,
    icon: Icons.bolt_rounded,
    color: Color(0xFFF59E0B),
  );

  const ExamType({
    required this.id,
    required this.itemCount,
    required this.passingScore,
    required this.minutes,
    required this.icon,
    required this.color,
  });

  final String id;
  final int itemCount;
  final int passingScore;
  final int minutes;
  final IconData icon;
  final Color color;

  double get passPercent => passingScore / itemCount * 100;

  static ExamType fromId(String? id) {
    for (final t in ExamType.values) {
      if (t.id == id) return t;
    }
    return ExamType.nonPro;
  }

  /// The exam that matches a user's stated goal from onboarding.
  static ExamType forGoal(String goal) {
    switch (goal) {
      case 'pro':
        return ExamType.pro;
      case 'renewal':
        return ExamType.cde;
      default:
        return ExamType.nonPro;
    }
  }

  String title(bool fil) {
    switch (this) {
      case ExamType.nonPro:
        return fil ? 'Non-Pro na Lisensya' : 'Non-Pro License Exam';
      case ExamType.pro:
        return fil ? 'Professional na Lisensya' : 'Professional License Exam';
      case ExamType.cde:
        return fil ? 'CDE Exam (Pag-renew ng Lisensya)' : 'CDE Exam (License Renewal)';
      case ExamType.quick:
        return fil ? 'Mabilisang Mock Exam' : 'Quick Mock Exam';
    }
  }

  String subtitle(bool fil) {
    switch (this) {
      case ExamType.nonPro:
        return fil
            ? 'Para sa bagong lisensya ng kotse o motorsiklo'
            : 'For a new car or motorcycle driver\'s license';
      case ExamType.pro:
        return fil
            ? 'Para sa mga propesyonal na drayber (PUV, truck, TNVS)'
            : 'For professional drivers (PUV, truck, ride-hailing)';
      case ExamType.cde:
        return fil
            ? 'Online validation exam bago mag-renew ng lisensya'
            : 'Online validation exam required before renewal';
      case ExamType.quick:
        return fil ? 'Maikling pagsasanay kapag kulang sa oras' : 'A short drill when you are short on time';
    }
  }

  String rulesLine(bool fil) {
    return fil
        ? '$itemCount tanong · Pasado: $passingScore (${passPercent.round()}%) · $minutes min'
        : '$itemCount items · Pass: $passingScore (${passPercent.round()}%) · $minutes min';
  }
}
