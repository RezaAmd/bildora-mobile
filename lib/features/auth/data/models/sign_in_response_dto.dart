class SignInResponseDto {
  final String token;
  final int tokenExpireAtUnix;
  final String refreshToken;
  final int refreshTokenExpireAtUnix;

  const SignInResponseDto({
    required this.token,
    required this.tokenExpireAtUnix,
    required this.refreshToken,
    required this.refreshTokenExpireAtUnix,
  });

  factory SignInResponseDto.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>;
    return SignInResponseDto(
      token: data['token'] as String,
      tokenExpireAtUnix: data['tokenExpireAtUnix'] as int,
      refreshToken: data['refreshToken'] as String,
      refreshTokenExpireAtUnix: data['refreshTokenExpireAtUnix'] as int,
    );
  }

  Map<String, dynamic> toJson() => {
        'token': token,
        'tokenExpireAtUnix': tokenExpireAtUnix,
        'refreshToken': refreshToken,
        'refreshTokenExpireAtUnix': refreshTokenExpireAtUnix,
      };
}
