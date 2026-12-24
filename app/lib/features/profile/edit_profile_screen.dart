import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api_client.dart';
import '../../l10n/app_localizations.dart';
import '../auth/auth_controller.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key});

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _form = GlobalKey<FormState>();
  late final _user = ref.read(authProvider).value!;
  late final _name = TextEditingController(text: _user.name);
  late final _phone = TextEditingController(text: _user.phone);
  late final _city = TextEditingController(text: _user.city);
  late final _state = TextEditingController(text: _user.state);
  final _current = TextEditingController();
  final _newPass = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    for (final c in [_name, _phone, _city, _state, _current, _newPass]) {
      c.dispose();
    }
    super.dispose();
  }

  bool _validPassword(String v) =>
      v.length >= 8 && RegExp(r'[A-Za-z]').hasMatch(v) && RegExp(r'\d').hasMatch(v);

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    String? blank(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();
    try {
      await ref.read(authProvider.notifier).updateProfile({
        'name': _name.text.trim(),
        'phone': blank(_phone),
        'city': blank(_city),
        'state': blank(_state)?.toUpperCase(),
        if (_newPass.text.isNotEmpty) ...{
          'current_password': _current.text,
          'password': _newPass.text,
          'password_confirmation': _newPass.text,
        },
      });
      messenger.showSnackBar(SnackBar(content: Text(l.saved)));
      router.pop();
    } on ApiException catch (e) {
      setState(() => _error = e.statusCode == 422 ? l.invalidCredentials : l.genericError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.editProfile)),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            TextFormField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(labelText: l.name),
              validator: (v) => (v == null || v.trim().isEmpty) ? l.requiredField : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l.phone),
            ),
            const SizedBox(height: 14),
            Row(children: [
              Expanded(
                flex: 3,
                child: TextFormField(
                  controller: _city,
                  textCapitalization: TextCapitalization.words,
                  decoration: InputDecoration(labelText: l.city),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: _state,
                  maxLength: 2,
                  textCapitalization: TextCapitalization.characters,
                  decoration: InputDecoration(labelText: l.state, counterText: ''),
                ),
              ),
            ]),
            const SizedBox(height: 24),
            Text(l.changePassword, style: const TextStyle(fontWeight: FontWeight.w800)),
            const SizedBox(height: 10),
            TextFormField(
              controller: _current,
              obscureText: true,
              decoration: InputDecoration(labelText: l.currentPassword),
              validator: (v) => (_newPass.text.isNotEmpty && (v == null || v.isEmpty))
                  ? l.requiredField
                  : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _newPass,
              obscureText: true,
              decoration:
                  InputDecoration(labelText: l.newPassword, helperText: l.passwordRules),
              validator: (v) => (v != null && v.isNotEmpty && !_validPassword(v))
                  ? l.passwordRules
                  : null,
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(_error!,
                    style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            const SizedBox(height: 22),
            FilledButton(
              onPressed: _busy ? null : _save,
              child: _busy
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                  : Text(l.save),
            ),
          ],
        ),
      ),
    );
  }
}
