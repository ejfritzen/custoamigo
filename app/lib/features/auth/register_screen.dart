import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api_client.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import 'auth_controller.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  String _type = 'adopter';
  bool _terms = false;
  bool _termsError = false;
  bool _busy = false;
  bool _obscure = true;
  String? _error;
  Map<String, List<String>> _server = {};

  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  final _phone = TextEditingController();
  final _city = TextEditingController();
  final _state = TextEditingController();

  @override
  void dispose() {
    for (final c in [_name, _email, _password, _confirm, _phone, _city, _state]) {
      c.dispose();
    }
    super.dispose();
  }

  bool _validPassword(String v) =>
      v.length >= 8 && RegExp(r'[A-Za-z]').hasMatch(v) && RegExp(r'\d').hasMatch(v);

  String? _serverError(String field) => _server[field]?.first;

  Future<void> _submit() async {
    setState(() {
      _server = {};
      _error = null;
      _termsError = !_terms;
    });
    if (!_form.currentState!.validate() || !_terms) return;
    final l = AppLocalizations.of(context);
    setState(() => _busy = true);
    String? blank(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();
    try {
      await ref.read(authProvider.notifier).register({
        'type': _type,
        'name': _name.text.trim(),
        'email': _email.text.trim(),
        'password': _password.text,
        'password_confirmation': _confirm.text,
        'phone': blank(_phone),
        'city': blank(_city),
        'state': blank(_state)?.toUpperCase(),
        'accept_terms': true,
      });
      // Signed in: the router redirects to Home.
    } on ApiException catch (e) {
      if (e.statusCode == 422) {
        setState(() => _server = e.fieldErrors);
        _form.currentState!.validate();
      } else {
        setState(() => _error = e.isNetwork ? l.connectionError : l.genericError);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.createAccount)),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            Text(l.iAm, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
            const SizedBox(height: 10),
            _TypeOption('adopter', Icons.favorite_border, l.typeAdopter, l.typeAdopterDesc,
                _type == 'adopter', () => setState(() => _type = 'adopter')),
            const SizedBox(height: 8),
            _TypeOption('organization', Icons.volunteer_activism_outlined,
                l.typeOrganization, l.typeOrganizationDesc, _type == 'organization',
                () => setState(() => _type = 'organization')),
            const SizedBox(height: 8),
            _TypeOption('clinic', Icons.local_hospital_outlined, l.typeClinic,
                l.typeClinicDesc, _type == 'clinic', () => setState(() => _type = 'clinic')),
            const SizedBox(height: 22),
            TextFormField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(labelText: l.name),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? l.requiredField : _serverError('name'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(labelText: l.email),
              validator: (v) {
                final value = v?.trim() ?? '';
                if (value.isEmpty) return l.requiredField;
                if (!value.contains('@')) return l.invalidEmail;
                return _serverError('email') != null ? l.emailTaken : null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _password,
              obscureText: _obscure,
              decoration: InputDecoration(
                labelText: l.password,
                helperText: l.passwordRules,
                suffixIcon: IconButton(
                  icon: Icon(_obscure
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
              validator: (v) =>
                  (v == null || !_validPassword(v)) ? l.passwordRules : _serverError('password'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _confirm,
              obscureText: _obscure,
              decoration: InputDecoration(labelText: l.confirmPassword),
              validator: (v) => v != _password.text ? l.passwordMismatch : null,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l.phone),
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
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
              ],
            ),
            const SizedBox(height: 8),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: AppColors.primary,
              value: _terms,
              onChanged: (v) => setState(() {
                _terms = v ?? false;
                _termsError = false;
              }),
              title: Text(l.acceptTerms, style: const TextStyle(fontSize: 14)),
              subtitle: _termsError
                  ? Text(l.mustAcceptTerms,
                      style: TextStyle(color: Theme.of(context).colorScheme.error))
                  : null,
            ),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(_error!,
                    style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            const SizedBox(height: 8),
            FilledButton(
              onPressed: _busy ? null : _submit,
              child: _busy
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                  : Text(l.createAccount),
            ),
            TextButton(
              onPressed: () => context.go('/login'),
              child: Text(l.alreadyHaveAccount),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypeOption extends StatelessWidget {
  const _TypeOption(
      this.value, this.icon, this.title, this.subtitle, this.selected, this.onTap);
  final String value;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: selected ? AppColors.paleGreen : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: selected ? AppColors.primary : AppColors.border,
                width: selected ? 2 : 1),
          ),
          child: Row(children: [
            Icon(icon, color: selected ? AppColors.primary : AppColors.iconGreen, size: 28),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                  Text(subtitle, style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
                ],
              ),
            ),
            if (selected) const Icon(Icons.check_circle, color: AppColors.primary),
          ]),
        ),
      );
}
