import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/exam_type.dart';
import '../../providers/settings_provider.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/disclaimer_banner.dart';
import 'exam_launcher.dart';

/// Lets the user pick a real-format LTO exam (Non-Pro, Pro, CDE) or a quick
/// drill, then starts it. Picking Non-Pro, Pro or CDE also saves it as the
/// user's exam goal, which the Home screen shows.
class MockTestSetupScreen extends StatefulWidget {
  const MockTestSetupScreen({super.key});

  @override
  State<MockTestSetupScreen> createState() => _MockTestSetupScreenState();
}

class _MockTestSetupScreenState extends State<MockTestSetupScreen> {
  ExamType? _selected;

  String _goalFor(ExamType t) {
    switch (t) {
      case ExamType.pro:
        return 'pro';
      case ExamType.cde:
        return 'renewal';
      default:
        return 'nonpro';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final settings = context.watch<SettingsProvider>();
    final fil = settings.isFilipino;
    final goalExam = ExamType.forGoal(settings.examGoal);
    final selected = _selected ?? goalExam;

    final ordered = [
      goalExam,
      ...ExamType.values.where((t) => t != goalExam),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(fil ? 'Mock Exam' : 'Mock Exam')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.base, AppSpacing.sm, AppSpacing.base, AppSpacing.base),
              children: [
                Text(
                  fil
                      ? 'Pumili ng exam na gaya ng totoong LTO test'
                      : 'Pick an exam that matches the real LTO test',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  fil
                      ? 'Parehong bilang ng tanong at passing score ng LTO.'
                      : 'Same number of items and passing score as LTO.',
                  style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: AppSpacing.md),
                for (final t in ordered) ...[
                  _ExamCard(
                    type: t,
                    fil: fil,
                    selected: t == selected,
                    recommended: t == goalExam,
                    onTap: () {
                      setState(() => _selected = t);
                      if (t != ExamType.quick) {
                        settings.setExamGoal(_goalFor(t));
                      }
                    },
                  ),
                  const SizedBox(height: 10),
                ],
                const SizedBox(height: AppSpacing.lg),
                const DisclaimerBanner(compact: true),
              ],
            ),
          ),
          // Sticky bottom panel: vehicle picker (when it applies) + start.
          Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              border: Border(
                top: BorderSide(color: theme.colorScheme.outlineVariant),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.base, 12, AppSpacing.base, 96),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (selected == ExamType.nonPro ||
                        selected == ExamType.quick) ...[
                      Text(
                        fil ? 'Sasakyan' : 'Vehicle',
                        style: theme.textTheme.labelLarge
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          _vehicleOption(context, settings,
                              AppVehicleTypes.motorcycle,
                              Icons.two_wheeler_rounded,
                              fil ? 'Motorsiklo' : 'Motorcycle'),
                          const SizedBox(width: 8),
                          _vehicleOption(context, settings, AppVehicleTypes.car,
                              Icons.directions_car_rounded, fil ? 'Kotse' : 'Car'),
                          const SizedBox(width: 8),
                          _vehicleOption(context, settings,
                              AppVehicleTypes.both, Icons.commute_rounded,
                              fil ? 'Pareho' : 'Both'),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: FilledButton.icon(
                        onPressed: () => launchExam(context, selected),
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: Text(
                          fil
                              ? 'Simulan: ${selected.itemCount} tanong'
                              : 'Start: ${selected.itemCount} items',
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// One of three equal-width vehicle tiles, styled like the exam cards
  /// above (tinted fill and primary border when selected).
  Widget _vehicleOption(BuildContext context, SettingsProvider settings,
      String type, IconData icon, String label) {
    final cs = Theme.of(context).colorScheme;
    final selected = settings.vehicleType == type;
    return Expanded(
      child: Material(
        color: selected ? cs.primaryContainer : cs.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.button),
          side: BorderSide(
            color: selected ? cs.primary : cs.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => settings.setVehicleType(type),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon,
                    size: 20,
                    color: selected ? cs.primary : cs.onSurfaceVariant),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: selected ? cs.primary : cs.onSurface,
                      ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExamCard extends StatelessWidget {
  final ExamType type;
  final bool fil;
  final bool selected;
  final bool recommended;
  final VoidCallback onTap;

  const _ExamCard({
    required this.type,
    required this.fil,
    required this.selected,
    required this.recommended,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return CustomCard(
      onTap: onTap,
      backgroundColor: selected ? cs.primaryContainer : null,
      borderSide: selected ? BorderSide(color: cs.primary, width: 2) : null,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: type.color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(type.icon, color: type.color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        type.title(fil),
                        style: theme.textTheme.titleSmall
                            ?.copyWith(fontWeight: FontWeight.w800),
                      ),
                    ),
                    if (recommended) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.success.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(AppRadius.pill),
                        ),
                        child: Text(
                          fil ? 'IYONG EXAM' : 'YOUR EXAM',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: AppColors.success,
                            fontWeight: FontWeight.w800,
                            fontSize: 9.5,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  type.subtitle(fil),
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 6),
                Text(
                  type.rulesLine(fil),
                  style: theme.textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: type.color,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
