import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/api_client.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/common.dart';
import '../../widgets/form_widgets.dart';
import '../catalog_repository.dart';
import '../clinics/clinic.dart';

class MyClinicScreen extends ConsumerWidget {
  const MyClinicScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final async = ref.watch(myClinicProvider);

    return Column(children: [
      ScreenHeader(title: l.navMyClinic),
      Expanded(
        child: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => EmptyState(
            icon: Icons.cloud_off,
            message: l.genericError,
            onRetry: () => ref.invalidate(myClinicProvider),
          ),
          data: (clinic) => _ClinicForm(clinic, key: ValueKey(clinic?.id ?? 0)),
        ),
      ),
    ]);
  }
}

class _ClinicForm extends ConsumerStatefulWidget {
  const _ClinicForm(this.clinic, {super.key});
  final Clinic? clinic;

  @override
  ConsumerState<_ClinicForm> createState() => _ClinicFormState();
}

class _ClinicFormState extends ConsumerState<_ClinicForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.clinic?.name);
  late final _description = TextEditingController(text: widget.clinic?.description);
  late final _document = TextEditingController(text: widget.clinic?.document);
  late final _crmv = TextEditingController(text: widget.clinic?.crmv);
  late final _phone = TextEditingController(text: widget.clinic?.phone);
  late final _whatsapp = TextEditingController(text: widget.clinic?.whatsapp);
  late final _email = TextEditingController(text: widget.clinic?.email);
  late final _website = TextEditingController(text: widget.clinic?.website);
  late final _instagram = TextEditingController(text: widget.clinic?.instagram);
  late final _address = TextEditingController(text: widget.clinic?.address);
  late final _city = TextEditingController(text: widget.clinic?.city);
  late final _state = TextEditingController(text: widget.clinic?.state);
  late final _hours = TextEditingController(text: widget.clinic?.openingHours);
  late final _services = TextEditingController(text: widget.clinic?.services);
  late bool _emergency = widget.clinic?.emergency24h ?? false;
  late bool _social = widget.clinic?.socialPrice ?? false;
  XFile? _logo;
  bool _busy = false;
  String? _error;
  Map<String, List<String>> _server = {};

  @override
  void dispose() {
    for (final c in [_name, _description, _document, _crmv, _phone, _whatsapp, _email, _website, _instagram, _address, _city, _state, _hours, _services]) {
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
      await ref.read(catalogRepositoryProvider).saveMyClinic({
        'name': _name.text.trim(),
        'description': _description.text.trim(),
        'document': _document.text.trim(),
        'crmv': _crmv.text.trim(),
        'phone': _phone.text.trim(),
        'whatsapp': _whatsapp.text.trim(),
        'email': _email.text.trim(),
        'website': _website.text.trim(),
        'instagram': _instagram.text.trim(),
        'address': _address.text.trim(),
        'city': _city.text.trim(),
        'state': _state.text.trim().toUpperCase(),
        'opening_hours': _hours.text.trim(),
        'services': _services.text.trim(),
        'emergency_24h': _emergency ? 1 : 0,
        'social_price': _social ? 1 : 0,
      }, _logo);
      ref.invalidate(myClinicProvider);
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
    final clinic = widget.clinic;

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
          ModerationBanner(
            status: clinic?.status ?? 'pending',
            pending: l.clinicPendingInfo,
            approved: l.clinicApprovedInfo,
            rejected: l.clinicRejectedInfo,
            reason: clinic?.rejectionReason,
          ),
          const SizedBox(height: 20),
          SingleImagePicker(
            currentUrl: clinic?.logoUrl,
            picked: _logo,
            onPick: (f) => setState(() => _logo = f),
            label: l.chooseLogo,
            icon: Icons.local_hospital_outlined,
          ),
          const SizedBox(height: 20),
          field(_name, l.name, serverKey: 'name', required: true),
          field(_description, l.description, serverKey: 'description', lines: 4),
          field(_document, l.document, serverKey: 'document'),
          field(_crmv, l.crmv, serverKey: 'crmv'),
          field(_phone, l.phone, serverKey: 'phone', type: TextInputType.phone),
          field(_whatsapp, l.whatsapp, serverKey: 'whatsapp', type: TextInputType.phone),
          field(_email, l.email, serverKey: 'email', type: TextInputType.emailAddress),
          field(_website, l.website, serverKey: 'website', type: TextInputType.url),
          field(_instagram, l.instagram, serverKey: 'instagram'),
          field(_address, l.address, serverKey: 'address'),
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(flex: 3, child: field(_city, l.city, serverKey: 'city')),
            const SizedBox(width: 12),
            Expanded(child: field(_state, l.state, serverKey: 'state', maxLength: 2)),
          ]),
          field(_hours, l.openingHours, serverKey: 'opening_hours', lines: 3),
          field(_services, l.services, serverKey: 'services', lines: 3),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.emergency24h),
            value: _emergency,
            onChanged: (v) => setState(() => _emergency = v),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.socialPrice),
            value: _social,
            onChanged: (v) => setState(() => _social = v),
          ),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ),
          const SizedBox(height: 8),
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
