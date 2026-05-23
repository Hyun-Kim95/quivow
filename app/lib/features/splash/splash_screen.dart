import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/core/theme/app_theme.dart';
import 'package:quivow_app/domain/challenge_status.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _route();
  }

  Future<void> _route() async {
    try {
      await ref.read(appBootstrapProvider.future);
      if (!mounted) return;
      final repo = ref.read(challengeRepositoryProvider);
      final settings = await repo.getSettings();
      if (!settings.hasOnboarded) {
        context.go('/onboarding');
        return;
      }
      final challenge = await repo.getLatestChallenge();
      if (challenge == null) {
        context.go('/home');
        return;
      }
      final status = ChallengeStatus.fromString(challenge.status);
      if (status == ChallengeStatus.completed) {
        context.go('/complete');
        return;
      }
      context.go('/home');
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('데이터를 불러오지 못했어요. 다시 시도해 주세요.')),
        );
        context.go('/onboarding');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Quivow',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: QuivowColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 24),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
