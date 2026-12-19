class AuthUser {
  final String token;
  final DateTime tokenExpiry;
  final String refreshToken;
  final DateTime refreshTokenExpiry;

  const AuthUser({
    required this.token,
    required this.tokenExpiry,
    required this.refreshToken,
    required this.refreshTokenExpiry,
  });

  bool get isTokenExpired => DateTime.now().isAfter(tokenExpiry);
  bool get isRefreshTokenExpired => DateTime.now().isAfter(refreshTokenExpiry);

  factory AuthUser.fromDto(Map<String, dynamic> json) {
    return AuthUser(
      token: json['token'] as String,
      tokenExpiry: DateTime.fromMillisecondsSinceEpoch(
        (json['tokenExpireAtUnix'] as int) * 1000,
      ),
      refreshToken: json['refreshToken'] as String,
      refreshTokenExpiry: DateTime.fromMillisecondsSinceEpoch(
        (json['refreshTokenExpireAtUnix'] as int) * 1000,
      ),
    );
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'tokenExpireAtUnix': tokenExpiry.millisecondsSinceEpoch ~/ 1000,
        'refreshToken': refreshToken,
        'refreshTokenExpireAtUnix':
            refreshTokenExpiry.millisecondsSinceEpoch ~/ 1000,
      };
}
