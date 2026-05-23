import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quivow_app/app.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/features/notifications/notification_service.dart';

class _LifecycleObserver with WidgetsBindingObserver {
  _LifecycleObserver(this._onForeground);
  final Future<void> Function() _onForeground;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _onForeground();
    }
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.instance.initialize();

  final container = ProviderContainer();
  final observer = _LifecycleObserver(() async {
    await container.read(challengeRepositoryProvider).refreshProgressOnForeground(
          DateTime.now(),
        );
  });
  WidgetsBinding.instance.addObserver(observer);

  runApp(
    UncontrolledProviderScope(
      container: container,
      child: const QuivowApp(),
    ),
  );
}
