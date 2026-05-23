import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/core/constants.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/features/home/home_screen.dart';

class FailureScreen extends ConsumerStatefulWidget {
  const FailureScreen({super.key});

  @override
  ConsumerState<FailureScreen> createState() => _FailureScreenState();
}

class _FailureScreenState extends ConsumerState<FailureScreen> {
  final _noteController = TextEditingController();
  int _stress = 3;
  final _tags = <String>{};
  bool _saving = false;

  static const _tagOptions = ['스트레스', '사회적', '습관', '기타'];

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _saving = true);
    try {
      final repo = ref.read(challengeRepositoryProvider);
      final active = await repo.getActiveChallenge();
      if (active == null) {
        if (mounted) context.pop();
        return;
      }
      await repo.recordFailure(
        challengeId: active.id,
        tags: _tags.toList(),
        note: _noteController.text.trim().isEmpty
            ? null
            : _noteController.text.trim(),
        stressLevel: _stress,
      );
      ref.invalidate(homeProgressProvider);
      if (!mounted) return;
      context.go('/restart');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('저장에 실패했어요. ($e)')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('실패 기록')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('괜찮아요. 기록만 남기고 다시 시작할 수 있어요.'),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: _tagOptions.map((t) {
              final selected = _tags.contains(t);
              return FilterChip(
                label: Text(t),
                selected: selected,
                onSelected: (v) {
                  setState(() {
                    if (v) {
                      _tags.add(t);
                    } else {
                      _tags.remove(t);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Text('스트레스 $_stress'),
          Slider(
            value: _stress.toDouble(),
            min: 1,
            max: 5,
            divisions: 4,
            label: '$_stress',
            onChanged: (v) => setState(() => _stress = v.round()),
          ),
          TextField(
            controller: _noteController,
            maxLines: 4,
            maxLength: QuivowConstants.failureNoteMaxLength,
            decoration: const InputDecoration(
              labelText: '메모 (선택)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _saving ? null : _submit,
            child: Text(_saving ? '저장 중…' : '기록하고 재시작 안내로'),
          ),
        ],
      ),
    );
  }
}
