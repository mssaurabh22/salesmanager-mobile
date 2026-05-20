import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sales_manager_flutter/src/core/providers/app_providers.dart';
import 'package:sales_manager_flutter/src/core/widgets/app_shell.dart';
import 'package:sales_manager_flutter/src/core/widgets/section_header.dart';

class LeadFormScreen extends ConsumerStatefulWidget {
  const LeadFormScreen({super.key});

  @override
  ConsumerState<LeadFormScreen> createState() => _LeadFormScreenState();
}

class _LeadFormScreenState extends ConsumerState<LeadFormScreen> {
  final TextEditingController _customerNameController = TextEditingController();
  final TextEditingController _businessNameController = TextEditingController();
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _expectedValueController = TextEditingController();
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Create Lead',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SectionHeader(
              title: 'Quick Lead Entry',
              subtitle: 'Designed for both calling and field visit capture.',
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _customerNameController,
              decoration: const InputDecoration(labelText: 'Customer Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _businessNameController,
              decoration: const InputDecoration(labelText: 'Business Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _contactController,
              decoration: const InputDecoration(labelText: 'Contact Number'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _expectedValueController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Expected Value'),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _saving ? null : _saveLead,
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
              child: Text(_saving ? 'Saving...' : 'Save Lead'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveLead() async {
    setState(() => _saving = true);
    try {
      final lead = await ref.read(leadRepositoryProvider).createLead(
            customerName: _customerNameController.text.trim(),
            businessName: _businessNameController.text.trim().isEmpty ? null : _businessNameController.text.trim(),
            contactNumber: _contactController.text.trim(),
            email: _emailController.text.trim().isEmpty ? null : _emailController.text.trim(),
            expectedValue: double.tryParse(_expectedValueController.text.trim()),
          );
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lead #${lead.id} created successfully')),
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
