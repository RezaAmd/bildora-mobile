import 'package:dio/dio.dart';
import 'package:bildora/core/network/api_endpoints.dart';
import 'package:bildora/core/errors/exceptions.dart';
import 'package:bildora/features/auth/data/models/sign_in_request_dto.dart';
import 'package:bildora/features/auth/data/models/sign_in_response_dto.dart';

class AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSource(this._dio);

  Future<SignInResponseDto> signIn(SignInRequestDto request) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.signIn,
        data: request.toJson(),
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;
        
        if (data['isSuccess'] == true) {
          return SignInResponseDto.fromJson(data);
        } else {
          final errors = data['errors'] as List?;
          final messages = data['messages'] as List?;
          final errorMessage = errors?.isNotEmpty == true
              ? errors!.first.toString()
              : messages?.isNotEmpty == true
                  ? messages!.first.toString()
                  : 'خطای ورود به سیستم';
          throw ServerException(errorMessage);
        }
      } else {
        throw ServerException('خطای سرور', response.statusCode);
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw NetworkException('زمان اتصال به سرور به پایان رسید');
      } else if (e.type == DioExceptionType.connectionError) {
        throw NetworkException('خطا در اتصال به سرور');
      } else if (e.response != null) {
        final statusCode = e.response!.statusCode;
        if (statusCode == 401) {
          throw UnauthorizedException('نام کاربری یا رمز عبور اشتباه است');
        } else if (statusCode == 404) {
          throw NotFoundException('آدرس API یافت نشد');
        } else if (statusCode == 400) {
          final data = e.response!.data;
          if (data is Map<String, dynamic>) {
            final errors = data['errors'] as List?;
            final errorMessage = errors?.isNotEmpty == true
                ? errors!.first.toString()
                : 'اطلاعات وارد شده نامعتبر است';
            throw ValidationException(errorMessage);
          }
          throw ValidationException('اطلاعات وارد شده نامعتبر است');
        } else {
          throw ServerException('خطای سرور', statusCode);
        }
      } else {
        throw NetworkException('خطا در اتصال به سرور');
      }
    } catch (e) {
      if (e is AppException) {
        rethrow;
      }
      throw ServerException('خطای غیرمنتظره: ${e.toString()}');
    }
  }
}
