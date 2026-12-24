import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../core/api_client.dart';
import '../core/paged.dart';
import 'animals/animal.dart';
import 'clinics/clinic.dart';
import 'organizations/organization.dart';

typedef AnimalFilter = ({String search, String? species});
typedef OrganizationFilter = ({String search});
typedef ClinicFilter = ({String search, bool emergency, bool social});
typedef MyAnimalFilter = ({String? status});

/// Public catalogue + the area of the signed-in ONG/clinic.
class CatalogRepository {
  CatalogRepository(this._dio);
  final Dio _dio;

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on DioException catch (e) {
      throw ApiException.from(e);
    }
  }

  PageResult<T> _page<T>(Response res, T Function(Map<String, dynamic>) parse) {
    final data = res.data as Map<String, dynamic>;
    final meta = data['meta'] as Map<String, dynamic>;
    return PageResult(
      (data['data'] as List).map((e) => parse(e as Map<String, dynamic>)).toList(),
      (meta['current_page'] as int) < (meta['last_page'] as int),
    );
  }

  // ---- public catalogue
  Future<PageResult<Animal>> animals(int page, AnimalFilter f) => _guard(() async {
        final res = await _dio.get('/animals', queryParameters: {
          'page': page,
          'per_page': 12,
          if (f.search.isNotEmpty) 'q': f.search,
          'species': ?f.species,
        });
        return _page(res, Animal.fromJson);
      });

  Future<Animal> animal(int id) => _guard(() async {
        final res = await _dio.get('/animals/$id');
        return Animal.fromJson((res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>);
      });

  Future<PageResult<Organization>> organizations(int page, OrganizationFilter f) =>
      _guard(() async {
        final res = await _dio.get('/organizations', queryParameters: {
          'page': page,
          if (f.search.isNotEmpty) 'q': f.search,
        });
        return _page(res, Organization.fromJson);
      });

  Future<Organization> organization(int id) => _guard(() async {
        final res = await _dio.get('/organizations/$id');
        return Organization.fromJson((res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>);
      });

  Future<PageResult<Clinic>> clinics(int page, ClinicFilter f) => _guard(() async {
        final res = await _dio.get('/clinics', queryParameters: {
          'page': page,
          if (f.search.isNotEmpty) 'q': f.search,
          if (f.emergency) 'emergency_24h': 1,
          if (f.social) 'social_price': 1,
        });
        return _page(res, Clinic.fromJson);
      });

  Future<Clinic> clinic(int id) => _guard(() async {
        final res = await _dio.get('/clinics/$id');
        return Clinic.fromJson((res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>);
      });

  // ---- my area (ONG)
  Future<Organization?> myOrganization() => _guard(() async {
        final res = await _dio.get('/my/organization');
        final data = (res.data as Map<String, dynamic>)['data'];
        return data == null ? null : Organization.fromJson(data as Map<String, dynamic>);
      });

  Future<Organization> saveMyOrganization(Map<String, dynamic> fields, XFile? logo) =>
      _guard(() async {
        final form = FormData.fromMap({
          for (final e in fields.entries) if (e.value != null) e.key: e.value,
          if (logo != null)
            'logo': MultipartFile.fromBytes(await logo.readAsBytes(), filename: logo.name),
        });
        final res = await _dio.post('/my/organization', data: form);
        return Organization.fromJson((res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>);
      });

  Future<PageResult<Animal>> myAnimals(int page, MyAnimalFilter f) => _guard(() async {
        final res = await _dio.get('/my/animals', queryParameters: {
          'page': page,
          'status': ?f.status,
        });
        return _page(res, Animal.fromJson);
      });

  Future<Animal> myAnimal(int id) => _guard(() async {
        final res = await _dio.get('/my/animals/$id');
        return Animal.fromJson((res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>);
      });

  Future<Animal> saveMyAnimal(int? id, Map<String, dynamic> fields, List<XFile> photos) =>
      _guard(() async {
        final form = FormData.fromMap({
          for (final e in fields.entries) if (e.value != null) e.key: e.value,
          // PHP only builds an array from field names ending in [].
          if (photos.isNotEmpty)
            'photos[]': [
              for (final p in photos)
                MultipartFile.fromBytes(await p.readAsBytes(), filename: p.name),
            ],
        });
        final res = await _dio.post(id == null ? '/my/animals' : '/my/animals/$id', data: form);
        return Animal.fromJson((res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>);
      });

  Future<void> archiveMyAnimal(int id) => _guard(() => _dio.delete('/my/animals/$id'));

  Future<void> deleteMyPhoto(int animalId, int photoId) =>
      _guard(() => _dio.delete('/my/animals/$animalId/photos/$photoId'));

  Future<void> makeCover(int animalId, int photoId) =>
      _guard(() => _dio.post('/my/animals/$animalId/photos/$photoId/cover'));

  // ---- my area (clinic)
  Future<Clinic?> myClinic() => _guard(() async {
        final res = await _dio.get('/my/clinic');
        final data = (res.data as Map<String, dynamic>)['data'];
        return data == null ? null : Clinic.fromJson(data as Map<String, dynamic>);
      });

  Future<Clinic> saveMyClinic(Map<String, dynamic> fields, XFile? logo) => _guard(() async {
        final form = FormData.fromMap({
          for (final e in fields.entries) if (e.value != null) e.key: e.value,
          if (logo != null)
            'logo': MultipartFile.fromBytes(await logo.readAsBytes(), filename: logo.name),
        });
        final res = await _dio.post('/my/clinic', data: form);
        return Clinic.fromJson((res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>);
      });
}

final catalogRepositoryProvider =
    Provider((ref) => CatalogRepository(ref.watch(dioProvider)));

class AnimalsController extends PagedNotifier<Animal, AnimalFilter> {
  @override
  AnimalFilter get initialFilter => (search: '', species: null);
  @override
  Future<PageResult<Animal>> fetch(int page, AnimalFilter f) =>
      ref.read(catalogRepositoryProvider).animals(page, f);
}

class OrganizationsController extends PagedNotifier<Organization, OrganizationFilter> {
  @override
  OrganizationFilter get initialFilter => (search: '');
  @override
  Future<PageResult<Organization>> fetch(int page, OrganizationFilter f) =>
      ref.read(catalogRepositoryProvider).organizations(page, f);
}

class ClinicsController extends PagedNotifier<Clinic, ClinicFilter> {
  @override
  ClinicFilter get initialFilter => (search: '', emergency: false, social: false);
  @override
  Future<PageResult<Clinic>> fetch(int page, ClinicFilter f) =>
      ref.read(catalogRepositoryProvider).clinics(page, f);
}

class MyAnimalsController extends PagedNotifier<Animal, MyAnimalFilter> {
  @override
  MyAnimalFilter get initialFilter => (status: null);
  @override
  Future<PageResult<Animal>> fetch(int page, MyAnimalFilter f) =>
      ref.read(catalogRepositoryProvider).myAnimals(page, f);
}

final animalsProvider =
    NotifierProvider<AnimalsController, PagedState<Animal, AnimalFilter>>(AnimalsController.new);
final organizationsProvider = NotifierProvider<OrganizationsController,
    PagedState<Organization, OrganizationFilter>>(OrganizationsController.new);
final clinicsProvider =
    NotifierProvider<ClinicsController, PagedState<Clinic, ClinicFilter>>(ClinicsController.new);
final myAnimalsProvider = NotifierProvider<MyAnimalsController,
    PagedState<Animal, MyAnimalFilter>>(MyAnimalsController.new);

final animalDetailProvider = FutureProvider.autoDispose.family<Animal, int>(
    (ref, id) => ref.watch(catalogRepositoryProvider).animal(id));
final organizationDetailProvider = FutureProvider.autoDispose.family<Organization, int>(
    (ref, id) => ref.watch(catalogRepositoryProvider).organization(id));
final clinicDetailProvider = FutureProvider.autoDispose.family<Clinic, int>(
    (ref, id) => ref.watch(catalogRepositoryProvider).clinic(id));
final myOrganizationProvider = FutureProvider.autoDispose<Organization?>(
    (ref) => ref.watch(catalogRepositoryProvider).myOrganization());
final myClinicProvider = FutureProvider.autoDispose<Clinic?>(
    (ref) => ref.watch(catalogRepositoryProvider).myClinic());

/// Reload everything that lists animals (after a create/edit/archive).
void refreshAnimals(WidgetRef ref) {
  ref.invalidate(animalsProvider);
  ref.invalidate(myAnimalsProvider);
}
