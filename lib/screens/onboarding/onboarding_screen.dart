import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes/app_routes.dart';
import '../../providers/settings_provider.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_card.dart';

/// First-run setup: two quick questions, then straight into the app.
///
/// 1. Language (Tagalog or English), applied immediately.
/// 2. Which exam the user is taking, which sets the exam goal and vehicle.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _GoalOption {
  final String id;
  final String goal;
  final String vehicle;
  final IconData icon;
  final Color color;
  final String titleEn;
  final String titleFil;
  final String descEn;
  final String descFil;

  const _GoalOption({
    required this.id,
    required this.goal,
    required this.vehicle,
    required this.icon,
    required this.color,
    required this.titleEn,
    required this.titleFil,
    required this.descEn,
    required this.descFil,
  });
}

const List<_GoalOption> _goalOptions = [
  _GoalOption(
    id: 'moto',
    goal: 'nonpro',
    vehicle: AppVehicleTypes.motorcycle,
    icon: Icons.two_wheeler_rounded,
    color: Color(0xFF0D9488),
    titleEn: 'New license: Motorcycle',
    titleFil: 'Bagong lisensya: Motorsiklo',
    descEn: 'Non-Pro exam · 40 items · pass 30',
    descFil: 'Non-Pro exam · 40 tanong · pasado 30',
  ),
  _GoalOption(
    id: 'car',
    goal: 'nonpro',
    vehicle: AppVehicleTypes.car,
    icon: Icons.directions_car_rounded,
    color: Color(0xFF0284C7),
    titleEn: 'New license: Car',
    titleFil: 'Bagong lisensya: Kotse',
    descEn: 'Non-Pro exam · 40 items · pass 30',
    descFil: 'Non-Pro exam · 40 tanong · pasado 30',
  ),
  _GoalOption(
    id: 'pro',
    goal: 'pro',
    vehicle: AppVehicleTypes.both,
    icon: Icons.local_shipping_rounded,
    color: Color(0xFF6366F1),
    titleEn: 'Professional license',
    titleFil: 'Professional na lisensya',
    descEn: 'For PUV, truck & ride-hailing drivers · 60 items',
    descFil: 'Para sa PUV, truck at TNVS drivers · 60 tanong',
  ),
  _GoalOption(
    id: 'renewal',
    goal: 'renewal',
    vehicle: AppVehicleTypes.both,
    icon: Icons.autorenew_rounded,
    color: Color(0xFFF59E0B),
    titleEn: 'License renewal (CDE exam)',
    titleFil: 'Pag-renew ng lisensya (CDE exam)',
    descEn: 'Online validation exam · 25 items · pass 20',
    descFil: 'Online validation exam · 25 tanong · pasado 20',
  ),
];

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _page = 0;
  bool _remind = true;
  String? _selectedGoalId;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _goTo(int page) {
    setState(() => _page = page);
    _pageController.animateToPage(
      page,
      duration: const Duration(milliseconds: 280),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _finish() async {
    final option = _goalOptions.firstWhere(
      (o) => o.id == _selectedGoalId,
      orElse: () => _goalOptions.first,
    );
    final navigator = Navigator.of(context);
    final settings = context.read<SettingsProvider>();
    await settings.setExamGoal(option.goal);
    await settings.setVehicleType(option.vehicle);
    await settings.completeOnboarding();
    if (_remind) {
      // Asks for notification permission, then schedules the reminder.
      try {
        await settings.setDailyReminder(true);
      } catch (_) {}
    }
    if (!mounted) return;
    navigator.pushNamedAndRemoveUntil(AppRoutes.main, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final fil = settings.isFilipino;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: _page > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back_rounded),
                onPressed: () => _goTo(0),
              )
            : null,
        title: _StepDots(current: _page, total: 2),
        centerTitle: true,
      ),
      body: SafeArea(
        child: PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _buildLanguagePage(context, settings),
            _buildGoalPage(context, fil),
          ],
        ),
      ),
    );
  }

  Widget _buildLanguagePage(BuildContext context, SettingsProvider settings) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              gradient: AppGradients.primary,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Icon(Icons.directions_car_rounded,
                color: Colors.white, size: 34),
          ),
          const SizedBox(height: 20),
          Text(
            'Pumasa sa LTO exam!',
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.4),
          ),
          const SizedBox(height: 6),
          Text(
            'Pass your LTO exam on the first try.',
            style: theme.textTheme.bodyLarge
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 28),
          Text(
            'Pumili ng wika / Choose your language',
            style: theme.textTheme.titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),
          _LanguageCard(
            label: 'Tagalog / Filipino',
            sample: 'Mga tanong at paliwanag sa Tagalog',
            selected: settings.languageCode == 'fil',
            onTap: () => settings.setLanguageCode('fil'),
          ),
          const SizedBox(height: 10),
          _LanguageCard(
            label: 'English',
            sample: 'Questions and explanations in English',
            selected: settings.languageCode == 'en',
            onTap: () => settings.setLanguageCode('en'),
          ),
          const SizedBox(height: 8),
          Text(
            settings.isFilipino
                ? 'Mapapalitan mo ito anumang oras sa Settings.'
                : 'You can change this anytime in Settings.',
            style: theme.textTheme.bodySmall
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton(
              onPressed: () => _goTo(1),
              child: Text(settings.isFilipino ? 'Susunod' : 'Next'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGoalPage(BuildContext context, bool fil) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl, AppSpacing.sm, AppSpacing.xl, AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            fil ? 'Anong exam ang kukunin mo?' : 'Which exam are you taking?',
            style: theme.textTheme.headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800, letterSpacing: -0.4),
          ),
          const SizedBox(height: 6),
          Text(
            fil
                ? 'Ihahanda namin ang mock exam na kapareho ng totoong format.'
                : 'We will set up a mock exam that matches the real format.',
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: ListView.separated(
              itemCount: _goalOptions.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, i) {
                final o = _goalOptions[i];
                return _GoalCard(
                  option: o,
                  fil: fil,
                  selected: _selectedGoalId == o.id,
                  onTap: () => setState(() => _selectedGoalId = o.id),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            value: _remind,
            onChanged: (v) => setState(() => _remind = v),
            contentPadding: EdgeInsets.zero,
            secondary: Icon(Icons.notifications_active_rounded,
                color: theme.colorScheme.primary),
            title: Text(
              fil ? 'Paalalahanan ako araw-araw' : 'Remind me to study daily',
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              fil
                  ? 'Sa oras na karaniwan kang nag-aaral'
                  : 'At the time you usually study',
              style: theme.textTheme.bodySmall,
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: FilledButton.icon(
              onPressed: _selectedGoalId == null ? null : _finish,
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(fil ? 'Simulan ang pag-aaral' : 'Start studying'),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepDots extends StatelessWidget {
  final int current;
  final int total;

  const _StepDots({required this.current, required this.total});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(total, (i) {
        final active = i <= current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: i == current ? 26 : 10,
          height: 8,
          decoration: BoxDecoration(
            color: active ? cs.primary : cs.outlineVariant,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

class _LanguageCard extends StatelessWidget {
  final String label;
  final String sample;
  final bool selected;
  final VoidCallback onTap;

  const _LanguageCard({
    required this.label,
    required this.sample,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return CustomCard(
      onTap: onTap,
      backgroundColor:
          selected ? cs.primaryContainer : cs.surfaceContainerLow,
      borderSide:
          selected ? BorderSide(color: cs.primary, width: 2) : null,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(sample,
                    style: theme.textTheme.bodySmall
                        ?.copyWith(color: cs.onSurfaceVariant)),
              ],
            ),
          ),
          Icon(
            selected
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            color: selected ? cs.primary : cs.outline,
          ),
        ],
      ),
    );
  }
}

class _GoalCard extends StatelessWidget {
  final _GoalOption option;
  final bool fil;
  final bool selected;
  final VoidCallback onTap;

  const _GoalCard({
    required this.option,
    required this.fil,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    return CustomCard(
      onTap: onTap,
      backgroundColor:
          selected ? cs.primaryContainer : cs.surfaceContainerLow,
      borderSide:
          selected ? BorderSide(color: cs.primary, width: 2) : null,
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: option.color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(option.icon, color: option.color, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fil ? option.titleFil : option.titleEn,
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 2),
                Text(
                  fil ? option.descFil : option.descEn,
                  style: theme.textTheme.bodySmall
                      ?.copyWith(color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
          Icon(
            selected
                ? Icons.check_circle_rounded
                : Icons.radio_button_unchecked_rounded,
            color: selected ? cs.primary : cs.outline,
          ),
        ],
      ),
    );
  }
}
