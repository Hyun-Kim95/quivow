import 'package:flutter/material.dart';
import 'package:quivow_app/core/legal_links.dart';
import 'package:url_launcher/url_launcher.dart';

class CrisisBar extends StatelessWidget {
  const CrisisBar({super.key});

  Future<void> _dial(BuildContext context, String uri) async {
    final ok = await launchUrl(Uri.parse(uri));
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('전화 연결을 열 수 없어요.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '위기·응급',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            OutlinedButton.icon(
              onPressed: () => _dial(context, LegalLinks.emergencyTel),
              icon: const Icon(Icons.phone, size: 18),
              label: const Text(LegalLinks.emergencyLabel),
            ),
            OutlinedButton.icon(
              onPressed: () =>
                  _dial(context, LegalLinks.suicidePreventionTel),
              icon: const Icon(Icons.support_agent, size: 18),
              label: const Text(LegalLinks.suicidePreventionLabel),
            ),
          ],
        ),
      ],
    );
  }
}
