import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sales_manager_flutter/src/core/providers/app_providers.dart';
import 'package:sales_manager_flutter/src/core/widgets/app_shell.dart';
import 'package:sales_manager_flutter/src/core/widgets/async_value_view.dart';
import 'package:sales_manager_flutter/src/core/widgets/metric_card.dart';
import 'package:sales_manager_flutter/src/core/widgets/section_header.dart';
import 'package:sales_manager_flutter/src/features/dashboard/data/dashboard_models.dart';

class OwnerDashboardScreen extends ConsumerWidget {
  const OwnerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardValue = ref.watch(ownerDashboardProvider);

    return AppShell(
      title: 'Owner Dashboard',
      body: AsyncValueView<OwnerDashboard>(
        value: dashboardValue,
        data: (OwnerDashboard dashboard) => ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            const SectionHeader(
              title: 'Business Control Center',
              subtitle: 'Pipeline, forecasting, employee performance, and transfer operations.',
            ),
            const SizedBox(height: 18),
            MetricCard(
              label: 'Revenue Forecast',
              value: '₹ ${dashboard.revenueForecast.toStringAsFixed(0)}',
              accentColor: const Color(0xFFC66A1A),
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(child: MetricCard(label: 'Total Leads', value: dashboard.totalLeads.toString())),
                const SizedBox(width: 12),
                Expanded(child: MetricCard(label: 'Hot Leads', value: dashboard.hotLeads.toString())),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: <Widget>[
                Expanded(child: MetricCard(label: 'Warm Leads', value: dashboard.warmLeads.toString())),
                const SizedBox(width: 12),
                Expanded(child: MetricCard(label: 'Cold Leads', value: dashboard.coldLeads.toString())),
              ],
            ),
            const SizedBox(height: 20),
            _OwnerActionTile(
              title: 'Lead Reassignment',
              subtitle: 'Transfer customers to another employee',
              onTap: () => context.push('/reassign'),
            ),
            _OwnerActionTile(
              title: 'Reports & Analytics',
              subtitle: 'Performance, conversion, and follow-up compliance',
              onTap: () => context.push('/reports'),
            ),
            _OwnerActionTile(
              title: 'Lead Timeline',
              subtitle: 'Inspect customer history before changes',
              onTap: () => context.push('/timeline/1'),
            ),
            const SizedBox(height: 8),
            Text('Employee Activity Today', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            ...dashboard.employeePerformance.map(
              (EmployeeActivitySummary item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: ListTile(
                    title: Text('Employee #${item.employeeId}'),
                    subtitle: Text('${item.activitiesToday} activities today'),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(
        currentIndex: 0,
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people_alt_rounded), label: 'Reassign'),
          BottomNavigationBarItem(icon: Icon(Icons.insights_rounded), label: 'Reports'),
        ],
      ),
    );
  }
}

class _OwnerActionTile extends StatelessWidget {
  const _OwnerActionTile({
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
