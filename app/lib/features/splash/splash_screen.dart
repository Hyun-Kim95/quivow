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
  String? _error;
  int _retries = 0;

  @override
  void initState() {
    super.initState();
    _route();
  }

  Future<void> _route() async {
    setState(() {
      _error = null;
    });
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
      if (!mounted) return;
      setState(() {
        _retries++;
        _error = '데이터를 불러오지 못했어요.';
      });
      if (_retries < 2) {
        await Future<void>.delayed(const Duration(milliseconds: 600));
        if (mounted) await _route();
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
            if (_error == null)
              const CircularProgressIndicator()
            else ...[
              Text(_error!),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  _retries = 0;
                  _route();
                },
                child: const Text('다시 시도'),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => context.go('/onboarding'),
                child: const Text('온보딩으로'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
