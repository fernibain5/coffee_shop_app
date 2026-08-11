import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:coffee_shop_app/src/features/staff_auth/application/staff_auth_service.dart';
import 'package:coffee_shop_app/src/features/staff_auth/data/dto/staff_auth_dto.dart';

part 'staff_auth_controller.g.dart';

@riverpod
class StaffAuthController extends _$StaffAuthController {
  @override
  FutureOr<void> build() {}

  Future<void> login(StaffLoginDto dto) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(staffAuthServiceProvider).login(dto),
    );
  }

  Future<void> logout() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(staffAuthServiceProvider).logout(),
    );
  }
}
