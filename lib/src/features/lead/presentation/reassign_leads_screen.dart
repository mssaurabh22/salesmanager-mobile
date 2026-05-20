import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sales_manager_flutter/src/core/providers/app_providers.dart';
import 'package:sales_manager_flutter/src/core/widgets/app_shell.dart';
import 'package:sales_manager_flutter/src/core/widgets/section_header.dart';

class ReassignLeadsScreen extends ConsumerStatefulWidget {
  const ReassignLeadsScreen({super.key});

  @override
  ConsumerState<ReassignLeadsScreen> createState() => _ReassignLeadsScreenState();
}

class _ReassignLeadsScreenState extends ConsumerState<ReassignLeadsScreen> {
  final TextEditingController _leadIdsController = TextEditingController(text: '1,2,3');
  final TextEditingController _assigneeController = TextEditingController(text: '2');
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Reassign Leads',
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SectionHeader(
              title: 'Transfer Ownership',
              subtitle: 'Owner/admin workflow for lead reassignment after checking customer history.',
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _leadIdsController,
              decoration: const InputDecoration(labelText: 'Lead IDs (comma separated)'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _assigneeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'New Employee ID'),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _saving ? null : _reassign,
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
              child: Text(_saving ? 'Reassigning...' : 'Reassign'),
            ),
            const SizedBox(height: 12),
            Text(
              'Use lead timeline before this step if the owner wants to review history first.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.black.withOpacity(0.65),
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _reassign() async {
    setState(() => _saving = true);
    try {
      final List<int> leadIds = _leadIdsController.text
          .split(',')
          .map((String e) => int.tryParse(e.trim()))
          .whereType<int>()
          .toList();
      final int assignedTo = int.tryParse(_assigneeController.text.trim()) ?? 0;

      final leads = await ref.read(leadRepositoryProvider).reassignLeads(
            leadIds: leadIds,
            assignedTo: assignedTo,
          );
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${leads.length} lead(s) reassigned successfully')),
      );
      ref.invalidate(leadsProvider);
    } catch (error) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }
}
