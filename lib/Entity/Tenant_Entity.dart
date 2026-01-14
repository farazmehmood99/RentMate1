
import 'package:json_annotation/json_annotation.dart';
part 'Tenant_Entity.g.dart';
@JsonSerializable()
class TenantInformation {
  String nameOfTenant;
  String fatherName;
  String phoneNumber;
  String cnic;
  double amount;
  String dateTime;
  String ownerName;
  String recivedateTime;
  TenantInformation({required this.cnic,
    required this.nameOfTenant,
    required this.fatherName,
    required this.phoneNumber,
    required this.amount,
    required this.dateTime,
    required this.ownerName,
    required this.recivedateTime,
  });
  factory TenantInformation.fromJson(Map<String, dynamic> json) => _$TenantInformationFromJson(json);
  Map<String, dynamic> toJson() => _$TenantInformationToJson(this);
}
