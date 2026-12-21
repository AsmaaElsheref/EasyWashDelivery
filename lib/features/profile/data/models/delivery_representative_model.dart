// DeliveryRepresentativeModel
class DeliveryRepresentativeModel {
  final int? id;
  final String? userId;
  final String? nameAr;
  final String? nameEn;
  final String? phoneNumber;
  final String? email;
  final String? password;
  final String? nationality;
  final int? gender;
  final DateTime? birthDate;
  final int? cityId;
  final String? city;
  final int? regionId;
  final String? region;
  final int? deliveryVehicleId;
  final String? deliveryVehicle;
  final String? ibanNo;
  final String? personalImage;
  final String? drivingLicenseImage;
  final String? residenceImage;
  final String? deliveryVehicleImage;
  final String? formImage;
  final String? bankAccountDocumentImage;
  final int? accountType;
  final bool? isCompanyLogistics;
  final bool? isIndividual;

  const DeliveryRepresentativeModel({
    this.id,
    this.userId,
    this.nameAr,
    this.nameEn,
    this.phoneNumber,
    this.email,
    this.password,
    this.nationality,
    this.gender,
    this.birthDate,
    this.cityId,
    this.city,
    this.regionId,
    this.region,
    this.deliveryVehicleId,
    this.deliveryVehicle,
    this.ibanNo,
    this.personalImage,
    this.drivingLicenseImage,
    this.residenceImage,
    this.deliveryVehicleImage,
    this.formImage,
    this.bankAccountDocumentImage,
    this.accountType,
    this.isCompanyLogistics,
    this.isIndividual,
  });

  factory DeliveryRepresentativeModel.fromJson(Map<String, dynamic> json) {
    return DeliveryRepresentativeModel(
      id: json['Id'] as int?,
      userId: json['UserId'] as String?,
      nameAr: json['NameAr'] as String?,
      nameEn: json['NameEn'] as String?,
      phoneNumber: json['PhoneNumber'] as String?,
      email: json['Email'] as String?,
      password: json['Password'] as String?,
      nationality: json['Nationality'] as String?,
      gender: json['Gender'] as int?,
      birthDate: json['BirthDate'] != null
          ? DateTime.tryParse(json['BirthDate'])
          : null,
      cityId: json['CityId'] as int?,
      city: json['City'] as String?,
      regionId: json['RegionId'] as int?,
      region: json['Region'] as String?,
      deliveryVehicleId: json['DeliveryVehicleId'] as int?,
      deliveryVehicle: json['DeliveryVehicle'] as String?,
      ibanNo: json['IBAN_No'] as String?,
      personalImage: json['PersonalImage'] as String?,
      drivingLicenseImage: json['DrivingLicenseImage'] as String?,
      residenceImage: json['ResidenceImage'] as String?,
      deliveryVehicleImage: json['DeliveryVehicleImage'] as String?,
      formImage: json['FormImage'] as String?,
      bankAccountDocumentImage: json['BankAccountDocumentImage'] as String?,
      accountType: json['AccountType'] as int?,
      isCompanyLogistics: json['IsCompanyLogistics'] as bool?,
      isIndividual: json['IsIndividual'] as bool?,
    );
  }

  Map<String, dynamic> toJson() => {
        'Id': id,
        'UserId': userId,
        'NameAr': nameAr,
        'NameEn': nameEn,
        'PhoneNumber': phoneNumber,
        'Email': email,
        'Password': password,
        'Nationality': nationality,
        'Gender': gender,
        'BirthDate': birthDate?.toIso8601String(),
        'CityId': cityId,
        'City': city,
        'RegionId': regionId,
        'Region': region,
        'DeliveryVehicleId': deliveryVehicleId,
        'DeliveryVehicle': deliveryVehicle,
        'IBAN_No': ibanNo,
        'PersonalImage': personalImage,
        'DrivingLicenseImage': drivingLicenseImage,
        'ResidenceImage': residenceImage,
        'DeliveryVehicleImage': deliveryVehicleImage,
        'FormImage': formImage,
        'BankAccountDocumentImage': bankAccountDocumentImage,
        'AccountType': accountType,
        'IsCompanyLogistics': isCompanyLogistics,
        'IsIndividual': isIndividual,
    "Deliveries": []
      };
}