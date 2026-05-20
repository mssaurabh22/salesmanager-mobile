import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sales_manager_flutter/src/core/providers/app_providers.dart';
import 'package:sales_manager_flutter/src/core/widgets/app_shell.dart';
import 'package:sales_manager_flutter/src/core/widgets/async_value_view.dart';
import 'package:sales_manager_flutter/src/core/widgets/section_header.dart';
import 'package:sales_manager_flutter/src/core/widgets/status_chip.dart';
import 'package:sales_manager_flutter/src/features/followup/data/followup_models.dart';

class MissedFollowUpsScreen extends ConsumerWidget {
  const MissedFollowUpsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final followUpsValue = ref.watch(missedFollowUpsProvider);

    return AppShell(
      title: 'Missed Follow-ups',
      body: AsyncValueView<List<FollowUpResponse>>(
        value: followUpsValue,
        data: (List<FollowUpResponse> items) => ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            const SectionHeader(
              title: 'Missed Follow-ups',
              subtitle: 'Risk-focused recovery list for follow-ups that were not completed on time.',
            ),
            const SizedBox(height: 16),
            ...items.map(
              (FollowUpResponse item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            Text('Lead #${item.leadId}', style: Theme.of(context).textTheme.titleLarge),
                            StatusChip(label: item.status, color: const Color(0xFFD1462F)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text('Scheduled time: ${item.followUpTime}'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
