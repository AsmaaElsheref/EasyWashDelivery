import '../../../user_coupon/data/models/user_coupon_model.dart';
import 'order_model.dart';

class GetOrderModelForCurrentUser {
  int? id;
  int? orderNo;
  String? description;
  DateTime? orderDate;
  List<OrderItems>? items;
  int? shoppingCartId;
  int? userId;
  String? user;
  String? userPhoneNumber;
  int? receiptAndDeliveryMethods;
  int? deliveryLocationId;
  String? deliveryLocation;
  DateTime? deliveryTimeFrom;
  DateTime? deliveryTimeTo;
  int? pickupLocationType;
  int? pickupLocationId;
  String? pickupLocation;
  DateTime? pickupTimeFrom;
  DateTime? pickupTimeTo;
  int? urgentPickupLocationId;
  String? urgentPickupLocation;
  DateTime? urgentPickupTimeFrom;
  DateTime? urgentpickupTimeTo;
  int? regularPickuplocationId;
  String? regularPickuplocation;
  DateTime? regularPickupTimeFrom;
  DateTime? regularPickupTimeTo;
  int? paymentMethod;
  double? serviceFees;
  double? valueAddedTax;
  double? deliveryFees;
  double? itemsTotalPrice;
  /*int? serviceFees;
  int? valueAddedTax;
  int? deliveryFees;
  int? itemsTotalPrice;*/
  int? trackingStatus;
  int? orderStatus;
  String? coupon;
  List<UserCoupons>? userCoupons;
  bool? refunded;
  bool? scheduled;
  String? orderReceiptTime;
  String? orderExecutionTime;
  List<DeliveryImages>? deliveryImages;
  List<ReceiptImages>? receiptImages;
  String? internalNotes;
  bool? isCancelled;
  String? cancelledBy;
  DateTime? cancelledDate;
  DateTime? shipmentReceivedFromClient;
  DateTime? shipmentArrivedAtLaundry;
  DateTime? orderCompleted;
  DateTime? shipmentReceivedFromLaundry;
  DateTime? shipmentLeftLaundry;
  DateTime? shipmentDeliveredToClient;

  List<int>? branches;

  GetOrderModelForCurrentUser(
      {this.id,
        this.orderNo,
        this.description,
        this.orderDate,
        this.items,
        this.shoppingCartId,
        this.userId,
        this.user,
        this.userPhoneNumber,
        this.receiptAndDeliveryMethods,
        this.deliveryLocationId,
        this.deliveryLocation,
        this.deliveryTimeFrom,
        this.deliveryTimeTo,
        this.pickupLocationType,
        this.pickupLocationId,
        this.pickupLocation,
        this.pickupTimeFrom,
        this.pickupTimeTo,
        this.urgentPickupLocationId,
        this.urgentPickupLocation,
        this.urgentPickupTimeFrom,
        this.urgentpickupTimeTo,
        this.regularPickuplocationId,
        this.regularPickuplocation,
        this.regularPickupTimeFrom,
        this.regularPickupTimeTo,
        this.paymentMethod,
        this.serviceFees,
        this.valueAddedTax,
        this.deliveryFees,
        this.trackingStatus,
        this.orderStatus,
        this.itemsTotalPrice,
        this.coupon,
        this.userCoupons,
        this.refunded,
        this.scheduled,
        this.orderReceiptTime,
        this.orderExecutionTime,
        this.deliveryImages,
        this.receiptImages,
        this.branches,
        this.internalNotes,
        this.isCancelled,
        this.cancelledBy,
        this.cancelledDate,
        this.shipmentReceivedFromClient,
        this.shipmentArrivedAtLaundry,
        this.orderCompleted,
        this.shipmentReceivedFromLaundry,
        this.shipmentLeftLaundry,
        this.shipmentDeliveredToClient});

  GetOrderModelForCurrentUser.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderNo = json['OrderNo'];
    description = json['Description'];
    if (json['OrderDate'] != null) {
      orderDate = DateTime.tryParse(json['OrderDate']);
    }
    // orderDate = json['OrderDate'];
    if (json['Items'] != null) {
      items = <OrderItems>[];
      json['Items'].forEach((v) {
        items!.add(new OrderItems.fromJson(v));
      });
    }
    shoppingCartId = json['ShoppingCartId'];
    userId = json['UserId'];
    user = json['User'];
    userPhoneNumber = json['UserPhoneNumber'];
    receiptAndDeliveryMethods = json['ReceiptAndDeliveryMethods'];
    deliveryLocationId = json['DeliveryLocationId'];
    deliveryLocation = json['DeliveryLocation'];
    if (json['DeliveryTimeFrom'] != null) {
      deliveryTimeFrom = DateTime.tryParse(json['DeliveryTimeFrom']);
    }
    // deliveryTimeFrom = json['DeliveryTimeFrom'];
    if (json['DeliveryTimeTo'] != null) {
      deliveryTimeTo = DateTime.tryParse(json['DeliveryTimeTo']);
    }
    // deliveryTimeTo = json['DeliveryTimeTo'];
    pickupLocationType = json['PickupLocationType'];
    pickupLocationId = json['PickupLocationId'];
    pickupLocation = json['PickupLocation'];
    if (json['PickupTimeFrom'] != null) {
      pickupTimeFrom = DateTime.tryParse(json['PickupTimeFrom']);
    }
    // deliveryTimeFrom = json['DeliveryTimeFrom'];
    if (json['PickupTimeTo'] != null) {
      pickupTimeTo = DateTime.tryParse(json['PickupTimeTo']);
    }
    /*pickupTimeFrom = json['PickupTimeFrom'];
    pickupTimeTo = json['PickupTimeTo'];*/
    urgentPickupLocationId = json['UrgentPickupLocationId'];
    urgentPickupLocation = json['UrgentPickupLocation'];
    if (json['UrgentPickupTimeFrom'] != null) {
      urgentPickupTimeFrom = DateTime.tryParse(json['UrgentPickupTimeFrom']);
    }
    // deliveryTimeFrom = json['DeliveryTimeFrom'];
    if (json['UrgentpickupTimeTo'] != null) {
      urgentpickupTimeTo = DateTime.tryParse(json['UrgentpickupTimeTo']);
    }
    /*urgentPickupTimeFrom = json['UrgentPickupTimeFrom'];
    urgentpickupTimeTo = json['UrgentpickupTimeTo'];*/
    regularPickuplocationId = json['RegularPickuplocationId'];
    regularPickuplocation = json['RegularPickuplocation'];
    if (json['RegularPickupTimeFrom'] != null) {
      regularPickupTimeFrom = DateTime.tryParse(json['RegularPickupTimeFrom']);
    }
    // deliveryTimeFrom = json['DeliveryTimeFrom'];
    if (json['RegularPickupTimeTo'] != null) {
      regularPickupTimeTo = DateTime.tryParse(json['RegularPickupTimeTo']);
    }
    // regularPickupTimeFrom = json['RegularPickupTimeFrom'];
    // regularPickupTimeTo = json['RegularPickupTimeTo'];
    paymentMethod = json['PaymentMethod'];
    serviceFees = (json['ServiceFees'] as num?)?.toDouble();
    valueAddedTax = (json['ValueAddedTax'] as num?)?.toDouble();
    deliveryFees = (json['DeliveryFees'] as num?)?.toDouble();
    itemsTotalPrice = (json['ItemsTotalPrice'] as num?)?.toDouble();
    /*serviceFees = json['ServiceFees'];
    valueAddedTax = json['ValueAddedTax'];
    deliveryFees = json['DeliveryFees'];
    itemsTotalPrice = json['ItemsTotalPrice'];*/
    trackingStatus = json['TrackingStatus'];
    orderStatus = json['OrderStatus'];
    coupon = json['Coupon'];
    if (json['UserCoupons'] != null) {
      userCoupons = <UserCoupons>[];
      json['UserCoupons'].forEach((v) {
        userCoupons!.add(new UserCoupons.fromJson(v));
      });
    }
    refunded = json['Refunded'];
    scheduled = json['Scheduled'];
    orderReceiptTime = json['OrderReceiptTime'];
    orderExecutionTime = json['OrderExecutionTime'];
    if (json['DeliveryImages'] != null) {
      deliveryImages = <DeliveryImages>[];
      json['DeliveryImages'].forEach((v) {
        deliveryImages!.add(new DeliveryImages.fromJson(v));
      });
    }
    if (json['ReceiptImages'] != null) {
      receiptImages = <ReceiptImages>[];
      json['ReceiptImages'].forEach((v) {
        receiptImages!.add(new ReceiptImages.fromJson(v));
      });
    }
    internalNotes = json['InternalNotes'];
    isCancelled = json['IsCancelled'];
    cancelledBy = json['CancelledBy'];
    if (json['CancelledDate'] != null) {
      cancelledDate = DateTime.tryParse(json['CancelledDate']);
    }
    if (json['ShipmentReceivedFromClient'] != null) {
      shipmentReceivedFromClient = DateTime.tryParse(json['ShipmentReceivedFromClient']);
    }
    // cancelledDate = json['CancelledDate'];
    // shipmentReceivedFromClient = json['ShipmentReceivedFromClient'];
    if (json['ShipmentArrivedAtLaundry'] != null) {
      shipmentArrivedAtLaundry = DateTime.tryParse(json['ShipmentArrivedAtLaundry']);
    }
    if (json['OrderCompleted'] != null) {
      orderCompleted = DateTime.tryParse(json['OrderCompleted']);
    }
    // shipmentArrivedAtLaundry = json['ShipmentArrivedAtLaundry'];
    // orderCompleted = json['OrderCompleted'];
    if (json['ShipmentReceivedFromLaundry'] != null) {
      shipmentReceivedFromLaundry = DateTime.tryParse(json['ShipmentReceivedFromLaundry']);
    }
    // shipmentReceivedFromLaundry = json['ShipmentReceivedFromLaundry'];
    if (json['ShipmentLeftLaundry'] != null) {
      shipmentReceivedFromLaundry = DateTime.tryParse(json['ShipmentLeftLaundry']);
    }
    if (json['ShipmentDeliveredToClient'] != null) {
      shipmentReceivedFromLaundry = DateTime.tryParse(json['ShipmentDeliveredToClient']);
    }
    branches = json['Branches'].cast<int>();
  }

  Map<String, dynamic> toJson() {

    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderNo'] = this.orderNo;
    data['Description'] = this.description;
    data['OrderDate'] = this.orderDate?.toIso8601String();
    // data['OrderDate'] = this.orderDate;
    if (this.items != null) {
      data['Items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['ShoppingCartId'] = this.shoppingCartId;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['UserPhoneNumber'] = this.userPhoneNumber;
    data['ReceiptAndDeliveryMethods'] = this.receiptAndDeliveryMethods;
    data['DeliveryLocationId'] = this.deliveryLocationId;
    data['DeliveryLocation'] = this.deliveryLocation;
    data['DeliveryTimeFrom'] = this.deliveryTimeFrom?.toIso8601String();
    // data['DeliveryTimeFrom'] = this.deliveryTimeFrom;
    data['DeliveryTimeTo'] = this.deliveryTimeTo?.toIso8601String();
    //  data['DeliveryTimeTo'] = this.deliveryTimeTo;
    data['PickupLocationType'] = this.pickupLocationType;
    data['PickupLocationId'] = this.pickupLocationId;
    data['PickupLocation'] = this.pickupLocation;
    data['PickupTimeFrom'] = this.pickupTimeFrom?.toIso8601String();
    // data['PickupTimeFrom'] = this.pickupTimeFrom;
    data['PickupTimeTo'] = this.pickupTimeTo?.toIso8601String();
    // data['PickupTimeTo'] = this.pickupTimeTo;
    data['UrgentPickupLocationId'] = this.urgentPickupLocationId;
    data['UrgentPickupLocation'] = this.urgentPickupLocation;
    data['UrgentPickupTimeFrom'] = this.urgentPickupTimeFrom?.toIso8601String();
    // data['PickupTimeFrom'] = this.pickupTimeFrom;
    data['UrgentpickupTimeTo'] = this.urgentpickupTimeTo?.toIso8601String();
    // data['UrgentPickupTimeFrom'] = this.urgentPickupTimeFrom;
    // data['UrgentpickupTimeTo'] = this.urgentpickupTimeTo;
    data['RegularPickuplocationId'] = this.regularPickuplocationId;
    data['RegularPickuplocation'] = this.regularPickuplocation;
    data['RegularPickupTimeFrom'] = this.regularPickupTimeFrom?.toIso8601String();
    // data['PickupTimeFrom'] = this.pickupTimeFrom;
    data['RegularPickupTimeTo'] = this.regularPickupTimeTo?.toIso8601String();
    /*data['RegularPickupTimeFrom'] = this.regularPickupTimeFrom;
    data['RegularPickupTimeTo'] = this.regularPickupTimeTo;*/
    data['PaymentMethod'] = this.paymentMethod;

    data['ServiceFees'] = this.serviceFees;
    data['ValueAddedTax'] = this.valueAddedTax;
    data['DeliveryFees'] = this.deliveryFees;
    data['TrackingStatus'] = this.trackingStatus;
    data['OrderStatus'] = this.orderStatus;
    data['ItemsTotalPrice'] = this.itemsTotalPrice;
    data['Coupon'] = this.coupon;
    if (this.userCoupons != null) {
      data['UserCoupons'] = this.userCoupons!.map((v) => v.toJson()).toList();
    }
    data['Refunded'] = this.refunded;
    data['Scheduled'] = this.scheduled;
    data['OrderReceiptTime'] = this.orderReceiptTime;
    data['OrderExecutionTime'] = this.orderExecutionTime;
    if (this.deliveryImages != null) {
      data['DeliveryImages'] =
          this.deliveryImages!.map((v) => v.toJson()).toList();
    }
    if (this.receiptImages != null) {
      data['ReceiptImages'] =
          this.receiptImages!.map((v) => v.toJson()).toList();
    }
    data['InternalNotes'] = this.internalNotes;
    data['IsCancelled'] = this.isCancelled;
    data['CancelledBy'] = this.cancelledBy;
    data['CancelledDate'] = this.cancelledDate?.toIso8601String();
    // data['CancelledDate'] = this.cancelledDate;
    data['ShipmentReceivedFromClient'] = this.shipmentReceivedFromClient?.toIso8601String();
    // data['ShipmentReceivedFromClient'] = this.shipmentReceivedFromClient;
    data['ShipmentArrivedAtLaundry'] = this.shipmentArrivedAtLaundry?.toIso8601String();
    // data['ShipmentArrivedAtLaundry'] = this.shipmentArrivedAtLaundry;
    data['OrderCompleted'] = this.orderCompleted?.toIso8601String();
    // data['OrderCompleted'] = this.orderCompleted;
    data['ShipmentReceivedFromLaundry'] = this.shipmentReceivedFromLaundry?.toIso8601String();
    // data['ShipmentReceivedFromLaundry'] = this.shipmentReceivedFromLaundry;
    data['ShipmentLeftLaundry'] = this.shipmentLeftLaundry?.toIso8601String();
    // data['ShipmentLeftLaundry'] = this.shipmentLeftLaundry;
    data['ShipmentDeliveredToClient'] = this.shipmentDeliveredToClient?.toIso8601String();
    data['Branches'] = this.branches;
    return data;
  }
}
