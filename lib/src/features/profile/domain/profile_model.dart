class ProfileModel {
  const ProfileModel({
    required this.userId,
    required this.email,
    this.firstName,
    this.middleInitial,
    this.lastName,
    this.suffix,
    this.role,
    this.avatarUrl,
    this.primaryLanguage,
    this.skillLevel,
    this.phoneNumber,
    this.city,
    this.province,
    this.userOnboarded,
  });

  final String userId;
  final String email;
  final String? firstName;
  final String? middleInitial;
  final String? lastName;
  final String? suffix;
  final String? role;
  final String? avatarUrl;
  final String? primaryLanguage;
  final String? skillLevel;
  final String? phoneNumber;
  final String? city;
  final String? province;
  final bool? userOnboarded;

  String get fullName {
    final String first = firstName?.trim() ?? '';
    final String last = lastName?.trim() ?? '';
    if (first.isEmpty && last.isEmpty) return email.split('@').first;
    return '$first $last'.trim();
  }

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      userId: json['user_id'] as String? ?? '',
      email: json['user_email'] as String? ?? '',
      firstName: json['user_first_name'] as String?,
      middleInitial: json['user_middle_initial'] as String?,
      lastName: json['user_last_name'] as String?,
      suffix: json['user_suffix'] as String?,
      role: json['user_role'] as String?,
      avatarUrl: json['user_avatar_url'] as String?,
      primaryLanguage: json['user_primary_language'] as String?,
      skillLevel: json['user_skill_level'] as String?,
      phoneNumber: json['user_phone_number'] as String?,
      city: json['user_city'] as String?,
      province: json['user_province'] as String?,
      userOnboarded: json['user_onboarded'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    final String now = DateTime.now().toIso8601String();
    return <String, dynamic>{
      'user_id': userId,
      'user_email': email,
      'user_first_name': firstName ?? '',
      'user_last_name': lastName ?? '',
      // Left out when unknown so a save from elsewhere never clears them.
      'user_middle_initial': ?middleInitial,
      'user_suffix': ?suffix,
      'user_role': role ?? 'learner',
      'user_avatar_url': avatarUrl ?? '',
      'user_onboarded': userOnboarded ?? false,
      'user_email_notifications': true,
      'user_created_at': now,
      'user_updated_at': now,
    };
  }
}
