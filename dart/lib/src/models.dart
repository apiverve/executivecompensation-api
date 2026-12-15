/// Response models for the Executive Compensation API.

/// API Response wrapper.
class ExecutivecompensationResponse {
  final String status;
  final dynamic error;
  final ExecutivecompensationData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  ExecutivecompensationResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory ExecutivecompensationResponse.fromJson(Map<String, dynamic> json) => ExecutivecompensationResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? ExecutivecompensationData.fromJson(json['data']) : null,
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

/// Response data for the Executive Compensation API.

class ExecutivecompensationData {
  String? ticker;
  num? cik;
  String? company;
  num? yearsAvailable;
  num? yearsReturned;
  num? latestFiscalYear;
  List<ExecutivecompensationDataYearsItem>? years;

  ExecutivecompensationData({
    this.ticker,
    this.cik,
    this.company,
    this.yearsAvailable,
    this.yearsReturned,
    this.latestFiscalYear,
    this.years,
  });

  factory ExecutivecompensationData.fromJson(Map<String, dynamic> json) => ExecutivecompensationData(
      ticker: json['ticker'],
      cik: json['cik'],
      company: json['company'],
      yearsAvailable: json['yearsAvailable'],
      yearsReturned: json['yearsReturned'],
      latestFiscalYear: json['latestFiscalYear'],
      years: (json['years'] as List?)?.map((e) => ExecutivecompensationDataYearsItem.fromJson(e)).toList(),
    );
}

class ExecutivecompensationDataYearsItem {
  num? fiscalYear;
  String? fiscalYearEnd;
  num? ceoTotalCompensation;
  num? ceoCompensationActuallyPaid;
  num? ceoActuallyPaidToTotalRatio;
  num? otherNeoAverageTotalCompensation;
  num? otherNeoAverageCompensationActuallyPaid;
  num? ceoPayMultipleOfOtherNeos;
  num? totalShareholderReturn;
  num? peerGroupTotalShareholderReturn;
  String? filingUrl;

  ExecutivecompensationDataYearsItem({
    this.fiscalYear,
    this.fiscalYearEnd,
    this.ceoTotalCompensation,
    this.ceoCompensationActuallyPaid,
    this.ceoActuallyPaidToTotalRatio,
    this.otherNeoAverageTotalCompensation,
    this.otherNeoAverageCompensationActuallyPaid,
    this.ceoPayMultipleOfOtherNeos,
    this.totalShareholderReturn,
    this.peerGroupTotalShareholderReturn,
    this.filingUrl,
  });

  factory ExecutivecompensationDataYearsItem.fromJson(Map<String, dynamic> json) => ExecutivecompensationDataYearsItem(
      fiscalYear: json['fiscalYear'],
      fiscalYearEnd: json['fiscalYearEnd'],
      ceoTotalCompensation: json['ceoTotalCompensation'],
      ceoCompensationActuallyPaid: json['ceoCompensationActuallyPaid'],
      ceoActuallyPaidToTotalRatio: json['ceoActuallyPaidToTotalRatio'],
      otherNeoAverageTotalCompensation: json['otherNeoAverageTotalCompensation'],
      otherNeoAverageCompensationActuallyPaid: json['otherNeoAverageCompensationActuallyPaid'],
      ceoPayMultipleOfOtherNeos: json['ceoPayMultipleOfOtherNeos'],
      totalShareholderReturn: json['totalShareholderReturn'],
      peerGroupTotalShareholderReturn: json['peerGroupTotalShareholderReturn'],
      filingUrl: json['filingUrl'],
    );
}

class ExecutivecompensationRequest {
  String? ticker;
  String? cik;

  ExecutivecompensationRequest({
    this.ticker,
    this.cik,
  });

  Map<String, dynamic> toJson() => {
      if (ticker != null) 'ticker': ticker,
      if (cik != null) 'cik': cik,
    };
}
