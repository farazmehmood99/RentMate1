// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Tenant_Entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TenantInformation _$TenantInformationFromJson(Map<String, dynamic> json) =>
    TenantInformation(
      cnic: json['cnic'] as String,
      nameOfTenant: json['nameOfTenant']as String? ??"name",
      fatherName: json['fatherName'] as String? ??"fathername",
      phoneNumber: json['phoneNumber'] as String? ??"phoneNumber",
      amount: (json['amount'] as num).toDouble(),
      dateTime: json['dateTime'] as String? ??"dateTime",
      ownerName: json['ownerName'] as String? ??"ownerName",
      recivedateTime: json['recivedateTime'] as String? ??"recivedateTime",
    );

Map<String, dynamic> _$TenantInformationToJson(TenantInformation instance) =>
    <String, dynamic>{
      'nameOfTenant': instance.nameOfTenant,
      'fatherName': instance.fatherName,
      'phoneNumber': instance.phoneNumber,
      'cnic': instance.cnic,
      'amount': instance.amount,
      'dateTime': instance.dateTime,
      'ownerName': instance.ownerName,
      'recivedateTime': instance.recivedateTime,
    };
