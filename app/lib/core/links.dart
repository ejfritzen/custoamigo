import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';

/// Opens tel:, WhatsApp, site or Instagram links, with a friendly error.
class Links {
  static String digits(String v) => v.replaceAll(RegExp(r'\D'), '');

  static Future<void> _open(BuildContext context, Uri uri) async {
    final messenger = ScaffoldMessenger.of(context);
    final message = AppLocalizations.of(context).couldNotOpen;
    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      if (!ok) messenger.showSnackBar(SnackBar(content: Text(message)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }

  static Future<void> call(BuildContext context, String phone) =>
      _open(context, Uri.parse('tel:${digits(phone)}'));

  static Future<void> whatsapp(BuildContext context, String phone) {
    var d = digits(phone);
    if (d.length <= 11) d = '55$d'; // assume Brazil when there is no country code
    return _open(context, Uri.parse('https://wa.me/$d'));
  }

  static Future<void> web(BuildContext context, String url) {
    final withScheme = url.startsWith('http') ? url : 'https://$url';
    return _open(context, Uri.parse(withScheme));
  }

  static Future<void> instagram(BuildContext context, String handle) {
    final clean = handle.replaceAll('@', '').replaceAll(RegExp(r'^https?://(www\.)?instagram\.com/'), '');
    return _open(context, Uri.parse('https://instagram.com/$clean'));
  }
}
