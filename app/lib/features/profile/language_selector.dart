import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/locale_controller.dart';

const _names = {'en': 'English', 'es': 'Español', 'pt': 'Português (BR)'};

/// Compact language menu (used on the login screen and in the profile).
class LanguageButton extends ConsumerWidget {
  const LanguageButton({super.key, this.light = false});
  final bool light;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(localeProvider);
    final color = light ? Colors.white : Theme.of(context).colorScheme.primary;
    return PopupMenuButton<Locale>(
      onSelected: (l) => ref.read(localeProvider.notifier).set(l),
      itemBuilder: (_) => [
        for (final locale in LocaleController.supported)
          PopupMenuItem(
            value: locale,
            child: Row(children: [
              if (locale == current)
                const Icon(Icons.check, size: 18)
              else
                const SizedBox(width: 18),
              const SizedBox(width: 8),
              Text(_names[locale.languageCode]!),
            ]),
          ),
      ],
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.language, color: color, size: 20),
          const SizedBox(width: 6),
          Text(current.languageCode.toUpperCase(),
              style: TextStyle(color: color, fontWeight: FontWeight.w700)),
        ]),
      ),
    );
  }
}
