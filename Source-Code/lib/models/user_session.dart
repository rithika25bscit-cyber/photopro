class UserSession {
  const UserSession({
    required this.displayName,
    required this.email,
    required this.isGuest,
    this.city = '',
    this.photographerType = 'Street',
  });

  final String displayName;
  final String email;
  final bool isGuest;
  final String city;
  final String photographerType;

  String get firstName {
    final parts = displayName.trim().split(RegExp(r'\s+'));
    return parts.isNotEmpty && parts.first.isNotEmpty ? parts.first : 'Explorer';
  }

  Map<String, dynamic> toJson() => {
        'displayName': displayName,
        'email': email,
        'isGuest': isGuest,
        'city': city,
        'photographerType': photographerType,
      };

  factory UserSession.fromJson(Map<String, dynamic> json) => UserSession(
        displayName: json['displayName'] as String? ?? 'Explorer',
        email: json['email'] as String? ?? '',
        isGuest: json['isGuest'] as bool? ?? true,
        city: json['city'] as String? ?? '',
        photographerType: json['photographerType'] as String? ?? 'Street',
      );
}

class LocalAccount {
  const LocalAccount({
    required this.name,
    required this.email,
    required this.password,
    required this.city,
    required this.photographerType,
  });

  final String name;
  final String email;
  final String password;
  final String city;
  final String photographerType;

  Map<String, dynamic> toJson() => {
        'name': name,
        'email': email,
        'password': password,
        'city': city,
        'photographerType': photographerType,
      };

  factory LocalAccount.fromJson(Map<String, dynamic> json) => LocalAccount(
        name: json['name'] as String? ?? '',
        email: json['email'] as String? ?? '',
        password: json['password'] as String? ?? '',
        city: json['city'] as String? ?? '',
        photographerType: json['photographerType'] as String? ?? 'Street',
      );
}
