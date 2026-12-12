import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes/app_routes.dart';
import '../../data/tips_data.dart';
import '../../models/exam_type.dart';
import '../../models/mock_test_result.dart';
import '../../providers/progress_provider.dart';
import '../../providers/settings_provider.dart';
import '../../services/question_repository.dart';
import '../../services/storage_service.dart';
import '../../utils/constants.dart';
import '../../widgets/ad_banner.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/disclaimer_banner.dart';
import '../../widgets/stat_card.dart';
import '../mock_test/exam_launcher.dart';

class HomeScreen extends StatefulWidget {
  final Function(int)? onNavigateTab;

  const HomeScreen({
    super.key,
    this.onNavigateTab,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late int _tipIndex;

  @override
  void initState() {
    super.initState();
    _tipIndex = Random().nextInt(TipsData.tips.length);
  }

  void _goTab(int index) => widget.onNavigateTab?.call(index);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final settings = context.watch<SettingsProvider>();
    final fil = settings.isFilipino;
    final tip = TipsData.tips[_tipIndex];
    final secondaryText =
        isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;

    StorageService storage;
    try {
      storage = context.read<StorageService>();
    } catch (_) {
      storage = settings.storageService;
    }
    QuestionRepository repository;
    try {
      repository = context.read<QuestionRepository>();
    } catch (_) {
      repository = QuestionRepository();
    }

    final wrongCount = storage.getWrongAnswerIds().length;
    final favoritesCount = storage.getFavorites().length;
    final difficultCount = storage.getDifficult().length;

    ProgressProvider? progressProvider;
    try {
      progressProvider = context.watch<ProgressProvider>();
    } catch (_) {}
    final progress =
        progressProvider?.progress ?? storage.getPracticeProgress();

    final totalQuestions =
        repository.getQuestionsForVehicle(settings.vehicleType).length;
    final practiced = progress.uniqueQuestionsAttempted.clamp(0, totalQuestions);
    final coverage = totalQuestions == 0 ? 0.0 : practiced / totalQuestions;

    final exam = ExamType.forGoal(settings.examGoal);
    final history = storage
        .getMockTestHistory()
        .where((r) => r.examType == exam.id)
        .toList();
    final MockTestResult? last = history.isNotEmpty ? history.first : null;
    final int? best = history.isEmpty
        ? null
        : history.map((r) => r.correctCount).reduce(max);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.base,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: AppGradients.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.directions_car_rounded,
                  color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppStrings.appName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.3,
                      fontSize: 17,
                    ),
                  ),
                  Text(
                    fil ? 'LTO Exam Reviewer 2026' : AppStrings.appTagline,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: secondaryText,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined, size: 22),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.settings),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.base, AppSpacing.sm, AppSpacing.base, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              fil ? 'Kaya mo ito! 💪' : 'You\'ve got this! 💪',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              fil
                  ? 'Magsanay araw-araw at pumasa sa LTO exam.'
                  : 'Practice a little every day and pass your LTO exam.',
              style: theme.textTheme.bodySmall?.copyWith(color: secondaryText),
            ),
            const SizedBox(height: AppSpacing.base),

            // 1. Your exam hero card
            _ExamHeroCard(
              exam: exam,
              fil: fil,
              last: last,
              best: best,
              onStart: () => launchExam(context, exam),
              onChange: () => _goTab(2),
            ),
            const SizedBox(height: AppSpacing.md),

            // 2. Practice progress card
            CustomCard(
              onTap: () => _goTab(1),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.menu_book_rounded,
                          color: AppColors.primary, size: 22),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          fil
                              ? 'Magsanay bawat paksa'
                              : 'Practice by topic',
                          style: theme.textTheme.titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                      ),
                      Text(
                        '$practiced / $totalQuestions',
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: secondaryText,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    child: LinearProgressIndicator(
                      value: coverage.clamp(0.0, 1.0),
                      minHeight: 8,
                      backgroundColor: isDark
                          ? const Color(0xFF1E2D3B)
                          : const Color(0xFFE0F2FE),
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          practiced >= totalQuestions && totalQuestions > 0
                              ? (fil
                                  ? 'Nasagot mo na lahat ng tanong!'
                                  : 'You have practiced every question!')
                              : (fil
                                  ? '${totalQuestions - practiced} tanong pa ang hindi mo nasasagot'
                                  : '${totalQuestions - practiced} questions left to practice'),
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: secondaryText),
                        ),
                      ),
                      Text(
                        fil ? 'Ituloy →' : 'Continue →',
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // 3. Today stats
            Row(
              children: [
                Expanded(
                  child: StatCard(
                    icon: Icons.assignment_turned_in_rounded,
                    title: fil ? 'Ngayon' : 'Today',
                    value: '${progress.questionsPracticedToday}',
                    iconColor: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    icon: Icons.analytics_rounded,
                    title: fil ? 'Tama' : 'Accuracy',
                    value: progress.totalPracticeAnswered > 0
                        ? '${progress.practiceAccuracy.toStringAsFixed(0)}%'
                        : '0%',
                    iconColor: AppColors.success,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: StatCard(
                    icon: Icons.local_fire_department_rounded,
                    title: 'Streak',
                    value: '${progress.currentStreak}',
                    iconColor: AppColors.warning,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),

            // 4. Review tools grid
            Text(
              fil ? 'Mga gamit sa pag-review' : 'Review tools',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w800, fontSize: 15),
            ),
            const SizedBox(height: AppSpacing.sm),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.75,
              children: [
                _ToolTile(
                  icon: Icons.history_edu_rounded,
                  color: AppColors.error,
                  title: fil ? 'Mga mali ko' : 'My mistakes',
                  badge: wrongCount,
                  onTap: () => Navigator.pushNamed(
                          context, AppRoutes.wrongAnswers)
                      .then((_) => setState(() {})),
                ),
                _ToolTile(
                  icon: Icons.traffic_rounded,
                  color: Colors.teal,
                  title: fil ? 'Mga road sign' : 'Road signs',
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.roadSigns),
                ),
                _ToolTile(
                  icon: Icons.bookmark_rounded,
                  color: AppColors.warning,
                  title: fil ? 'Naka-save' : 'Saved',
                  badge: favoritesCount,
                  onTap: () => Navigator.pushNamed(
                          context, AppRoutes.favorites)
                      .then((_) => setState(() {})),
                ),
                _ToolTile(
                  icon: Icons.flag_rounded,
                  color: Colors.deepOrange,
                  title: fil ? 'Mahihirap' : 'Difficult',
                  badge: difficultCount,
                  onTap: () => Navigator.pushNamed(
                          context, AppRoutes.difficult)
                      .then((_) => setState(() {})),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            const AdBannerWidget(margin: EdgeInsets.symmetric(vertical: 6)),
            const SizedBox(height: AppSpacing.md),

            // 5. Tip of the day
            CustomCard(
              gradient: isDark
                  ? const LinearGradient(
                      colors: [Color(0xFF221A0C), Color(0xFF161208)])
                  : const LinearGradient(
                      colors: [Color(0xFFFFFBEB), Color(0xFFFEF3C7)]),
              borderSide: BorderSide(
                color: AppColors.warning.withValues(alpha: 0.4),
                width: 1,
              ),
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_rounded,
                      color: AppColors.warning, size: 24),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${fil ? 'Tip ngayong araw' : 'Tip of the Day'}: ${tip.titleFor(fil)}',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: isDark
                                ? const Color(0xFFFDE68A)
                                : const Color(0xFF92400E),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          tip.contentFor(fil),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : const Color(0xFF78350F),
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            const DisclaimerBanner(compact: true),
            const SizedBox(height: AppSpacing.sm),
          ],
        ),
      ),
    );
  }
}

class _ExamHeroCard extends StatelessWidget {
  final ExamType exam;
  final bool fil;
  final MockTestResult? last;
  final int? best;
  final VoidCallback onStart;
  final VoidCallback onChange;

  const _ExamHeroCard({
    required this.exam,
    required this.fil,
    required this.last,
    required this.best,
    required this.onStart,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final lastResult = last;
    String status;
    if (lastResult == null) {
      status = fil
          ? 'Subukan ang buong mock exam para makita kung handa ka na.'
          : 'Take a full mock exam to see if you are ready.';
    } else {
      final passed = lastResult.isPassed;
      final verdict = passed
          ? (fil ? 'PASADO' : 'PASSED')
          : (fil ? 'HINDI PA PASADO' : 'NOT YET');
      status = fil
          ? 'Huling score: ${lastResult.correctCount}/${lastResult.questionCount} · $verdict'
          : 'Last score: ${lastResult.correctCount}/${lastResult.questionCount} · $verdict';
      if (best != null) {
        status += fil ? '  ·  Pinakamataas: $best' : '  ·  Best: $best';
      }
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0369A1), Color(0xFF0284C7), Color(0xFF0EA5E9)],
        ),
        borderRadius: BorderRadius.circular(AppRadius.card + 4),
        boxShadow: const [
          BoxShadow(
            color: Color(0x330284C7),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  fil ? 'ANG EXAM MO' : 'YOUR EXAM',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              const Spacer(),
              InkWell(
                onTap: onChange,
                borderRadius: BorderRadius.circular(AppRadius.pill),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  child: Text(
                    fil ? 'Palitan' : 'Change',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            exam.title(fil),
            style: theme.textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            exam.rulesLine(fil),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            status,
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.85),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primaryDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.button),
                ),
              ),
              onPressed: onStart,
              icon: const Icon(Icons.timer_outlined),
              label: Text(
                fil ? 'Simulan ang Mock Exam' : 'Start Mock Exam',
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ToolTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final int? badge;
  final VoidCallback onTap;

  const _ToolTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    return CustomCard(
      onTap: onTap,
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: isDark ? 0.22 : 0.12),
                  borderRadius: BorderRadius.circular(AppRadius.chip),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const Spacer(),
              if (badge != null && badge! > 0)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                  ),
                  child: Text(
                    '$badge',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: color,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
            ],
          ),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
