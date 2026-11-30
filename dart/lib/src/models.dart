/// Response models for the Visa Requirements API.

/// API Response wrapper.
class VisarequirementsResponse {
  final String status;
  final dynamic error;
  final VisarequirementsData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  VisarequirementsResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory VisarequirementsResponse.fromJson(Map<String, dynamic> json) => VisarequirementsResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? VisarequirementsData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Visa Requirements API.

class VisarequirementsData {
  String? passport;
  String? passportName;
  String? destination;
  String? destinationName;
  String? requirement;
  String? requirementLabel;
  bool? visaRequiredInAdvance;
  num? allowedStayDays;
  String? allowedStay;
  List<String>? options;
  dynamic onlineApplication;
  String? updatedAt;

  VisarequirementsData({
    this.passport,
    this.passportName,
    this.destination,
    this.destinationName,
    this.requirement,
    this.requirementLabel,
    this.visaRequiredInAdvance,
    this.allowedStayDays,
    this.allowedStay,
    this.options,
    this.onlineApplication,
    this.updatedAt,
  });

  factory VisarequirementsData.fromJson(Map<String, dynamic> json) => VisarequirementsData(
      passport: json['passport'],
      passportName: json['passportName'],
      destination: json['destination'],
      destinationName: json['destinationName'],
      requirement: json['requirement'],
      requirementLabel: json['requirementLabel'],
      visaRequiredInAdvance: json['visaRequiredInAdvance'],
      allowedStayDays: json['allowedStayDays'],
      allowedStay: json['allowedStay'],
      options: (json['options'] as List?)?.cast<String>(),
      onlineApplication: json['onlineApplication'],
      updatedAt: json['updatedAt'],
    );
}

class VisarequirementsRequest {
  String passport;
  String destination;

  VisarequirementsRequest({
    required this.passport,
    required this.destination,
  });

  Map<String, dynamic> toJson() => {
      'passport': passport,
      'destination': destination,
    };
}
