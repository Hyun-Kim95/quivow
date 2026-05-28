import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/core/constants.dart';
import 'package:quivow_app/core/legal_links.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/core/theme/app_theme.dart';
import 'package:quivow_app/features/legal/legal_document_screen.dart';
import 'package:quivow_app/features/notifications/notification_service.dart';
import 'package:quivow_app/widgets/quivow_buttons.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final _definitionController = TextEditingController(
    text: '술·담배·카페인 등 나에게 맞는 금주·금연 범위를 지킵니다.',
  );
  int _targetDays = QuivowConstants.defaultTargetDays;
  bool _ageOk = false;
  bool _disclaimerOk = false;
  bool _loading = false;

  bool get _canStart => _ageOk && _disclaimerOk && !_loading;

  @override
  void dispose() {
    _definitionController.dispose();
    super.dispose();
  }

  void _openLegal(String title, String body) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LegalDocumentScreen(title: title, body: body),
      ),
    );
  }

  Future<void> _start({bool requestNotifications = false}) async {
    if (!_canStart) return;
    setState(() => _loading = true);
    try {
      final repo = ref.read(challengeRepositoryProvider);
      if (requestNotifications) {
        await NotificationService.instance.requestPermission();
        await repo.setNotificationsEnabled(true);
      }
      await repo.startNewChallenge(
        targetDays: _targetDays,
        abstinenceDefinition: _definitionController.text.trim(),
      );
      await repo.setHasOnboarded(true);
      ref.invalidate(challengeProgressProvider);
      if (!mounted) return;
      context.go('/home');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('저장에 실패했어요. 다시 시도해 주세요.')),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('시작하기')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          children: [
            Text(
              'Quivow',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: QuivowColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              '42일 동안, 몸속 독소가 조금씩 빠져나가는 여정을 함께해요.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            Text('목표 일수', style: Theme.of(context).textTheme.titleSmall),
            Slider(
              value: _targetDays.toDouble(),
              min: 1,
              max: 42,
              divisions: 41,
              label: '$_targetDays일',
              onChanged: (v) => setState(() => _targetDays = v.round()),
            ),
            Center(child: Text('$_targetDays일')),
            const SizedBox(height: 16),
            TextField(
              controller: _definitionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: '금주·금연 범위 확인',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            CheckboxListTile(
              value: _ageOk,
              onChanged: (v) => setState(() => _ageOk = v ?? false),
              title: const Text(LegalLinks.ageNotice),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),
            CheckboxListTile(
              value: _disclaimerOk,
              onChanged: (v) => setState(() => _disclaimerOk = v ?? false),
              title: const Text('면책·앱 안내를 읽고 이해했어요.'),
              subtitle: TextButton(
                onPressed: () => _openLegal(
                  LegalLinks.disclaimerTitle,
                  LegalLinks.disclaimerBody,
                ),
                child: const Text('면책 전문 보기'),
              ),
              controlAffinity: ListTileControlAffinity.leading,
              contentPadding: EdgeInsets.zero,
            ),
            const SizedBox(height: 24),
            Semantics(
              button: true,
              label: '챌린지 시작',
              child: QuivowPrimaryButton(
                label: _loading ? '저장 중…' : '챌린지 시작',
                enabled: _canStart,
                onPressed: _canStart ? () => _start() : null,
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: _loading || !_canStart
                  ? null
                  : () => _start(requestNotifications: true),
              child: const Text('알림 켜고 시작 (선택)'),
            ),
          ],
        ),
      ),
    );
  }
}
