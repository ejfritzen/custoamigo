import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import 'catalog_widgets.dart';

/// Banner telling the owner whether the profile is waiting, approved or rejected.
class ModerationBanner extends StatelessWidget {
  const ModerationBanner({
    super.key,
    required this.status,
    required this.pending,
    required this.approved,
    required this.rejected,
    this.reason,
  });

  final String? status;
  final String pending;
  final String approved;
  final String rejected;
  final String? reason;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final color = moderationColor(status);
    final (icon, text) = switch (status) {
      'approved' => (Icons.check_circle_outline, approved),
      'rejected' => (Icons.error_outline, rejected),
      _ => (Icons.hourglass_top, pending),
    };
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(text),
            if (status == 'rejected' && (reason ?? '').isNotEmpty) ...[
              const SizedBox(height: 6),
              Text('${l.reason}: $reason', style: const TextStyle(fontWeight: FontWeight.w700)),
            ],
          ]),
        ),
      ]),
    );
  }
}

/// Square image picker (logo): shows the picked file, else the current URL.
class SingleImagePicker extends StatelessWidget {
  const SingleImagePicker({
    super.key,
    required this.currentUrl,
    required this.picked,
    required this.onPick,
    required this.label,
    this.icon = Icons.add_a_photo_outlined,
  });

  final String? currentUrl;
  final XFile? picked;
  final ValueChanged<XFile> onPick;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Row(children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            width: 88,
            height: 88,
            child: picked != null ? PickedThumb(picked!) : NetworkPhoto(currentUrl, icon: icon),
          ),
        ),
        const SizedBox(width: 16),
        OutlinedButton.icon(
          icon: Icon(icon),
          label: Text(label),
          onPressed: () async {
            final file = await ImagePicker()
                .pickImage(source: ImageSource.gallery, maxWidth: 2000, imageQuality: 90);
            if (file != null) onPick(file);
          },
        ),
      ]);
}

/// Preview of a picked file (works on web and mobile).
class PickedThumb extends StatelessWidget {
  const PickedThumb(this.file, {super.key});
  final XFile file;

  @override
  Widget build(BuildContext context) => FutureBuilder(
        future: file.readAsBytes(),
        builder: (context, snap) => snap.hasData
            ? Image.memory(snap.data!, fit: BoxFit.cover)
            : Container(color: AppColors.paleGreen),
      );
}

String? requiredText(BuildContext context, String? v) =>
    (v == null || v.trim().isEmpty) ? AppLocalizations.of(context).requiredField : null;

String? blankToNull(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();
