class Clinic {
  Clinic({
    required this.id,
    required this.name,
    this.description,
    this.phone,
    this.whatsapp,
    this.email,
    this.website,
    this.instagram,
    this.address,
    this.city,
    this.state,
    this.lat,
    this.lng,
    this.openingHours,
    this.services,
    this.emergency24h = false,
    this.socialPrice = false,
    this.logoUrl,
    this.distanceKm,
    this.document,
    this.crmv,
    this.status,
    this.rejectionReason,
  });

  final int id;
  final String name;
  final String? description;
  final String? phone;
  final String? whatsapp;
  final String? email;
  final String? website;
  final String? instagram;
  final String? address;
  final String? city;
  final String? state;
  final double? lat;
  final double? lng;
  final String? openingHours;
  final String? services;
  final bool emergency24h;
  final bool socialPrice;
  final String? logoUrl;
  final double? distanceKm;

  // Only returned to the owner.
  final String? document;
  final String? crmv;
  final String? status;
  final String? rejectionReason;

  String get place => [city, state].where((e) => e != null && e.isNotEmpty).join(' - ');

  factory Clinic.fromJson(Map<String, dynamic> j) => Clinic(
        id: j['id'] as int,
        name: j['name'] as String,
        description: j['description'] as String?,
        phone: j['phone'] as String?,
        whatsapp: j['whatsapp'] as String?,
        email: j['email'] as String?,
        website: j['website'] as String?,
        instagram: j['instagram'] as String?,
        address: j['address'] as String?,
        city: j['city'] as String?,
        state: j['state'] as String?,
        lat: (j['lat'] as num?)?.toDouble(),
        lng: (j['lng'] as num?)?.toDouble(),
        openingHours: j['opening_hours'] as String?,
        services: j['services'] as String?,
        emergency24h: j['emergency_24h'] as bool? ?? false,
        socialPrice: j['social_price'] as bool? ?? false,
        logoUrl: j['logo_url'] as String?,
        distanceKm: (j['distance_km'] as num?)?.toDouble(),
        document: j['document'] as String?,
        crmv: j['crmv'] as String?,
        status: j['status'] as String?,
        rejectionReason: j['rejection_reason'] as String?,
      );
}
