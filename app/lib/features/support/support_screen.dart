import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../core/api_client.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';

typedef Support = ({String pixKey, String name, String payload});

/// null = the administrator has not configured a PIX key.
final supportProvider = FutureProvider.autoDispose<Support?>((ref) async {
  final res = await ref.watch(dioProvider).get('/support');
  final data = (res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>?;
  return data == null
      ? null
      : (
          pixKey: data['pix_key'] as String,
          name: data['name'] as String,
          payload: data['payload'] as String,
        );
});

/// PIX with QR code and "copia e cola", used here and on the About tab.
class SupportCard extends StatelessWidget {
  const SupportCard(this.support, {super.key});
  final Support support;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    void copy(String text) {
      Clipboard.setData(ClipboardData(text: text));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.copied)));
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(l.supportText, textAlign: TextAlign.center),
      const SizedBox(height: 20),
      Center(
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.all(12),
          child: QrImageView(data: support.payload, size: 220),
        ),
      ),
      const SizedBox(height: 12),
      Text(support.name,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
      const SizedBox(height: 4),
      Text(support.pixKey, textAlign: TextAlign.center),
      const SizedBox(height: 20),
      FilledButton.icon(
        onPressed: () => copy(support.payload),
        icon: const Icon(Icons.pix),
        label: Text(l.supportCopyCode),
      ),
      TextButton.icon(
        onPressed: () => copy(support.pixKey),
        icon: const Icon(Icons.copy, color: AppColors.iconGreen),
        label: Text(l.copyPix),
      ),
    ]);
  }
}

/// Donations to whoever develops the app (not to the ONGs, which have their own PIX).
class SupportScreen extends ConsumerWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l.supportTitle)),
      body: ref.watch(supportProvider).when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => Center(
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(l.connectionError),
                TextButton(onPressed: () => ref.invalidate(supportProvider), child: Text(l.retry)),
              ]),
            ),
            data: (support) => support == null
                ? Center(child: Text(l.supportUnavailable))
                : ListView(padding: const EdgeInsets.all(20), children: [SupportCard(support)]),
          ),
    );
  }
}
