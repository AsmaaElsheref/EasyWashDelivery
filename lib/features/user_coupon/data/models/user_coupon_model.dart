class UserCouponModel {
  int? id;
  int? couponId;
  String? coupon;
  int? userId;
  String? user;
  int? orderId;
  int? orderNo;
  String? usedAt;

  UserCouponModel(
      {this.id,
        this.couponId,
        this.coupon,
        this.userId,
        this.user,
        this.orderId,
        this.orderNo,
        this.usedAt});

  UserCouponModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    couponId = json['CouponId'];
    coupon = json['Coupon'];
    userId = json['UserId'];
    user = json['User'];
    orderId = json['OrderId'];
    orderNo = json['OrderNo'];
    usedAt = json['UsedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['CouponId'] = this.couponId;
    data['Coupon'] = this.coupon;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['OrderId'] = this.orderId;
    data['OrderNo'] = this.orderNo;
    data['UsedAt'] = this.usedAt;
    return data;
  }
}
/*class UserCouponModel {
  int? id;
  int? couponId;
  String? coupon;
  int? userId;
  String? user;
  int? orderId;
  int? orderNo;
  String? usedAt;

  UserCouponModel(
      {this.id,
        this.couponId,
        this.coupon,
        this.userId,
        this.user,
        this.orderId,
        this.orderNo,
        this.usedAt});

  UserCouponModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    couponId = json['CouponId'];
    coupon = json['Coupon'];
    userId = json['UserId'];
    user = json['User'];
    orderId = json['OrderId'];
    orderNo = json['OrderNo'];
    usedAt = json['UsedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['CouponId'] = this.couponId;
    data['Coupon'] = this.coupon;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['OrderId'] = this.orderId;
    data['OrderNo'] = this.orderNo;
    data['UsedAt'] = this.usedAt;
    return data;
  }
}*/