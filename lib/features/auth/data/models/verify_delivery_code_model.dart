class VerifyDeliveryCodeModel {
  String? token;

  VerifyDeliveryCodeModel({this.token});

  VerifyDeliveryCodeModel.fromJson(Map<String, dynamic> json) {
    token = json['token'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['token'] = this.token;
    return data;
  }
}

