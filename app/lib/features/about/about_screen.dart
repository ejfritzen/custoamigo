import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../core/links.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../../widgets/how_it_works.dart';
import '../support/support_screen.dart';

class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final support = ref.watch(supportProvider).value;

    // a tab of the bottom bar: same header as home and profile
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        ScreenHeader(title: l.aboutTitle),
        // hidden while there is no PIX configured (or nothing saved to show offline)
        if (support != null) ...[
          SectionHeader(l.supportTitle),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SupportCard(support),
          ),
        ],
        const HowItWorks(),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: FilledButton.icon(
            onPressed: () => context.go('/animals'),
            icon: const Icon(Icons.pets),
            label: Text(l.animalsTitle),
          ),
        ),
        const Divider(height: 48),
        const SizedBox(height: 20),
        const Icon(Icons.pets, size: 56, color: AppColors.iconGreen),
        const SizedBox(height: 8),
        const Text(
          'Custo Amigo',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
        ),
        FutureBuilder<PackageInfo>(
          future: PackageInfo.fromPlatform(),
          builder: (_, info) => Text(
            info.hasData
                ? '${info.data!.version}+${info.data!.buildNumber}'
                : '',
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(l.aboutText, textAlign: TextAlign.center),
        ),
        const SizedBox(height: 24),
        ListTile(
          leading: const Icon(Icons.person_outline, color: AppColors.iconGreen),
          title: const Text('Elson José Fritzen'),
          subtitle: Text(l.aboutAuthor),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l.aboutBio),
              const SizedBox(height: 8),
              const Text(
                'PHP · Laravel · PostgreSQL · Linux',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(l.aboutEducation),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: () => Links.web(
                    context,
                    'https://www.linkedin.com/in/elsonfritzen/',
                  ),
                  icon: const Icon(Icons.open_in_new),
                  label: const Text('LinkedIn'),
                ),
              ),
            ],
          ),
        ),
        ListTile(
          leading: const Icon(
            Icons.auto_awesome_outlined,
            color: AppColors.iconGreen,
          ),
          title: const Text('Claude (Anthropic)'),
          subtitle: Text(l.aboutAssistant),
        ),
        const SizedBox(height: 16),
        TextButton(
          onPressed: () =>
              showLicensePage(context: context, applicationName: 'Custo Amigo'),
          child: Text(l.aboutLicenses),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
