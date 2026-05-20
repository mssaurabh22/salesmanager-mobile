import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sales_manager_flutter/src/core/providers/app_providers.dart';
import 'package:sales_manager_flutter/src/core/widgets/app_shell.dart';
import 'package:sales_manager_flutter/src/core/widgets/async_value_view.dart';
import 'package:sales_manager_flutter/src/core/widgets/section_header.dart';
import 'package:sales_manager_flutter/src/features/timeline/data/timeline_models.dart';

class TimelineScreen extends ConsumerWidget {
  const TimelineScreen({super.key, required this.leadId});

  final int leadId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timelineValue = ref.watch(timelineProvider(leadId));

    return AppShell(
      title: 'Lead Timeline',
      body: AsyncValueView<List<TimelineEvent>>(
        value: timelineValue,
        data: (List<TimelineEvent> items) => ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            SectionHeader(
              title: 'Lead #$leadId Timeline',
              subtitle: 'Customer journey and audit trail in reverse chronological order.',
            ),
            const SizedBox(height: 16),
            ...items.map(
              (TimelineEvent event) => Padding(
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
                            Expanded(
                              child: Text(event.action, style: Theme.of(context).textTheme.titleLarge),
                            ),
                            Text(
                              _formatDate(event.timestamp),
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: Colors.black.withOpacity(0.6),
                                  ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(event.description),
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
        currentIndex: 2,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment_turned_in_rounded), label: 'Follow-ups'),
          BottomNavigationBarItem(icon: Icon(Icons.timeline_rounded), label: 'Timeline'),
        ],
      ),
    );
  }

  String _formatDate(String raw) {
    try {
      final DateTime dateTime = DateTime.parse(raw);
      return DateFormat('dd MMM, hh:mm a').format(dateTime);
    } catch (_) {
      return raw;
    }
  }
}
