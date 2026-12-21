class VerifyDeliveryCodeInputModel {
  String? code;
  String? phoneNumber;
  String? imageUrl;
  double? longitude;
  double? latitude;

  VerifyDeliveryCodeInputModel(
      {this.code,
        this.phoneNumber,
        this.imageUrl,
        this.longitude,
        this.latitude});

  VerifyDeliveryCodeInputModel.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    phoneNumber = json['PhoneNumber'];
    imageUrl = json['ImageUrl'];
    longitude = (json['Longitude'] as num?)?.toDouble();
    latitude  = (json['Latitude'] as num?)?.toDouble();
    /*longitude = json['Longitude'];
    latitude = json['Latitude'];*/
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Code'] = this.code;
    data['PhoneNumber'] = this.phoneNumber;
    data['ImageUrl'] = this.imageUrl;
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    return data;
  }
}