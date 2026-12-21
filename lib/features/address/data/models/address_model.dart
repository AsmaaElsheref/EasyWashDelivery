/*class AddressModel {
  int? id;
  String? name;
  int? cityId;
  String? city;
  int? regionId;
  String? region;
  String? residenceAddress;
  String? phoneNumber;
  int? longitude;
  int? latitude;
  bool? isMain;
  int? userId;

  AddressModel(
      {this.id,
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
        this.userId});

  AddressModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    cityId = json['CityId'];
    city = json['City'];
    regionId = json['RegionId'];
    region = json['Region'];
    residenceAddress = json['ResidenceAddress'];
    phoneNumber = json['PhoneNumber'];
    longitude = json['Longitude'];
    latitude = json['Latitude'];
    isMain = json['IsMain'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['CityId'] = this.cityId;
    data['City'] = this.city;
    data['RegionId'] = this.regionId;
    data['Region'] = this.region;
    data['ResidenceAddress'] = this.residenceAddress;
    data['PhoneNumber'] = this.phoneNumber;
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['IsMain'] = this.isMain;
    data['UserId'] = this.userId;
    return data;
  }
}*/
class AddressModel {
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

  AddressModel(
      {this.id,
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
        this.userId});

  AddressModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    cityId = json['CityId'];
    city = json['City'];
    regionId = json['RegionId'];
    region = json['Region'];
    residenceAddress = json['ResidenceAddress'];
    phoneNumber = json['PhoneNumber'];
    longitude = (json['Longitude'] as num?)?.toDouble();
    latitude  = (json['Latitude'] as num?)?.toDouble();
    isMain = json['IsMain'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['CityId'] = this.cityId;
    data['City'] = this.city;
    data['RegionId'] = this.regionId;
    data['Region'] = this.region;
    data['ResidenceAddress'] = this.residenceAddress;
    data['PhoneNumber'] = this.phoneNumber;
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['IsMain'] = this.isMain;
    data['UserId'] = this.userId;
    return data;
  }
}
/*class AddressModel {
  int? id;
  String? name;
  String? city;
  String? region;
  String? residenceAddress;
  String? phoneNumber;
  double? longitude;
  double? latitude;
  bool? isMain;
  int? userId;

  AddressModel(
      {this.id,
        this.name,
        this.city,
        this.region,
        this.residenceAddress,
        this.phoneNumber,
        this.longitude,
        this.latitude,
        this.isMain,
        this.userId});

  AddressModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    city = json['City'];
    region = json['Region'];
    residenceAddress = json['ResidenceAddress'];
    phoneNumber = json['PhoneNumber'];
    longitude = (json['Longitude'] as num?)?.toDouble();
    latitude  = (json['Latitude'] as num?)?.toDouble();
    isMain = json['IsMain'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['City'] = this.city;
    data['Region'] = this.region;
    data['ResidenceAddress'] = this.residenceAddress;
    data['PhoneNumber'] = this.phoneNumber;
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['IsMain'] = this.isMain;
    data['UserId'] = this.userId;
    return data;
  }
}*/