import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/features/notifications/notification_service.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('설정')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('알림'),
            subtitle: const Text('기본 꺼짐 · 켜면 로컬 알림 사용'),
            value: _notifications ?? false,
            onChanged: (v) async {
              if (v) {
                await NotificationService.instance.requestPermission();
              } else {
                await NotificationService.instance.cancelAll();
              }
              await ref
                  .read(challengeRepositoryProvider)
                  .setNotificationsEnabled(v);
              setState(() => _notifications = v);
            },
          ),
          ListTile(
            title: const Text('테마'),
            subtitle: Text(_theme ?? 'system'),
            onTap: () async {
              final next = switch (_theme) {
                'system' => 'light',
                'light' => 'dark',
                _ => 'system',
              };
              await ref.read(challengeRepositoryProvider).setTheme(next);
              setState(() => _theme = next);
            },
          ),
          const Divider(),
          ListTile(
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
                await ref.read(challengeRepositoryProvider).deleteAllData();
                if (context.mounted) context.go('/onboarding');
              }
            },
          ),
          const ListTile(
            title: Text('Quivow'),
            subtitle: Text('버전 1.0.0 · 로컬 전용'),
          ),
        ],
      ),
    );
  }
}
