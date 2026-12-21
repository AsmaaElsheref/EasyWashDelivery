import '../../../order/data/models/order_model.dart';

class OrdersForRepresentativeModel {
  int? id;
  int? orderNo;
  String? description;
  DateTime? orderDate;
  List<OrderForRepresentiveItemsModel>? items;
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

  int? trackingStatus;
  int? orderStatus;
  /* double? valueAddedTax;
  int? deliveryFees;
  double? itemsTotalPrice;*/
  String? coupon;
  List<UserCoupons>? userCoupons;
  bool? refunded;
  bool? scheduled;
  String? orderReceiptTime;
  String? orderExecutionTime;
  List<DeliveryImages>? deliveryImages;
  List<ReceiptImages>? receiptImages;
  String? internalNotes;

  /// الملاحظة التي اختارها العميل من قائمة "الملاحظات السريعة" أو كتبها بنفسه.
  String? customerNote;

  /// نص الملاحظة السريعة كما أضافها الأدمن (للعرض للمندوب).
  String? quickNote;
  bool? isCancelled;
  String? cancelledBy;
  DateTime? cancelledDate;
  DateTime? shipmentReceivedFromClient;
  DateTime? shipmentArrivedAtLaundry;
  DateTime? orderCompleted;
  DateTime? shipmentReceivedFromLaundry;
  DateTime? shipmentLeftLaundry;
  DateTime? shipmentDeliveredToClient;
  int? flashDealId;
  String? flashDeal;

  OrdersForRepresentativeModel(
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
        this.internalNotes,
    this.customerNote,
    this.quickNote,
        this.isCancelled,
        this.cancelledBy,
        this.cancelledDate,
        this.shipmentReceivedFromClient,
        this.shipmentArrivedAtLaundry,
        this.orderCompleted,
        this.shipmentReceivedFromLaundry,
        this.shipmentLeftLaundry,
        this.shipmentDeliveredToClient,
        this.flashDealId,
        this.flashDeal});

  OrdersForRepresentativeModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderNo = json['OrderNo'];
    description = json['Description'];
    if (json['OrderDate'] != null) {
      orderDate = DateTime.tryParse(json['OrderDate']);
    }
    // orderDate = json['OrderDate'];
    if (json['Items'] != null) {
      items = <OrderForRepresentiveItemsModel>[];
      json['Items'].forEach((v) {
        items!.add(new OrderForRepresentiveItemsModel.fromJson(v));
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
    /*deliveryTimeFrom = json['DeliveryTimeFrom'];
    deliveryTimeTo = json['DeliveryTimeTo'];*/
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
    /*regularPickupTimeFrom = json['RegularPickupTimeFrom'];
    regularPickupTimeTo = json['RegularPickupTimeTo'];*/
    paymentMethod = json['PaymentMethod'];
    serviceFees = (json['ServiceFees'] as num?)?.toDouble();
    valueAddedTax = (json['ValueAddedTax'] as num?)?.toDouble();
    deliveryFees = (json['DeliveryFees'] as num?)?.toDouble();
    itemsTotalPrice = (json['ItemsTotalPrice'] as num?)?.toDouble();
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
    customerNote = json['CustomerNote'];
    quickNote = json['QuickNote'];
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
   /* cancelledDate = json['CancelledDate'];
    shipmentReceivedFromClient = json['ShipmentReceivedFromClient'];
    shipmentArrivedAtLaundry = json['ShipmentArrivedAtLaundry'];
    orderCompleted = json['OrderCompleted'];
    shipmentReceivedFromLaundry = json['ShipmentReceivedFromLaundry'];
    shipmentLeftLaundry = json['ShipmentLeftLaundry'];
    shipmentDeliveredToClient = json['ShipmentDeliveredToClient'];*/
    flashDealId = json['FlashDealId'];
    flashDeal = json['FlashDeal'];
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
    /*data['DeliveryTimeFrom'] = this.deliveryTimeFrom;
    data['DeliveryTimeTo'] = this.deliveryTimeTo;*/
    data['PickupLocationType'] = this.pickupLocationType;
    data['PickupLocationId'] = this.pickupLocationId;
    data['PickupLocation'] = this.pickupLocation;
    data['PickupTimeFrom'] = this.pickupTimeFrom?.toIso8601String();
    // data['PickupTimeFrom'] = this.pickupTimeFrom;
    data['PickupTimeTo'] = this.pickupTimeTo?.toIso8601String();
    /*data['PickupTimeFrom'] = this.pickupTimeFrom;
    data['PickupTimeTo'] = this.pickupTimeTo;*/
    data['UrgentPickupLocationId'] = this.urgentPickupLocationId;
    data['UrgentPickupLocation'] = this.urgentPickupLocation;
    data['UrgentPickupTimeFrom'] = this.urgentPickupTimeFrom?.toIso8601String();
    // data['PickupTimeFrom'] = this.pickupTimeFrom;
    data['UrgentpickupTimeTo'] = this.urgentpickupTimeTo?.toIso8601String();
    /*data['UrgentPickupTimeFrom'] = this.urgentPickupTimeFrom;
    data['UrgentpickupTimeTo'] = this.urgentpickupTimeTo;*/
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
    data['CustomerNote'] = this.customerNote;
    data['QuickNote'] = this.quickNote;
    data['IsCancelled'] = this.isCancelled;
    data['CancelledBy'] = this.cancelledBy;
    data['CancelledDate'] = this.cancelledDate;
    data['ShipmentReceivedFromClient'] = this.shipmentReceivedFromClient;
    data['ShipmentArrivedAtLaundry'] = this.shipmentArrivedAtLaundry;
    data['OrderCompleted'] = this.orderCompleted;
    data['ShipmentReceivedFromLaundry'] = this.shipmentReceivedFromLaundry;
    data['ShipmentLeftLaundry'] = this.shipmentLeftLaundry;
    data['ShipmentDeliveredToClient'] = this.shipmentDeliveredToClient;
    data['FlashDealId'] = this.flashDealId;
    data['FlashDeal'] = this.flashDeal;
    return data;
  }
}

class OrderForRepresentiveItemsModel {
  int? id;
  int? orderId;
  int? order;
  int? branchServiceId;
  int? serviceId;
  String? service;
  String? serviceImage;
  String? categoryName;
  int? branchId;
  String? branch;
  double? price;
  double? servicePrice;
  double? serviceUrgentPrice;
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;

  OrderForRepresentiveItemsModel(
      {this.id,
        this.orderId,
        this.order,
        this.branchServiceId,
        this.serviceId,
        this.service,
        this.serviceImage,
        this.categoryName,
        this.branchId,
        this.branch,
        this.price,
        this.servicePrice,
        this.serviceUrgentPrice,
        this.numberOfPieces,
        this.isUrgent,
        this.mainSectionId,
        this.mainSection,
        this.pieceTypeId,
        this.pieceType});

  OrderForRepresentiveItemsModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order = json['Order'];
    branchServiceId = json['BranchServiceId'];
    serviceId = json['ServiceId'];
    service = json['Service'];
    serviceImage = json['ServiceImage'];
    categoryName = json['CategoryName'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    price = (json['Price'] as num?)?.toDouble();
    servicePrice =(json['ServicePrice'] as num?)?.toDouble();
    serviceUrgentPrice = (json['ServiceUrgentPrice'] as num?)?.toDouble();
    /*price = json['Price'];
    servicePrice = json['ServicePrice'];
    serviceUrgentPrice = json['ServiceUrgentPrice'];*/
    numberOfPieces = json['NumberOfPieces'];
    isUrgent = json['IsUrgent'];
    mainSectionId = json['MainSectionId'];
    mainSection = json['MainSection'];
    pieceTypeId = json['PieceTypeId'];
    pieceType = json['PieceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderId'] = this.orderId;
    data['Order'] = this.order;
    data['BranchServiceId'] = this.branchServiceId;
    data['ServiceId'] = this.serviceId;
    data['Service'] = this.service;
    data['ServiceImage'] = this.serviceImage;
    data['CategoryName'] = this.categoryName;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['Price'] = this.price;
    data['ServicePrice'] = this.servicePrice;
    data['ServiceUrgentPrice'] = this.serviceUrgentPrice;
    data['NumberOfPieces'] = this.numberOfPieces;
    data['IsUrgent'] = this.isUrgent;
    data['MainSectionId'] = this.mainSectionId;
    data['MainSection'] = this.mainSection;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    return data;
  }
}