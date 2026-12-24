import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../core/api_client.dart';
import '../../core/labels.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/catalog_widgets.dart';
import '../../widgets/common.dart';
import '../../widgets/form_widgets.dart';
import '../animals/animal.dart';
import '../catalog_repository.dart';

const _maxPhotos = 8;

/// Create (id == null) or edit an animal of the signed-in ONG.
class AnimalFormScreen extends ConsumerWidget {
  const AnimalFormScreen({super.key, this.id});
  final int? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    if (id == null) return const _AnimalForm(null);

    final async = ref.watch(_myAnimalProvider(id!));
    return async.when(
      loading: () => Scaffold(
          appBar: AppBar(title: Text(l.editAnimal)),
          body: const Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(
        appBar: AppBar(title: Text(l.editAnimal)),
        body: EmptyState(
          icon: Icons.cloud_off,
          message: l.genericError,
          onRetry: () => ref.invalidate(_myAnimalProvider(id!)),
        ),
      ),
      data: (animal) => _AnimalForm(animal),
    );
  }
}

final _myAnimalProvider = FutureProvider.autoDispose.family<Animal, int>(
    (ref, id) => ref.watch(catalogRepositoryProvider).myAnimal(id));

class _AnimalForm extends ConsumerStatefulWidget {
  const _AnimalForm(this.animal);
  final Animal? animal;

  @override
  ConsumerState<_AnimalForm> createState() => _AnimalFormState();
}

class _AnimalFormState extends ConsumerState<_AnimalForm> {
  final _form = GlobalKey<FormState>();
  late String _species = widget.animal?.species ?? 'dog';
  late String _sex = widget.animal?.sex ?? 'unknown';
  late String? _size = widget.animal?.size;
  late bool _vaccinated = widget.animal?.vaccinated ?? false;
  late bool _neutered = widget.animal?.neutered ?? false;
  late bool _dewormed = widget.animal?.dewormed ?? false;
  late bool _kids = widget.animal?.goodWithKids ?? false;
  late bool _dogs = widget.animal?.goodWithDogs ?? false;
  late bool _cats = widget.animal?.goodWithCats ?? false;
  late final _name = TextEditingController(text: widget.animal?.name);
  late final _age = TextEditingController(text: widget.animal?.ageMonths?.toString());
  late final _breed = TextEditingController(text: widget.animal?.breed);
  late final _color = TextEditingController(text: widget.animal?.color);
  late final _description = TextEditingController(text: widget.animal?.description);
  late final _temperament = TextEditingController(text: widget.animal?.temperament);
  late final _special = TextEditingController(text: widget.animal?.specialNeeds);
  late List<AnimalPhoto> _photos = [...?widget.animal?.photos];
  final List<XFile> _newPhotos = [];
  bool _busy = false;
  String? _error;
  Map<String, List<String>> _server = {};

  @override
  void dispose() {
    for (final c in [_name, _age, _breed, _color, _description, _temperament, _special]) {
      c.dispose();
    }
    super.dispose();
  }

  int get _photoCount => _photos.length + _newPhotos.length;
  String? _serverError(String f) => _server[f]?.first;

  Future<void> _pickPhotos() async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final picked = await ImagePicker().pickMultiImage(maxWidth: 2000, imageQuality: 90);
    if (picked.isEmpty) return;
    final room = _maxPhotos - _photoCount;
    if (picked.length > room) {
      messenger.showSnackBar(SnackBar(content: Text(l.tooManyPhotos)));
    }
    setState(() => _newPhotos.addAll(picked.take(room < 0 ? 0 : room)));
  }

  Future<void> _removePhoto(AnimalPhoto photo) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(catalogRepositoryProvider).deleteMyPhoto(widget.animal!.id, photo.id);
      setState(() => _photos = _photos.where((p) => p.id != photo.id).toList());
      refreshAnimals(ref);
    } on ApiException catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l.genericError)));
    }
  }

  Future<void> _makeCover(AnimalPhoto photo) async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(catalogRepositoryProvider).makeCover(widget.animal!.id, photo.id);
      setState(() => _photos = [photo, ..._photos.where((p) => p.id != photo.id)]);
      refreshAnimals(ref);
    } on ApiException catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l.genericError)));
    }
  }

  Future<void> _archive() async {
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(l.archiveTitle),
        content: Text(l.archiveMessage(widget.animal!.name)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.cancel)),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l.archive, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await ref.read(catalogRepositoryProvider).archiveMyAnimal(widget.animal!.id);
      refreshAnimals(ref);
      messenger.showSnackBar(SnackBar(content: Text(l.archived)));
      router.pop();
    } on ApiException catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l.genericError)));
    }
  }

  Future<void> _save() async {
    setState(() {
      _server = {};
      _error = null;
    });
    if (!_form.currentState!.validate()) return;
    final l = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final router = GoRouter.of(context);
    setState(() => _busy = true);
    try {
      await ref.read(catalogRepositoryProvider).saveMyAnimal(
        widget.animal?.id,
        {
          'name': _name.text.trim(),
          'species': _species,
          'sex': _sex,
          'size': _size,
          'age_months': blankToNull(_age),
          'breed': _breed.text.trim(),
          'color': _color.text.trim(),
          'description': _description.text.trim(),
          'temperament': _temperament.text.trim(),
          'special_needs': _special.text.trim(),
          'vaccinated': _vaccinated ? 1 : 0,
          'neutered': _neutered ? 1 : 0,
          'dewormed': _dewormed ? 1 : 0,
          'good_with_kids': _kids ? 1 : 0,
          'good_with_dogs': _dogs ? 1 : 0,
          'good_with_cats': _cats ? 1 : 0,
        },
        _newPhotos,
      );
      refreshAnimals(ref);
      messenger.showSnackBar(SnackBar(content: Text(l.saved)));
      router.pop();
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
    final labels = Labels(l);
    final editing = widget.animal != null;

    Widget label(String text) => Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 8),
          child: Text(text, style: const TextStyle(fontWeight: FontWeight.w800)),
        );

    Widget choice(List<(String?, String)> options, String? current, ValueChanged<String?> onSelected) =>
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final o in options)
            ChoiceChip(
              label: Text(o.$2,
                  style: TextStyle(
                      color: current == o.$1 ? Colors.white : AppColors.ink,
                      fontWeight: FontWeight.w600)),
              selected: current == o.$1,
              showCheckmark: false,
              onSelected: (_) => onSelected(o.$1),
            ),
        ]);

    return Scaffold(
      appBar: AppBar(
        title: Text(editing ? l.editAnimal : l.newAnimal),
        actions: [
          if (editing && widget.animal!.status != 'adopted' && widget.animal!.status != 'archived')
            IconButton(
                tooltip: l.archive, icon: const Icon(Icons.archive_outlined), onPressed: _archive),
        ],
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
          children: [
            if (editing) ...[
              Row(children: [
                StatusBadge(labels.animalStatus(widget.animal!.status),
                    color: moderationColor(widget.animal!.status)),
              ]),
              if (widget.animal!.status == 'pending' && (widget.animal!.rejectionReason ?? '').isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text('${l.reason}: ${widget.animal!.rejectionReason}',
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
              const SizedBox(height: 14),
            ],
            label('${l.photos} ($_photoCount/$_maxPhotos)'),
            Text(l.photosHint, style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
            const SizedBox(height: 10),
            SizedBox(
              height: 104,
              child: ListView(scrollDirection: Axis.horizontal, children: [
                for (var i = 0; i < _photos.length; i++)
                  _PhotoTile(
                    photo: NetworkPhoto(_photos[i].thumbUrl),
                    cover: i == 0,
                    coverLabel: l.cover,
                    onRemove: () => _removePhoto(_photos[i]),
                    onCover: i == 0 ? null : () => _makeCover(_photos[i]),
                    coverTooltip: l.makeCover,
                  ),
                for (final f in _newPhotos)
                  _PhotoTile(
                    photo: PickedThumb(f),
                    onRemove: () => setState(() => _newPhotos.remove(f)),
                  ),
                if (_photoCount < _maxPhotos)
                  InkWell(
                    onTap: _pickPhotos,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 96,
                      margin: const EdgeInsets.only(right: 10),
                      decoration: BoxDecoration(
                        color: AppColors.paleGreen,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.primary.withValues(alpha: 0.4)),
                      ),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        const Icon(Icons.add_a_photo_outlined, color: AppColors.primary),
                        const SizedBox(height: 4),
                        Text(l.addPhotos,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                      ]),
                    ),
                  ),
              ]),
            ),
            if (_serverError('photos') != null || _serverError('photos.0') != null)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(_serverError('photos') ?? _serverError('photos.0')!,
                    style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            const SizedBox(height: 18),
            TextFormField(
              controller: _name,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(labelText: l.name),
              validator: (v) => requiredText(context, v) ?? _serverError('name'),
            ),
            label(l.species),
            choice([('dog', labels.speciesPlural('dog')), ('cat', labels.speciesPlural('cat')), ('other', labels.speciesPlural('other'))],
                _species, (v) => setState(() => _species = v!)),
            label(l.sex),
            choice([('female', l.sexFemale), ('male', l.sexMale), ('unknown', l.sexUnknown)], _sex,
                (v) => setState(() => _sex = v!)),
            label(l.size),
            choice([(null, l.notInformed), ('small', l.sizeSmall), ('medium', l.sizeMedium), ('large', l.sizeLarge)],
                _size, (v) => setState(() => _size = v)),
            const SizedBox(height: 14),
            TextFormField(
              controller: _age,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: l.ageInMonths),
              validator: (v) => _serverError('age_months'),
            ),
            const SizedBox(height: 14),
            TextFormField(controller: _breed, decoration: InputDecoration(labelText: l.breed)),
            const SizedBox(height: 14),
            TextFormField(controller: _color, decoration: InputDecoration(labelText: l.color)),
            const SizedBox(height: 14),
            TextFormField(
                controller: _description,
                minLines: 3,
                maxLines: 6,
                decoration: InputDecoration(labelText: l.description)),
            const SizedBox(height: 14),
            TextFormField(
                controller: _temperament,
                minLines: 2,
                maxLines: 4,
                decoration: InputDecoration(labelText: l.temperament)),
            const SizedBox(height: 14),
            TextFormField(
                controller: _special,
                minLines: 2,
                maxLines: 4,
                decoration: InputDecoration(labelText: l.specialNeeds)),
            label(l.healthTitle),
            SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.vaccinated),
                value: _vaccinated,
                onChanged: (v) => setState(() => _vaccinated = v)),
            SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.neutered),
                value: _neutered,
                onChanged: (v) => setState(() => _neutered = v)),
            SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.dewormed),
                value: _dewormed,
                onChanged: (v) => setState(() => _dewormed = v)),
            label(l.getsAlongWith),
            SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.goodWithKids),
                value: _kids,
                onChanged: (v) => setState(() => _kids = v)),
            SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.goodWithDogs),
                value: _dogs,
                onChanged: (v) => setState(() => _dogs = v)),
            SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l.goodWithCats),
                value: _cats,
                onChanged: (v) => setState(() => _cats = v)),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            const SizedBox(height: 16),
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
      ),
    );
  }
}

class _PhotoTile extends StatelessWidget {
  const _PhotoTile({
    required this.photo,
    required this.onRemove,
    this.cover = false,
    this.coverLabel,
    this.onCover,
    this.coverTooltip,
  });

  final Widget photo;
  final VoidCallback onRemove;
  final bool cover;
  final String? coverLabel;
  final VoidCallback? onCover;
  final String? coverTooltip;

  @override
  Widget build(BuildContext context) => Container(
        width: 104,
        margin: const EdgeInsets.only(right: 10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(fit: StackFit.expand, children: [
            photo,
            Positioned(
              right: 4,
              top: 4,
              child: _RoundButton(icon: Icons.close, onTap: onRemove),
            ),
            if (onCover != null)
              Positioned(
                left: 4,
                top: 4,
                child: _RoundButton(icon: Icons.star_border, onTap: onCover!, tooltip: coverTooltip),
              ),
            if (cover)
              Positioned(
                left: 4,
                bottom: 4,
                child: StatusBadge(coverLabel ?? '', color: AppColors.primary),
              ),
          ]),
        ),
      );
}

class _RoundButton extends StatelessWidget {
  const _RoundButton({required this.icon, required this.onTap, this.tooltip});
  final IconData icon;
  final VoidCallback onTap;
  final String? tooltip;

  @override
  Widget build(BuildContext context) => Material(
        color: Colors.black54,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Icon(icon, size: 16, color: Colors.white),
          ),
        ),
      );
}
