import 'package:json_annotation/json_annotation.dart';

part 'login_response_model.g.dart';

@JsonSerializable()
class LoginResponseModel {
  const LoginResponseModel({
    this.id,
    this.employeeId,
    this.userName,
    this.name,
    this.role,
    this.roles,
    this.permissions,
    this.token,
    this.refreshToken,
    this.branchId,
    this.branchName,
    this.imageUrl,
    this.tenantStatus,
    this.trialEndsAt,
    this.seatLimit,
    this.orgModel,
    this.labelOverrides,
    this.features,
  });

  final String? id;
  final String? employeeId;
  final String? userName;
  final String? name;
  final String? role;
  final List<String>? roles;
  final List<String>? permissions;
  final String? token;
  final String? refreshToken;
  final int? branchId;
  final String? branchName;
  final String? imageUrl;

  final String? tenantStatus;
  final DateTime? trialEndsAt;
  final int? seatLimit;
  final String? orgModel;
  final Map<String, dynamic>? labelOverrides;
  final List<String>? features;

  bool get isContractorWorker => orgModel == 'contractor_worker';

  List<String> get allRoles {
    final set = <String>{};
    if (role != null && role!.trim().isNotEmpty) {
      set.add(role!.trim());
    }
    if (roles != null) {
      for (final r in roles!) {
        if (r.trim().isNotEmpty) set.add(r.trim());
      }
    }
    return set.toList();
  }

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) =>
      _$LoginResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginResponseModelToJson(this);

  LoginResponseModel copyWith({String? refreshToken}) => LoginResponseModel(
    id: id,
    employeeId: employeeId,
    userName: userName,
    name: name,
    role: role,
    roles: roles,
    permissions: permissions,
    token: token,
    refreshToken: refreshToken ?? this.refreshToken,
    branchId: branchId,
    branchName: branchName,
    imageUrl: imageUrl,
    tenantStatus: tenantStatus,
    trialEndsAt: trialEndsAt,
    seatLimit: seatLimit,
    orgModel: orgModel,
    labelOverrides: labelOverrides,
    features: features,
  );
}
