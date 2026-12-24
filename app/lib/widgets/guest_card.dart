import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../l10n/app_localizations.dart';

/// Shown to who is browsing without an account.
class GuestCard extends StatelessWidget {
  const GuestCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(l.guestText, textAlign: TextAlign.center),
          const SizedBox(height: 12),
          FilledButton(onPressed: () => context.go('/login'), child: Text(l.signIn)),
          TextButton(onPressed: () => context.go('/register'), child: Text(l.createAccount)),
        ]),
      ),
    );
  }
}
