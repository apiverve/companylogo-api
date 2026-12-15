/// Response models for the Company Logo API.

/// API Response wrapper.
class CompanylogoResponse {
  final String status;
  final dynamic error;
  final CompanylogoData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  CompanylogoResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory CompanylogoResponse.fromJson(Map<String, dynamic> json) => CompanylogoResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? CompanylogoData.fromJson(json['data']) : null,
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

/// Response data for the Company Logo API.

class CompanylogoData {
  String? domain;
  String? pageUrl;
  String? siteName;
  CompanylogoDataLogo? logo;
  List<CompanylogoDataIconsItem>? icons;
  num? iconCount;
  dynamic organizationLogo;
  String? socialImage;
  String? themeColor;
  String? manifestUrl;

  CompanylogoData({
    this.domain,
    this.pageUrl,
    this.siteName,
    this.logo,
    this.icons,
    this.iconCount,
    this.organizationLogo,
    this.socialImage,
    this.themeColor,
    this.manifestUrl,
  });

  factory CompanylogoData.fromJson(Map<String, dynamic> json) => CompanylogoData(
      domain: json['domain'],
      pageUrl: json['pageUrl'],
      siteName: json['siteName'],
      logo: json['logo'] != null ? CompanylogoDataLogo.fromJson(json['logo']) : null,
      icons: (json['icons'] as List?)?.map((e) => CompanylogoDataIconsItem.fromJson(e)).toList(),
      iconCount: json['iconCount'],
      organizationLogo: json['organizationLogo'],
      socialImage: json['socialImage'],
      themeColor: json['themeColor'],
      manifestUrl: json['manifestUrl'],
    );
}

class CompanylogoDataLogo {
  String? url;
  String? source;
  String? format;
  num? width;
  num? height;

  CompanylogoDataLogo({
    this.url,
    this.source,
    this.format,
    this.width,
    this.height,
  });

  factory CompanylogoDataLogo.fromJson(Map<String, dynamic> json) => CompanylogoDataLogo(
      url: json['url'],
      source: json['source'],
      format: json['format'],
      width: json['width'],
      height: json['height'],
    );
}

class CompanylogoDataIconsItem {
  String? url;
  String? source;
  String? format;
  dynamic width;
  dynamic height;

  CompanylogoDataIconsItem({
    this.url,
    this.source,
    this.format,
    this.width,
    this.height,
  });

  factory CompanylogoDataIconsItem.fromJson(Map<String, dynamic> json) => CompanylogoDataIconsItem(
      url: json['url'],
      source: json['source'],
      format: json['format'],
      width: json['width'],
      height: json['height'],
    );
}

class CompanylogoRequest {
  String domain;

  CompanylogoRequest({
    required this.domain,
  });

  Map<String, dynamic> toJson() => {
      'domain': domain,
    };
}
