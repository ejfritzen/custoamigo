import '../organizations/organization.dart';

class AnimalPhoto {
  AnimalPhoto({required this.id, required this.url, required this.thumbUrl});
  final int id;
  final String url;
  final String thumbUrl;

  factory AnimalPhoto.fromJson(Map<String, dynamic> j) => AnimalPhoto(
        id: j['id'] as int,
        url: j['url'] as String,
        thumbUrl: j['thumb_url'] as String,
      );
}

class Animal {
  Animal({
    required this.id,
    required this.name,
    required this.species,
    required this.sex,
    required this.status,
    this.size,
    this.ageMonths,
    this.breed,
    this.color,
    this.description,
    this.temperament,
    this.vaccinated = false,
    this.neutered = false,
    this.dewormed = false,
    this.goodWithKids,
    this.goodWithDogs,
    this.goodWithCats,
    this.specialNeeds,
    this.coverUrl,
    this.photos = const [],
    this.city,
    this.state,
    this.organization,
    this.rejectionReason,
  });

  final int id;
  final String name;
  final String species; // dog | cat | other
  final String sex; // female | male | unknown
  final String status; // pending | available | in_process | adopted | archived
  final String? size; // small | medium | large
  final int? ageMonths;
  final String? breed;
  final String? color;
  final String? description;
  final String? temperament;
  final bool vaccinated;
  final bool neutered;
  final bool dewormed;
  final bool? goodWithKids;
  final bool? goodWithDogs;
  final bool? goodWithCats;
  final String? specialNeeds;
  final String? coverUrl;
  final List<AnimalPhoto> photos;
  final String? city;
  final String? state;
  final Organization? organization;
  final String? rejectionReason;

  String get place => [city, state].where((e) => e != null && e.isNotEmpty).join(' - ');

  factory Animal.fromJson(Map<String, dynamic> j) => Animal(
        id: j['id'] as int,
        name: j['name'] as String,
        species: j['species'] as String,
        sex: j['sex'] as String,
        status: j['status'] as String,
        size: j['size'] as String?,
        ageMonths: j['age_months'] as int?,
        breed: j['breed'] as String?,
        color: j['color'] as String?,
        description: j['description'] as String?,
        temperament: j['temperament'] as String?,
        vaccinated: j['vaccinated'] as bool? ?? false,
        neutered: j['neutered'] as bool? ?? false,
        dewormed: j['dewormed'] as bool? ?? false,
        goodWithKids: j['good_with_kids'] as bool?,
        goodWithDogs: j['good_with_dogs'] as bool?,
        goodWithCats: j['good_with_cats'] as bool?,
        specialNeeds: j['special_needs'] as String?,
        coverUrl: j['cover_url'] as String?,
        photos: ((j['photos'] as List?) ?? const [])
            .map((e) => AnimalPhoto.fromJson(e as Map<String, dynamic>))
            .toList(),
        city: j['city'] as String?,
        state: j['state'] as String?,
        organization: j['organization'] is Map<String, dynamic>
            ? Organization.fromJson(j['organization'] as Map<String, dynamic>)
            : null,
        rejectionReason: j['rejection_reason'] as String?,
      );
}
