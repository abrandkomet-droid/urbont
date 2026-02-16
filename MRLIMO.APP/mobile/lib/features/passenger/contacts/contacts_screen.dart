import 'package:flutter/material.dart';
import '../../../core/theme/urbont_colors.dart';
import '../../../core/theme/urbont_typography.dart';
import '../../../core/theme/urbont_spacing.dart';
import '../../../shared/widgets/urbont_app_bar.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/app_input.dart';
import '../../../shared/widgets/primary_button.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});
  
  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  // TODO: Fetch from Supabase
  final List<Map<String, String>> _contacts = [
    {'id': '1', 'name': 'Mom', 'phone': '+1 (555) 123-4567'},
    {'id': '2', 'name': 'Dad', 'phone': '+1 (555) 234-5678'},
  ];
  
  void _addContact() {
    showDialog(
      context: context,
      builder: (context) => _AddContactDialog(
        onAdd: (name, phone) {
          setState(() {
            _contacts.add({
              'id': DateTime.now().toString(),
              'name': name,
              'phone': phone,
            });
          });
        },
      ),
    );
  }
  
  void _deleteContact(String id) {
    setState(() {
      _contacts.removeWhere((contact) => contact['id'] == id);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Contact removed')),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const URBONTAppBar(
        title: 'Trusted Contacts',
        showBackButton: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(URBONTSpacing.md),
        itemCount: _contacts.length,
        separatorBuilder: (context, index) => const SizedBox(height: URBONTSpacing.sm),
        itemBuilder: (context, index) {
          final contact = _contacts[index];
          return AppCard(
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: URBONTColors.accent.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    color: URBONTColors.accent,
                  ),
                ),
                const SizedBox(width: URBONTSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(contact['name']!, style: URBONTTypography.label),
                      Text(contact['phone']!, style: URBONTTypography.caption),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.share, color: URBONTColors.accent),
                  onPressed: () {
                    // TODO: Share trip with contact
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Trip shared with ${contact['name']}')),
                    );
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: URBONTColors.error),
                  onPressed: () => _deleteContact(contact['id']!),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addContact,
        backgroundColor: URBONTColors.accent,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

class _AddContactDialog extends StatefulWidget {
  final Function(String name, String phone) onAdd;
  
  const _AddContactDialog({required this.onAdd});
  
  @override
  State<_AddContactDialog> createState() => _AddContactDialogState();
}

class _AddContactDialogState extends State<_AddContactDialog> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add Trusted Contact', style: URBONTTypography.h3),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppInput(
            label: 'Name',
            hint: 'Contact name',
            controller: _nameController,
            prefixIcon: const Icon(Icons.person),
          ),
          const SizedBox(height: URBONTSpacing.md),
          AppInput(
            label: 'Phone',
            hint: '+1 (555) 123-4567',
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            prefixIcon: const Icon(Icons.phone),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            if (_nameController.text.isNotEmpty && _phoneController.text.isNotEmpty) {
              widget.onAdd(_nameController.text, _phoneController.text);
              Navigator.pop(context);
            }
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
  
  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }
}
