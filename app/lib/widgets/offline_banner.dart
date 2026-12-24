import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../core/offline_cache.dart';
import '../l10n/app_localizations.dart';

/// Warns, above every screen, that what is shown was saved earlier on the phone.
class OfflineBanner extends StatelessWidget {
  const OfflineBanner({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<DateTime?>(
        valueListenable: offlineSince,
        child: child,
        builder: (context, since, child) {
          final locale = Localizations.localeOf(context).toLanguageTag();
          return Column(children: [
            since == null
                ? const SizedBox.shrink()
                : Material(
                color: Colors.orange.shade800,
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: Row(children: [
                      const Icon(Icons.cloud_off, size: 18, color: Colors.white),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          AppLocalizations.of(context)
                              .offlineData(DateFormat.Md(locale).add_Hm().format(since)),
                          style: const TextStyle(color: Colors.white, fontSize: 13),
                        ),
                      ),
                    ]),
                  ),
                ),
              ),
            // same place in the tree with or without the banner, so the screens keep their state
            Expanded(
              child: MediaQuery.removePadding(
                  context: context, removeTop: since != null, child: child!),
            ),
          ]);
        },
      );
}
