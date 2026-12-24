class AuthUser {
  AuthUser({
    required this.id,
    required this.name,
    required this.email,
    required this.type,
    this.phone,
    this.city,
    this.state,
  });

  final int id;
  final String name;
  final String email;

  /// adopter | organization | clinic
  final String type;
  final String? phone;
  final String? city;
  final String? state;

  bool get isAdopter => type == 'adopter';
  bool get isOrganization => type == 'organization';
  bool get isClinic => type == 'clinic';

  factory AuthUser.fromJson(Map<String, dynamic> json) => AuthUser(
        id: json['id'] as int,
        name: json['name'] as String,
        email: json['email'] as String,
        type: json['type'] as String,
        phone: json['phone'] as String?,
        city: json['city'] as String?,
        state: json['state'] as String?,
      );
}
