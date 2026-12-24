import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/api_client.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../../widgets/form_widgets.dart';
import '../catalog_repository.dart';
import '../organizations/organization.dart';

class MyOrganizationScreen extends ConsumerWidget {
  const MyOrganizationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final async = ref.watch(myOrganizationProvider);

    return Column(children: [
      ScreenHeader(title: l.navMyOrganization),
      Expanded(
        child: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => EmptyState(
            icon: Icons.cloud_off,
            message: l.genericError,
            onRetry: () => ref.invalidate(myOrganizationProvider),
          ),
          data: (org) => _OrganizationForm(org, key: ValueKey(org?.id ?? 0)),
        ),
      ),
    ]);
  }
}

class _OrganizationForm extends ConsumerStatefulWidget {
  const _OrganizationForm(this.org, {super.key});
  final Organization? org;

  @override
  ConsumerState<_OrganizationForm> createState() => _OrganizationFormState();
}

class _OrganizationFormState extends ConsumerState<_OrganizationForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.org?.name);
  late final _description = TextEditingController(text: widget.org?.description);
  late final _document = TextEditingController(text: widget.org?.document);
  late final _email = TextEditingController(text: widget.org?.email);
  late final _phone = TextEditingController(text: widget.org?.phone);
  late final _whatsapp = TextEditingController(text: widget.org?.whatsapp);
  late final _pix = TextEditingController(text: widget.org?.pixKey);
  late final _website = TextEditingController(text: widget.org?.website);
  late final _instagram = TextEditingController(text: widget.org?.instagram);
  late final _address = TextEditingController(text: widget.org?.address);
  late final _city = TextEditingController(text: widget.org?.city);
  late final _state = TextEditingController(text: widget.org?.state);
  XFile? _logo;
  bool _busy = false;
  String? _error;
  Map<String, List<String>> _server = {};

  @override
  void dispose() {
    for (final c in [_name, _description, _document, _email, _phone, _whatsapp, _pix, _website, _instagram, _address, _city, _state]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _serverError(String f) => _server[f]?.first;

  Future<void> _save() async {
    setState(() {
      _server = {};
      _error = null;
    });
    if (!_form.currentState!.validate()) return;
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(catalogRepositoryProvider).saveMyOrganization({
        'name': _name.text.trim(),
        'description': _description.text.trim(),
        'document': _document.text.trim(),
        'email': _email.text.trim(),
        'phone': _phone.text.trim(),
        'whatsapp': _whatsapp.text.trim(),
        'pix_key': _pix.text.trim(),
        'website': _website.text.trim(),
        'instagram': _instagram.text.trim(),
        'address': _address.text.trim(),
        'city': _city.text.trim(),
        'state': _state.text.trim().toUpperCase(),
      }, _logo);
      ref.invalidate(myOrganizationProvider);
      messenger.showSnackBar(SnackBar(content: Text(l.profileSaved)));
    } on ApiException catch (e) {
      if (e.statusCode == 422) {
        setState(() => _server = e.fieldErrors);
        _form.currentState!.validate();
      } else {
        setState(() => _error = e.isNetwork ? l.connectionError : l.genericError);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final org = widget.org;

    Widget field(TextEditingController c, String label,
            {String? serverKey, int lines = 1, TextInputType? type, bool required = false, int? maxLength}) =>
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: TextFormField(
            controller: c,
            minLines: lines,
            maxLines: lines,
            keyboardType: type,
            maxLength: maxLength,
            decoration: InputDecoration(labelText: label, counterText: ''),
            validator: (v) =>
                (required ? requiredText(context, v) : null) ?? (serverKey == null ? null : _serverError(serverKey)),
          ),
        );

    return Form(
      key: _form,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          if (org == null)
            ModerationBanner(
              status: 'pending',
              pending: l.completeOrgProfile,
              approved: '',
              rejected: '',
            )
          else
            ModerationBanner(
              status: org.status,
              pending: l.orgPendingInfo,
              approved: l.orgApprovedInfo,
              rejected: l.orgRejectedInfo,
              reason: org.rejectionReason,
            ),
          const SizedBox(height: 20),
          SingleImagePicker(
            currentUrl: org?.logoUrl,
            picked: _logo,
            onPick: (f) => setState(() => _logo = f),
            label: l.chooseLogo,
            icon: Icons.volunteer_activism_outlined,
          ),
          const SizedBox(height: 20),
          field(_name, l.name, serverKey: 'name', required: true),
          field(_description, l.description, serverKey: 'description', lines: 4),
          field(_document, l.document, serverKey: 'document'),
          field(_email, l.email, serverKey: 'email', type: TextInputType.emailAddress),
          field(_phone, l.phone, serverKey: 'phone', type: TextInputType.phone),
          field(_whatsapp, l.whatsapp, serverKey: 'whatsapp', type: TextInputType.phone),
          field(_pix, l.pixKey, serverKey: 'pix_key'),
          field(_website, l.website, serverKey: 'website', type: TextInputType.url),
          field(_instagram, l.instagram, serverKey: 'instagram'),
          field(_address, l.address, serverKey: 'address'),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 3, child: field(_city, l.city, serverKey: 'city')),
            const SizedBox(width: 12),
            Expanded(child: field(_state, l.state, serverKey: 'state', maxLength: 2)),
          ]),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ),
          FilledButton(
            onPressed: _busy ? null : _save,
            child: _busy
                ? const SizedBox(
                    height: 22,
                    width: 22,
                    child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                : Text(l.save),
          ),
        ],
      ),
    );
  }
}
