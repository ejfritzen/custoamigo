import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/links.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l.aboutTitle)),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        const Icon(Icons.pets, size: 56, color: AppColors.iconGreen),
        const SizedBox(height: 8),
        const Text('Custo Amigo',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
        FutureBuilder<PackageInfo>(
          future: PackageInfo.fromPlatform(),
          builder: (_, info) => Text(
            info.hasData ? '${info.data!.version}+${info.data!.buildNumber}' : '',
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 16),
        Text(l.aboutText, textAlign: TextAlign.center),
        const SizedBox(height: 24),
        ListTile(
          leading: const Icon(Icons.person_outline, color: AppColors.iconGreen),
          title: const Text('Elson José Fritzen'),
          subtitle: Text(l.aboutAuthor),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(l.aboutBio),
            const SizedBox(height: 8),
            const Text('PHP · Laravel · PostgreSQL · Linux',
                style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text(l.aboutEducation),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () => Links.web(context, 'https://www.linkedin.com/in/elsonfritzen/'),
                icon: const Icon(Icons.open_in_new),
                label: const Text('LinkedIn'),
              ),
            ),
          ]),
        ),
        ListTile(
          leading: const Icon(Icons.auto_awesome_outlined, color: AppColors.iconGreen),
          title: const Text('Claude (Anthropic)'),
          subtitle: Text(l.aboutAssistant),
        ),
        const SizedBox(height: 16),
        OutlinedButton.icon(
          onPressed: () => context.push('/support'),
          icon: const Icon(Icons.favorite_outline),
          label: Text(l.supportTitle),
        ),
        TextButton(
          onPressed: () => showLicensePage(context: context, applicationName: 'Custo Amigo'),
          child: Text(l.aboutLicenses),
        ),
      ]),
    );
  }
}
