import 'package:flutter/material.dart';
import '../constants.dart';
import '../models/service_model.dart';
import '../services/firestore_service.dart';

/// Bottom sheet used for both CREATE (service == null) and UPDATE.
class ServiceFormSheet extends StatefulWidget {
  final String uid;
  final ServiceModel? service;
  const ServiceFormSheet({super.key, required this.uid, this.service});

  @override
  State<ServiceFormSheet> createState() => _ServiceFormSheetState();
}

class _ServiceFormSheetState extends State<ServiceFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _desc;
  late String _icon;
  bool _saving = false;

  bool get isEdit => widget.service != null;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.service?.title ?? '');
    _desc = TextEditingController(text: widget.service?.description ?? '');
    _icon = widget.service?.icon ?? kServiceIcons.keys.first;
  }

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    final db = FirestoreService();
    final s = ServiceModel(
      id: widget.service?.id ?? '',
      uid: widget.uid,
      title: _title.text.trim(),
      description: _desc.text.trim(),
      icon: _icon,
    );
    // Grab the messenger/navigator first so we can use them after the await.
    final messenger = ScaffoldMessenger.of(context);
    final nav = Navigator.of(context);
    try {
      isEdit ? await db.updateService(s) : await db.addService(s);
      nav.pop();
      messenger.showSnackBar(SnackBar(
        content: Text(isEdit ? 'Service updated' : 'Service added'),
        backgroundColor: Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
      ));
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      showMsg(context, 'Failed to save: $e', error: true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, MediaQuery.of(context).viewInsets.bottom + 20),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(isEdit ? 'Edit Service' : 'New Service',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextFormField(
                controller: _title,
                decoration: const InputDecoration(
                    labelText: 'Service title', prefixIcon: Icon(Icons.title)),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Title is required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _desc,
                maxLines: 3,
                decoration: const InputDecoration(
                    labelText: 'Description',
                    prefixIcon: Icon(Icons.description_outlined)),
                validator: (v) => (v == null || v.trim().isEmpty)
                    ? 'Description is required'
                    : null,
              ),
              const SizedBox(height: 16),
              const Text('Choose an icon',
                  style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: kServiceIcons.entries.map((e) {
                  final selected = e.key == _icon;
                  return InkWell(
                    onTap: () => setState(() => _icon = e.key),
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: selected ? kPrimary : Colors.white,
                        border: Border.all(
                            color: selected ? kPrimary : Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(e.value,
                          color: selected ? Colors.white : kPrimary),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: Colors.white))
                    : Text(isEdit ? 'Save Changes' : 'Add Service'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
