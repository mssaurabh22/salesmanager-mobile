import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sales_manager_flutter/src/core/providers/app_providers.dart';
import 'package:sales_manager_flutter/src/core/widgets/app_shell.dart';
import 'package:sales_manager_flutter/src/core/widgets/async_value_view.dart';
import 'package:sales_manager_flutter/src/core/widgets/section_header.dart';
import 'package:sales_manager_flutter/src/core/widgets/status_chip.dart';
import 'package:sales_manager_flutter/src/features/followup/data/followup_models.dart';

class TodayFollowUpsScreen extends ConsumerWidget {
  const TodayFollowUpsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final followUpsValue = ref.watch(todayFollowUpsProvider);

    return AppShell(
      title: 'Today\'s Follow-ups',
      body: AsyncValueView<List<FollowUpResponse>>(
        value: followUpsValue,
        data: (List<FollowUpResponse> items) => ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            const SectionHeader(
              title: 'Today\'s Follow-ups',
              subtitle: 'Daily cockpit for scheduled calls, meetings, and promised callbacks.',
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
                            StatusChip(label: item.status, color: const Color(0xFF005F52)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text('Follow-up time: ${item.followUpTime}'),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(
        currentIndex: 1,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment_turned_in_rounded), label: 'Follow-ups'),
          BottomNavigationBarItem(icon: Icon(Icons.timeline_rounded), label: 'Timeline'),
        ],
      ),
    );
  }
}
