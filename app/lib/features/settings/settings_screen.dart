import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/core/legal_links.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/core/providers/theme_mode_provider.dart';
import 'package:quivow_app/core/ui_baseline.dart';
import 'package:quivow_app/features/legal/legal_document_screen.dart';
import 'package:quivow_app/features/notifications/notification_service.dart';
import 'package:quivow_app/widgets/quivow_card.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool? _notifications;
  String? _theme;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final s = await ref.read(challengeRepositoryProvider).getSettings();
    setState(() {
      _notifications = s.notificationsEnabled;
      _theme = s.theme;
    });
  }

  void _openLegal(String title, String body) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LegalDocumentScreen(title: title, body: body),
      ),
    );
  }

  Future<void> _debugAdvance(int days) async {
    await ref.read(challengeRepositoryProvider).debugAdvanceDays(days);
    ref.invalidate(challengeProgressProvider);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('디버그: +$days일 적용됨')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('설정')),
      body: ListView(
        padding: UiBaseline.screenPadding,
        children: [
          QuivowCard(
            padding: EdgeInsets.zero,
            child: SwitchListTile(
              title: const Text('알림'),
              subtitle: const Text('기본 꺼짐 · 켜면 매일 09:00 리마인더'),
              value: _notifications ?? false,
              onChanged: _notifications == null
                  ? null
                  : (v) async {
                      if (v) {
                        await NotificationService.instance.requestPermission();
                      } else {
                        await NotificationService.instance.cancelAll();
                      }
                      await ref
                          .read(challengeRepositoryProvider)
                          .setNotificationsEnabled(v);
                      if (v) {
                        await ref
                            .read(challengeRepositoryProvider)
                            .syncNotificationsIfEnabled();
                      }
                      setState(() => _notifications = v);
                    },
            ),
          ),
          const SizedBox(height: UiBaseline.elementGap),
          QuivowCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              title: const Text('테마'),
              subtitle: Text(_theme ?? '불러오는 중...'),
              onTap: _theme == null
                  ? null
                  : () async {
                      final next = switch (_theme) {
                        'system' => 'light',
                        'light' => 'dark',
                        _ => 'system',
                      };
                      await ref.read(challengeRepositoryProvider).setTheme(next);
                      ref.invalidate(themeModeProvider);
                      setState(() => _theme = next);
                    },
            ),
          ),
          const SizedBox(height: UiBaseline.elementGap),
          QuivowCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                ListTile(
                  title: const Text(LegalLinks.disclaimerTitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _openLegal(
                    LegalLinks.disclaimerTitle,
                    LegalLinks.disclaimerBody,
                  ),
                ),
                ListTile(
                  title: const Text(LegalLinks.privacyTitle),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => _openLegal(
                    LegalLinks.privacyTitle,
                    LegalLinks.privacyBody,
                  ),
                ),
                const ListTile(
                  title: Text('데이터 저장'),
                  subtitle: Text('챌린지·실패 기록은 이 기기에만 저장됩니다.'),
                ),
              ],
            ),
          ),
          const SizedBox(height: UiBaseline.elementGap),
          QuivowCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              title: const Text('모든 데이터 삭제'),
              textColor: Theme.of(context).colorScheme.error,
              onTap: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    title: const Text('삭제 확인'),
                    content: const Text('챌린지·실패 기록이 모두 삭제됩니다.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, false),
                        child: const Text('취소'),
                      ),
                      TextButton(
                        onPressed: () => Navigator.pop(ctx, true),
                        child: const Text('삭제'),
                      ),
                    ],
                  ),
                );
                if (ok == true) {
                  await NotificationService.instance.cancelAll();
                  await ref.read(challengeRepositoryProvider).deleteAllData();
                  if (context.mounted) context.go('/onboarding');
                }
              },
            ),
          ),
          if (kDebugMode) ...[
            const SizedBox(height: UiBaseline.elementGap),
            QuivowCard(
              padding: EdgeInsets.zero,
              child: Column(
                children: [
                  const ListTile(
                    title: Text('개발자 메뉴'),
                    subtitle: Text('디버그 빌드에서만 표시'),
                  ),
                  ListTile(
                    title: const Text('+1일 시뮬'),
                    onTap: () => _debugAdvance(1),
                  ),
                  ListTile(
                    title: const Text('+7일 시뮬'),
                    onTap: () => _debugAdvance(7),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: UiBaseline.elementGap),
          const QuivowCard(
            padding: EdgeInsets.zero,
            child: ListTile(
              title: Text('Quivow'),
              subtitle: Text('버전 1.0.0 · 로컬 전용'),
            ),
          ),
        ],
      ),
    );
  }
}
