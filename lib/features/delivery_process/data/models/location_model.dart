/// Model for nested location objects returned by GetWithOrderDetails API.
/// Used for DeliveryLocation, PickupLocation, UrgentPickupLocation, RegularPickuplocation.
class LocationModel {
  int? id;
  String? name;
  int? cityId;
  String? city;
  int? regionId;
  String? region;
  String? residenceAddress;
  String? phoneNumber;
  double? longitude;
  double? latitude;
  bool? isMain;
  int? userId;

  LocationModel({
    this.id,
    this.name,
    this.cityId,
    this.city,
    this.regionId,
    this.region,
    this.residenceAddress,
    this.phoneNumber,
    this.longitude,
    this.latitude,
    this.isMain,
    this.userId,
  });

  LocationModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    cityId = json['CityId'];
    city = json['City'];
    regionId = json['RegionId'];
    region = json['Region'];
    residenceAddress = json['ResidenceAddress'];
    phoneNumber = json['PhoneNumber'];
    longitude = (json['Longitude'] as num?)?.toDouble();
    latitude = (json['Latitude'] as num?)?.toDouble();
    isMain = json['IsMain'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['Id'] = id;
    data['Name'] = name;
    data['CityId'] = cityId;
    data['City'] = city;
    data['RegionId'] = regionId;
    data['Region'] = region;
    data['ResidenceAddress'] = residenceAddress;
    data['PhoneNumber'] = phoneNumber;
    data['Longitude'] = longitude;
    data['Latitude'] = latitude;
    data['IsMain'] = isMain;
    data['UserId'] = userId;
    return data;
  }

  /// Returns the display name for this location.
  /// Falls back through name -> residenceAddress -> region -> city -> "--"
  String get displayName {
    if (name != null && name!.isNotEmpty) return name!;
    if (residenceAddress != null && residenceAddress!.isNotEmpty)
      return residenceAddress!;
    if (region != null && region!.isNotEmpty) return region!;
    if (city != null && city!.isNotEmpty) return city!;
    return '--';
  }

  /// Returns true if this location has valid coordinates for map opening.
  bool get hasValidCoordinates {
    return latitude != null &&
        longitude != null &&
        latitude != 0 &&
        longitude != 0;
  }
}
