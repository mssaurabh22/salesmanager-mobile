import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sales_manager_flutter/src/core/providers/app_providers.dart';
import 'package:sales_manager_flutter/src/core/widgets/app_shell.dart';
import 'package:sales_manager_flutter/src/core/widgets/async_value_view.dart';
import 'package:sales_manager_flutter/src/core/widgets/metric_card.dart';
import 'package:sales_manager_flutter/src/core/widgets/section_header.dart';
import 'package:sales_manager_flutter/src/features/dashboard/data/dashboard_models.dart';

class EmployeeDashboardScreen extends ConsumerWidget {
  const EmployeeDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardValue = ref.watch(employeeDashboardProvider);

    return AppShell(
      title: 'Employee Dashboard',
      body: AsyncValueView<EmployeeDashboard>(
        value: dashboardValue,
        data: (EmployeeDashboard dashboard) => ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            const SectionHeader(
              title: 'Daily Cockpit',
              subtitle: 'Everything an employee needs for leads, meetings, notes, and follow-up discipline.',
            ),
            const SizedBox(height: 18),
            Row(
              children: <Widget>[
                Expanded(
                  child: MetricCard(
                    label: 'Today Follow-ups',
                    value: dashboard.todayFollowUps.toString(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: MetricCard(
                    label: 'Missed',
                    value: dashboard.missedFollowUps.toString(),
                    accentColor: const Color(0xFFD1462F),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(
                  child: MetricCard(
                    label: 'Total Leads',
                    value: dashboard.totalLeads.toString(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: MetricCard(
                    label: 'Activities Today',
                    value: dashboard.activitiesToday.toString(),
                    accentColor: const Color(0xFFC66A1A),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            _ActionTile(
              title: 'Add New Customer',
              subtitle: 'Quick lead entry from call or field visit',
              onTap: () => context.push('/lead/new'),
            ),
            _ActionTile(
              title: 'Log Meeting / Call / WhatsApp',
              subtitle: 'Capture notes and engagement details',
              onTap: () => context.push('/activity/new'),
            ),
            _ActionTile(
              title: 'Today\'s Follow-ups',
              subtitle: 'Complete scheduled customer work',
              onTap: () => context.push('/followups/today'),
            ),
            _ActionTile(
              title: 'Missed Follow-ups',
              subtitle: 'Recover risky customer commitments',
              onTap: () => context.push('/followups/missed'),
            ),
            _ActionTile(
              title: 'Lead Timeline',
              subtitle: 'Review full customer journey',
              onTap: () => context.push('/timeline/1'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(
        currentIndex: 0,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment_turned_in_rounded), label: 'Follow-ups'),
          BottomNavigationBarItem(icon: Icon(Icons.timeline_rounded), label: 'Timeline'),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          title: Text(title, style: Theme.of(context).textTheme.titleLarge),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(subtitle),
          ),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: onTap,
        ),
      ),
    );
  }
}
