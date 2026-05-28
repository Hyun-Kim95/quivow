import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quivow_app/core/constants.dart';
import 'package:quivow_app/core/providers/app_providers.dart';
import 'package:quivow_app/widgets/crisis_bar.dart';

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
  bool _confirmed = false;

  static const _tagOptions = ['스트레스', '사회적', '습관', '기타'];

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<bool> _confirmRecord() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('실패를 기록할까요?'),
        content: const Text(
          '괜찮아요. 기록은 나중에 다시 시작할 때 도움이 됩니다. '
          '확정 후에는 이 챌린지를 되돌릴 수 없어요.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('아니요'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('기록하기'),
          ),
        ],
      ),
    );
    return ok == true;
  }

  Future<void> _submit() async {
    if (!_confirmed) {
      final ok = await _confirmRecord();
      if (!ok) return;
      setState(() => _confirmed = true);
    }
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
      ref.invalidate(challengeProgressProvider);
      if (!mounted) return;
      context.go('/restart');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('저장에 실패했어요. 챌린지는 계속 진행 중이에요.')),
        );
        setState(() => _confirmed = false);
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
          const Text(
            '비난하지 않을게요. 선택 사항만 남기고 저장할 수 있어요.',
          ),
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
          Semantics(
            button: true,
            label: '실패 기록 저장',
            child: FilledButton(
              onPressed: _saving ? null : _submit,
              child: Text(_saving ? '저장 중…' : '기록하기'),
            ),
          ),
          const SizedBox(height: 32),
          const CrisisBar(),
        ],
      ),
    );
  }
}
