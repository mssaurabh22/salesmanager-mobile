import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sales_manager_flutter/src/core/providers/app_providers.dart';
import 'package:sales_manager_flutter/src/core/widgets/app_shell.dart';
import 'package:sales_manager_flutter/src/core/widgets/async_value_view.dart';
import 'package:sales_manager_flutter/src/core/widgets/section_header.dart';
import 'package:sales_manager_flutter/src/features/report/data/report_models.dart';

class ReportsScreen extends ConsumerWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reportValue = ref.watch(employeePerformanceReportProvider);

    return AppShell(
      title: 'Reports',
      body: AsyncValueView<List<EmployeePerformanceReport>>(
        value: reportValue,
        data: (List<EmployeePerformanceReport> items) => ListView(
          padding: const EdgeInsets.all(20),
          children: <Widget>[
            const SectionHeader(
              title: 'Reports & Analytics',
              subtitle: 'Owner-facing insights for employee performance, conversion, and compliance.',
            ),
            const SizedBox(height: 16),
            ...items.map(
              (EmployeePerformanceReport item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text('Employee #${item.employeeId}', style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 8),
                        Text('Leads handled: ${item.leadsHandled}'),
                        Text('Activities count: ${item.activitiesCount}'),
                        Text('Conversion rate: ${item.conversionRate.toStringAsFixed(1)}%'),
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
          BottomNavigationBarItem(icon: Icon(Icons.people_alt_rounded), label: 'Reassign'),
          BottomNavigationBarItem(icon: Icon(Icons.insights_rounded), label: 'Reports'),
        ],
      ),
    );
  }
}
