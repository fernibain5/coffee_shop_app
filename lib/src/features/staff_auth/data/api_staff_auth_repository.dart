import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:coffee_shop_app/src/features/staff_auth/data/dto/staff_auth_dto.dart';
import 'package:coffee_shop_app/src/features/staff_auth/data/staff_auth_repository.dart';
import 'package:coffee_shop_app/src/features/staff_auth/domain/staff_models.dart';
import 'package:coffee_shop_app/src/utils/dio_client.dart';

part 'api_staff_auth_repository.g.dart';

class ApiStaffAuthRepository implements StaffAuthRepository {
  ApiStaffAuthRepository(this._dio);

  final Dio _dio;

  static const _loginPath = '/auth/login';
  static const _mePath = '/auth/me';

  @override
  Future<StaffToken> login(StaffLoginDto dto) async {
    final response = await _dio.post(
      _loginPath,
      data: dto.toJson(),
    );
    return StaffTokenDto.fromJson(response.data as Map<String, dynamic>)
        .toDomain();
  }

  @override
  Future<StaffUser> getMe() async {
    final response = await _dio.get(_mePath);
    return StaffUserDto.fromJson(response.data as Map<String, dynamic>)
        .toDomain();
  }
}

@Riverpod(keepAlive: true)
StaffAuthRepository staffAuthRepository(Ref ref) {
  final dio = ref.watch(dioClientProvider);
  return ApiStaffAuthRepository(dio);
}
