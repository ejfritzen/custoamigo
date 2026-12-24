import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api_client.dart';
import '../../l10n/app_localizations.dart';
import 'auth_controller.dart';

/// Two steps on one screen: ask for the code by e-mail, then set the new password.
class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _email = TextEditingController();
  final _code = TextEditingController();
  final _password = TextEditingController();
  final _form = GlobalKey<FormState>();
  bool _codeStep = false;
  bool _busy = false;
  String? _info;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _code.dispose();
    _password.dispose();
    super.dispose();
  }

  bool _validPassword(String v) =>
      v.length >= 8 && RegExp(r'[A-Za-z]').hasMatch(v) && RegExp(r'\d').hasMatch(v);

  Future<void> _sendCode() async {
    if (!_form.currentState!.validate()) return;
    final l = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(authProvider.notifier).forgotPassword(_email.text.trim());
      setState(() {
        _codeStep = true;
        _info = l.codeSent;
      });
    } on ApiException catch (e) {
      setState(() => _error = e.isNetwork ? l.connectionError : l.genericError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _reset() async {
    if (!_form.currentState!.validate()) return;
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(authProvider.notifier).resetPassword(
            token: _code.text.trim(),
            email: _email.text.trim(),
            password: _password.text,
          );
      messenger.showSnackBar(SnackBar(content: Text(l.passwordChanged)));
      router.go('/login');
    } on ApiException catch (e) {
      setState(() => _error = e.statusCode == 422
          ? l.invalidCode
          : e.isNetwork
              ? l.connectionError
              : l.genericError);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.forgotPassword)),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(l.forgotPasswordHint, style: const TextStyle(fontSize: 15)),
            const SizedBox(height: 18),
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              enabled: !_codeStep,
              decoration: InputDecoration(labelText: l.email),
              validator: (v) {
                final value = v?.trim() ?? '';
                if (value.isEmpty) return l.requiredField;
                return value.contains('@') ? null : l.invalidEmail;
              },
            ),
            if (_info != null) ...[
              const SizedBox(height: 12),
              Text(_info!, style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
            if (_codeStep) ...[
              const SizedBox(height: 14),
              TextFormField(
                controller: _code,
                decoration: InputDecoration(labelText: l.resetCode),
                validator: (v) => (v == null || v.trim().isEmpty) ? l.requiredField : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _password,
                obscureText: true,
                decoration:
                    InputDecoration(labelText: l.newPassword, helperText: l.passwordRules),
                validator: (v) => (v == null || !_validPassword(v)) ? l.passwordRules : null,
              ),
            ],
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(_error!,
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                        fontWeight: FontWeight.w600)),
              ),
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _busy ? null : (_codeStep ? _reset : _sendCode),
              child: _busy
                  ? const SizedBox(
                      height: 22,
                      width: 22,
                      child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                  : Text(_codeStep ? l.resetPassword : l.sendCode),
            ),
            if (!_codeStep)
              TextButton(
                onPressed: () => setState(() => _codeStep = true),
                child: Text(l.haveCode),
              ),
          ],
        ),
      ),
    );
  }
}
