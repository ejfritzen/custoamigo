import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/config.dart';
import '../../core/server_config.dart';
import '../../core/server_probe.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../auth/auth_controller.dart';
import '../catalog_repository.dart';

/// Lets the user point the app to another server without installing a new APK.
class ServerSettingsScreen extends ConsumerStatefulWidget {
  const ServerSettingsScreen({super.key});

  @override
  ConsumerState<ServerSettingsScreen> createState() => _ServerSettingsScreenState();
}

class _ServerSettingsScreenState extends ConsumerState<ServerSettingsScreen> {
  late final _controller = TextEditingController(text: ref.read(serverUrlProvider));
  bool _busy = false;
  ProbeResult? _result;
  String? _invalid;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Returns the normalized address, or shows the "invalid" message.
  String? _address() {
    final url = normalizeServerUrl(_controller.text);
    setState(() => _invalid = url == null ? AppLocalizations.of(context).invalidServerUrl : null);
    return url;
  }

  Future<void> _test() async {
    final url = _address();
    if (url == null) return;
    setState(() {
      _busy = true;
      _result = null;
    });
    final result = await probeServer(url);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _result = result;
      _controller.text = url;
    });
  }

  Future<void> _save({required bool force}) async {
    final url = _address();
    if (url == null) return;
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);

    if (!force) {
      setState(() {
        _busy = true;
        _result = null;
      });
      final result = await probeServer(url);
      if (!mounted) return;
      setState(() {
        _busy = false;
        _result = result;
      });
      if (result != ProbeResult.ok) return; // the "save anyway" button appears
    }

    final changed = url != ref.read(serverUrlProvider);
    await ref.read(serverUrlProvider.notifier).save(url);
    if (changed) await _resetSession();
    messenger.showSnackBar(SnackBar(content: Text(changed ? l.serverChanged : l.saved)));
    router.canPop() ? router.pop() : router.go('/login');
  }

  Future<void> _restore() async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final changed = ref.read(serverUrlProvider) != AppConfig.apiBaseUrl;
    await ref.read(serverUrlProvider.notifier).restoreDefault();
    if (changed) await _resetSession();
    messenger.showSnackBar(SnackBar(content: Text(changed ? l.serverChanged : l.saved)));
    router.canPop() ? router.pop() : router.go('/login');
  }

  /// A token from the old server is useless on the new one, and the lists show old data.
  Future<void> _resetSession() async {
    await ref.read(authProvider.notifier).expire();
    ref.invalidate(animalsProvider);
    ref.invalidate(organizationsProvider);
    ref.invalidate(clinicsProvider);
    ref.invalidate(myAnimalsProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final failed = _result != null && _result != ProbeResult.ok;

    return Scaffold(
      appBar: AppBar(title: Text(l.serverAddress)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(l.serverAddressHint, style: const TextStyle(fontSize: 15, height: 1.4)),
          const SizedBox(height: 6),
          Text(l.serverAddressNote,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade700, height: 1.4)),
          const SizedBox(height: 18),
          TextField(
            controller: _controller,
            keyboardType: TextInputType.url,
            autocorrect: false,
            enableSuggestions: false,
            onChanged: (_) => setState(() {
              _result = null;
              _invalid = null;
            }),
            decoration: InputDecoration(
              labelText: l.serverAddress,
              hintText: 'http://192.168.1.3:8180',
              prefixIcon: const Icon(Icons.dns_outlined),
              errorText: _invalid,
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            icon: _busy
                ? const SizedBox(
                    width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.wifi_find),
            label: Text(_busy ? l.testing : l.testConnection),
            onPressed: _busy ? null : _test,
          ),
          if (_result != null) ...[
            const SizedBox(height: 14),
            _ResultBox(
              ok: _result == ProbeResult.ok,
              message: switch (_result!) {
                ProbeResult.ok => l.connectionOk,
                ProbeResult.unreachable => l.connectionUnreachable,
                ProbeResult.notApi => l.connectionNotApi,
              },
            ),
          ],
          const SizedBox(height: 22),
          FilledButton(
            onPressed: _busy ? null : () => _save(force: false),
            child: Text(l.saveServer),
          ),
          if (failed)
            TextButton(
              onPressed: _busy ? null : () => _save(force: true),
              child: Text(l.saveAnyway),
            ),
          const SizedBox(height: 18),
          const Divider(),
          const SizedBox(height: 8),
          Text(l.defaultServerIs(AppConfig.apiBaseUrl),
              style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
          TextButton(onPressed: _busy ? null : _restore, child: Text(l.restoreDefault)),
        ],
      ),
    );
  }
}

class _ResultBox extends StatelessWidget {
  const _ResultBox({required this.ok, required this.message});
  final bool ok;
  final String message;

  @override
  Widget build(BuildContext context) {
    final color = ok ? AppColors.primary : AppColors.danger;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(ok ? Icons.check_circle_outline : Icons.error_outline, color: color),
        const SizedBox(width: 12),
        Expanded(child: Text(message)),
      ]),
    );
  }
}
