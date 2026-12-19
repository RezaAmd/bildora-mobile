import 'package:bildora/core/errors/exceptions.dart';
import 'package:bildora/core/errors/failures.dart';
import 'package:bildora/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:bildora/features/auth/data/models/sign_in_request_dto.dart';
import 'package:bildora/features/auth/domain/models/auth_user.dart';

class AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  AuthRepository(this._remoteDataSource);

  Future<(AuthUser?, Failure?)> signIn({
    required String username,
    required String password,
  }) async {
    try {
      final request = SignInRequestDto(
        username: username,
        password: password,
      );
      
      final response = await _remoteDataSource.signIn(request);
      final authUser = AuthUser.fromDto(response.toJson());
      
      return (authUser, null);
    } on UnauthorizedException catch (e) {
      return (null, UnauthorizedFailure(e.message));
    } on ValidationException catch (e) {
      return (null, ValidationFailure(e.message));
    } on NetworkException catch (e) {
      return (null, NetworkFailure(e.message));
    } on ServerException catch (e) {
      return (null, ServerFailure(e.message));
    } catch (e) {
      return (null, UnexpectedFailure('خطای غیرمنتظره: ${e.toString()}'));
    }
  }
}
