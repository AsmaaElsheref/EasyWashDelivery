class OrderDeliveryImageModel {
  int? id;
  int? orderId;
  int? orderNo;
  String? imageUrl;

  OrderDeliveryImageModel({this.id, this.orderId, this.orderNo, this.imageUrl});

  OrderDeliveryImageModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    orderNo = json['OrderNo'];
    imageUrl = json['ImageUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderId'] = this.orderId;
    data['OrderNo'] = this.orderNo;
    data['ImageUrl'] = this.imageUrl;
    return data;
  }
}