class Organization {
  Organization({
    required this.id,
    required this.name,
    this.description,
    this.city,
    this.state,
    this.logoUrl,
    this.pixKey,
    this.website,
    this.instagram,
    this.verified = false,
    this.document,
    this.email,
    this.phone,
    this.whatsapp,
    this.address,
    this.status,
    this.rejectionReason,
  });

  final int id;
  final String name;
  final String? description;
  final String? city;
  final String? state;
  final String? logoUrl;
  final String? pixKey;
  final String? website;
  final String? instagram;
  final bool verified;

  // Only returned to the owner.
  final String? document;
  final String? email;
  final String? phone;
  final String? whatsapp;
  final String? address;
  final String? status; // pending | approved | rejected
  final String? rejectionReason;

  String get place => [city, state].where((e) => e != null && e.isNotEmpty).join(' - ');

  factory Organization.fromJson(Map<String, dynamic> j) => Organization(
        id: j['id'] as int,
        name: j['name'] as String,
        description: j['description'] as String?,
        city: j['city'] as String?,
        state: j['state'] as String?,
        logoUrl: j['logo_url'] as String?,
        pixKey: j['pix_key'] as String?,
        website: j['website'] as String?,
        instagram: j['instagram'] as String?,
        verified: j['verified'] as bool? ?? false,
        document: j['document'] as String?,
        email: j['email'] as String?,
        phone: j['phone'] as String?,
        whatsapp: j['whatsapp'] as String?,
        address: j['address'] as String?,
        status: j['status'] as String?,
        rejectionReason: j['rejection_reason'] as String?,
      );
}
