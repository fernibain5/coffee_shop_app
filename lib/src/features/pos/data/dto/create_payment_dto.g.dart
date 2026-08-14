// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_payment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreatePaymentDtoImpl _$$CreatePaymentDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$CreatePaymentDtoImpl(
      amount: (json['amount'] as num).toInt(),
      paymentSource: json['paymentSource'] as String,
    );

Map<String, dynamic> _$$CreatePaymentDtoImplToJson(
        _$CreatePaymentDtoImpl instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'paymentSource': instance.paymentSource,
    };
