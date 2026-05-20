import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sales_manager_flutter/src/core/providers/app_providers.dart';
import 'package:sales_manager_flutter/src/core/widgets/app_shell.dart';
import 'package:sales_manager_flutter/src/core/widgets/section_header.dart';

class ActivityFormScreen extends ConsumerStatefulWidget {
  const ActivityFormScreen({super.key});

  @override
  ConsumerState<ActivityFormScreen> createState() => _ActivityFormScreenState();
}

class _ActivityFormScreenState extends ConsumerState<ActivityFormScreen> {
  final TextEditingController _leadIdController = TextEditingController(text: '1');
  final TextEditingController _typeController = TextEditingController(text: 'CALL');
  final TextEditingController _notesController = TextEditingController();
  final TextEditingController _gpsLatController = TextEditingController();
  final TextEditingController _gpsLongController = TextEditingController();
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    return AppShell(
      title: 'Log Activity',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SectionHeader(
              title: 'Customer Interaction',
              subtitle: 'Use this flow for calls, meetings, WhatsApp updates, emails, and notes.',
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _leadIdController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Lead ID'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _typeController,
              decoration: const InputDecoration(labelText: 'Activity Type'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesController,
              maxLines: 4,
              decoration: const InputDecoration(labelText: 'Notes'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _gpsLatController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'GPS Latitude'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _gpsLongController,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(labelText: 'GPS Longitude'),
            ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _saving ? null : _saveActivity,
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
              child: Text(_saving ? 'Saving...' : 'Save Activity'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveActivity() async {
    setState(() => _saving = true);
    try {
      final activity = await ref.read(activityRepositoryProvider).createActivity(
            leadId: int.tryParse(_leadIdController.text.trim()) ?? 0,
            type: _typeController.text.trim(),
            notes: _notesController.text.trim(),
            gpsLat: double.tryParse(_gpsLatController.text.trim()),
            gpsLong: double.tryParse(_gpsLongController.text.trim()),
          );
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Activity #${activity.id} created successfully')),
      );
      ref.invalidate(activitiesProvider);
      ref.invalidate(timelineProvider(activity.leadId));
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
