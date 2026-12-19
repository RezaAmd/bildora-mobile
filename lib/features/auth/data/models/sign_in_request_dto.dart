class SignInRequestDto {
  final String username;
  final String password;

  const SignInRequestDto({
    required this.username,
    required this.password,
  });

  Map<String, dynamic> toJson() => {
        'username': username,
        'password': password,
      };
}
