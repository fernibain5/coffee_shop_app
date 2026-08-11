import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:coffee_shop_app/src/features/auth/data/auth_repository.dart';
import 'package:coffee_shop_app/src/features/auth/data/dto/auth_dto.dart';
import 'package:coffee_shop_app/src/features/auth/domain/auth_models.dart';
import 'package:coffee_shop_app/src/utils/dio_client.dart';

part 'api_auth_repository.g.dart';

class ApiAuthRepository implements AuthRepository {
  ApiAuthRepository(this._dio);

  final Dio _dio;

  static const _customersPath = '/customers';
  static const _loginPath = '/customer-auth/login';

  @override
  Future<Customer> register(RegisterDto dto) async {
    final response = await _dio.post(
      _customersPath,
      data: dto.toJson(),
    );
    return CustomerDto.fromJson(response.data as Map<String, dynamic>)
        .toDomain();
  }

  @override
  Future<AuthToken> login(LoginDto dto) async {
    final response = await _dio.post(
      _loginPath,
      data: dto.toJson(),
    );
    return AuthTokenDto.fromJson(response.data as Map<String, dynamic>)
        .toDomain();
  }
}

@Riverpod(keepAlive: true)
AuthRepository authRepository(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return ApiAuthRepository(dio);
}
