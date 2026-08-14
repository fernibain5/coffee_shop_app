import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_payment_dto.freezed.dart';
part 'create_payment_dto.g.dart';

/// [paymentSource] must be exactly `'cash'` or `'card_external'` — the
/// backend's `CreatePaymentDto` rejects any other value (`wallet` is only
/// valid for wallet-app orders, which this staff app never creates).
@freezed
class CreatePaymentDto with _$CreatePaymentDto {
  const factory CreatePaymentDto({
    required int amount,
    required String paymentSource,
  }) = _CreatePaymentDto;

  factory CreatePaymentDto.fromJson(Map<String, dynamic> json) =>
      _$CreatePaymentDtoFromJson(json);
}
