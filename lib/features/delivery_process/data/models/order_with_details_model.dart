import 'package:app/features/order/data/models/order_model.dart';

import 'delivery_process_model.dart';

class DeliveryProcessWithOrderDetailsMODEL {
  int? id;
  int? orderId;
  OrderModel? order;
  int? representativeId;
  String? representativeNameAr;
  String? representativeNameEn;
  int? status;
  DateTime? pickedFromClientAt;
  DateTime? deliveredToLaundryAt;
  DateTime? pickedFromLaundryAt;
  DateTime? deliveredToClientAt;
  DateTime? assignedAt;
  DateTime? cancelledAt;
  String? cancelReason;
  bool? isCancelled;
  List<DeliveryImages>? deliveryImages;
  List<ReceiptImages>? receiptImages;
  double? distanceKm;
  double? deliveryFees;
  int? clientReward;
  List<BranchFee>? branchFee;

  DeliveryProcessWithOrderDetailsMODEL(
      {this.id,
        this.orderId,
        this.order,
        this.representativeId,
        this.representativeNameAr,
        this.representativeNameEn,
        this.status,
        this.pickedFromClientAt,
        this.deliveredToLaundryAt,
        this.pickedFromLaundryAt,
        this.deliveredToClientAt,
        this.assignedAt,
        this.cancelledAt,
        this.cancelReason,
        this.isCancelled,
        this.deliveryImages,
        this.receiptImages,
        this.distanceKm,
        this.deliveryFees,
        this.clientReward,
        this.branchFee});

  DeliveryProcessWithOrderDetailsMODEL.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order = json['Order'] != null ? OrderModel.fromJson(json['Order']) : null;
    representativeId = json['RepresentativeId'];
    representativeNameAr = json['RepresentativeNameAr'];
    representativeNameEn = json['RepresentativeNameEn'];
    status = json['Status'];
    pickedFromClientAt = json['PickedFromClientAt'] != null ? DateTime.tryParse(json['PickedFromClientAt']) : null;
    deliveredToLaundryAt = json['DeliveredToLaundryAt'] != null
        ? DateTime.tryParse(json['DeliveredToLaundryAt'])
        : null;
    pickedFromLaundryAt = json['PickedFromLaundryAt'] != null
        ? DateTime.tryParse(json['PickedFromLaundryAt'])
        : null;
    deliveredToClientAt = json['DeliveredToClientAt'] != null
        ? DateTime.tryParse(json['DeliveredToClientAt'])
        : null;
    assignedAt = json['AssignedAt'] != null
        ? DateTime.tryParse(json['AssignedAt'])
        : null;
    cancelledAt = json['CancelledAt'] != null
        ? DateTime.tryParse(json['CancelledAt'])
        : null;
    /*pickedFromClientAt = json['PickedFromClientAt'];
    deliveredToLaundryAt = json['DeliveredToLaundryAt'];
    pickedFromLaundryAt = json['PickedFromLaundryAt'];
    deliveredToClientAt = json['DeliveredToClientAt'];
    assignedAt = json['AssignedAt'];
    cancelledAt = json['CancelledAt'];*/
    cancelReason = json['CancelReason'];
    isCancelled = json['IsCancelled'];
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
    distanceKm = (json['DistanceKm'] as num?)?.toDouble();
    deliveryFees = (json['DeliveryFees'] as num?)?.toDouble();
    /*distanceKm = json['DistanceKm'];
    deliveryFees = json['DeliveryFees'];*/
    clientReward = json['ClientReward'];
    if (json['BranchFee'] != null) {
      branchFee = <BranchFee>[];
      json['BranchFee'].forEach((v) {
        branchFee!.add(new BranchFee.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderId'] = this.orderId;
    if (this.order != null) {
      data['Order'] = this.order!.toJson();
    }
    data['RepresentativeId'] = this.representativeId;
    data['RepresentativeNameAr'] = this.representativeNameAr;
    data['RepresentativeNameEn'] = this.representativeNameEn;
    data['Status'] = this.status;
    data['PickedFromClientAt'] = pickedFromClientAt?.toIso8601String();
    data['DeliveredToLaundryAt'] = deliveredToLaundryAt?.toIso8601String();
    data['PickedFromLaundryAt'] = pickedFromLaundryAt?.toIso8601String();
    data['DeliveredToClientAt'] = deliveredToClientAt?.toIso8601String();
    data['AssignedAt'] = assignedAt?.toIso8601String();
    data['CancelledAt'] = cancelledAt?.toIso8601String();
    /*data['PickedFromClientAt'] = this.pickedFromClientAt;
    data['DeliveredToLaundryAt'] = this.deliveredToLaundryAt;
    data['PickedFromLaundryAt'] = this.pickedFromLaundryAt;
    data['DeliveredToClientAt'] = this.deliveredToClientAt;
    data['AssignedAt'] = this.assignedAt;
    data['CancelledAt'] = this.cancelledAt;*/
    data['CancelReason'] = this.cancelReason;
    data['IsCancelled'] = this.isCancelled;
    if (this.deliveryImages != null) {
      data['DeliveryImages'] =
          this.deliveryImages!.map((v) => v.toJson()).toList();
    }
    if (this.receiptImages != null) {
      data['ReceiptImages'] =
          this.receiptImages!.map((v) => v.toJson()).toList();
    }
    data['DistanceKm'] = this.distanceKm;
    data['DeliveryFees'] = this.deliveryFees;
    data['ClientReward'] = this.clientReward;
    if (this.branchFee != null) {
      data['BranchFee'] = this.branchFee!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

/*class Order {
  int? id;
  int? orderNo;
  String? description;
  String? orderDate;
  List<Items>? items;
  int? shoppingCartId;
  int? userId;
  String? user;
  String? userPhoneNumber;
  int? receiptAndDeliveryMethods;
  int? deliveryLocationId;
  String? deliveryLocation;
  String? deliveryTimeFrom;
  String? deliveryTimeTo;
  int? pickupLocationType;
  int? pickupLocationId;
  String? pickupLocation;
  String? pickupTimeFrom;
  String? pickupTimeTo;
  Null? urgentPickupLocationId;
  String? urgentPickupLocation;
  Null? urgentPickupTimeFrom;
  Null? urgentpickupTimeTo;
  Null? regularPickuplocationId;
  String? regularPickuplocation;
  Null? regularPickupTimeFrom;
  Null? regularPickupTimeTo;
  int? paymentMethod;
  int? serviceFees;
  int? valueAddedTax;
  double? deliveryFees;
  int? trackingStatus;
  int? orderStatus;
  double? itemsTotalPrice;
  Null? coupon;
  List<Null>? userCoupons;
  bool? refunded;
  bool? scheduled;
  Null? orderReceiptTime;
  Null? orderExecutionTime;
  List<Null>? deliveryImages;
  List<Null>? receiptImages;
  Null? internalNotes;
  bool? isCancelled;
  Null? cancelledBy;
  Null? cancelledDate;
  Null? shipmentReceivedFromClient;
  String? shipmentArrivedAtLaundry;
  Null? orderCompleted;
  Null? shipmentReceivedFromLaundry;
  Null? shipmentLeftLaundry;
  Null? shipmentDeliveredToClient;
  Null? flashDealId;
  Null? flashDeal;

  Order(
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

  Order.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderNo = json['OrderNo'];
    description = json['Description'];
    orderDate = json['OrderDate'];
    if (json['Items'] != null) {
      items = <Items>[];
      json['Items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    shoppingCartId = json['ShoppingCartId'];
    userId = json['UserId'];
    user = json['User'];
    userPhoneNumber = json['UserPhoneNumber'];
    receiptAndDeliveryMethods = json['ReceiptAndDeliveryMethods'];
    deliveryLocationId = json['DeliveryLocationId'];
    deliveryLocation = json['DeliveryLocation'];
    deliveryTimeFrom = json['DeliveryTimeFrom'];
    deliveryTimeTo = json['DeliveryTimeTo'];
    pickupLocationType = json['PickupLocationType'];
    pickupLocationId = json['PickupLocationId'];
    pickupLocation = json['PickupLocation'];
    pickupTimeFrom = json['PickupTimeFrom'];
    pickupTimeTo = json['PickupTimeTo'];
    urgentPickupLocationId = json['UrgentPickupLocationId'];
    urgentPickupLocation = json['UrgentPickupLocation'];
    urgentPickupTimeFrom = json['UrgentPickupTimeFrom'];
    urgentpickupTimeTo = json['UrgentpickupTimeTo'];
    regularPickuplocationId = json['RegularPickuplocationId'];
    regularPickuplocation = json['RegularPickuplocation'];
    regularPickupTimeFrom = json['RegularPickupTimeFrom'];
    regularPickupTimeTo = json['RegularPickupTimeTo'];
    paymentMethod = json['PaymentMethod'];
    serviceFees = json['ServiceFees'];
    valueAddedTax = json['ValueAddedTax'];
    deliveryFees = json['DeliveryFees'];
    trackingStatus = json['TrackingStatus'];
    orderStatus = json['OrderStatus'];
    itemsTotalPrice = json['ItemsTotalPrice'];
    coupon = json['Coupon'];
    if (json['UserCoupons'] != null) {
      userCoupons = <Null>[];
      json['UserCoupons'].forEach((v) {
        userCoupons!.add(new Null.fromJson(v));
      });
    }
    refunded = json['Refunded'];
    scheduled = json['Scheduled'];
    orderReceiptTime = json['OrderReceiptTime'];
    orderExecutionTime = json['OrderExecutionTime'];
    if (json['DeliveryImages'] != null) {
      deliveryImages = <Null>[];
      json['DeliveryImages'].forEach((v) {
        deliveryImages!.add(new Null.fromJson(v));
      });
    }
    if (json['ReceiptImages'] != null) {
      receiptImages = <Null>[];
      json['ReceiptImages'].forEach((v) {
        receiptImages!.add(new Null.fromJson(v));
      });
    }
    internalNotes = json['InternalNotes'];
    isCancelled = json['IsCancelled'];
    cancelledBy = json['CancelledBy'];
    cancelledDate = json['CancelledDate'];
    shipmentReceivedFromClient = json['ShipmentReceivedFromClient'];
    shipmentArrivedAtLaundry = json['ShipmentArrivedAtLaundry'];
    orderCompleted = json['OrderCompleted'];
    shipmentReceivedFromLaundry = json['ShipmentReceivedFromLaundry'];
    shipmentLeftLaundry = json['ShipmentLeftLaundry'];
    shipmentDeliveredToClient = json['ShipmentDeliveredToClient'];
    flashDealId = json['FlashDealId'];
    flashDeal = json['FlashDeal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderNo'] = this.orderNo;
    data['Description'] = this.description;
    data['OrderDate'] = this.orderDate;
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
    data['DeliveryTimeFrom'] = this.deliveryTimeFrom;
    data['DeliveryTimeTo'] = this.deliveryTimeTo;
    data['PickupLocationType'] = this.pickupLocationType;
    data['PickupLocationId'] = this.pickupLocationId;
    data['PickupLocation'] = this.pickupLocation;
    data['PickupTimeFrom'] = this.pickupTimeFrom;
    data['PickupTimeTo'] = this.pickupTimeTo;
    data['UrgentPickupLocationId'] = this.urgentPickupLocationId;
    data['UrgentPickupLocation'] = this.urgentPickupLocation;
    data['UrgentPickupTimeFrom'] = this.urgentPickupTimeFrom;
    data['UrgentpickupTimeTo'] = this.urgentpickupTimeTo;
    data['RegularPickuplocationId'] = this.regularPickuplocationId;
    data['RegularPickuplocation'] = this.regularPickuplocation;
    data['RegularPickupTimeFrom'] = this.regularPickupTimeFrom;
    data['RegularPickupTimeTo'] = this.regularPickupTimeTo;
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

class Items {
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
  int? price;
  int? servicePrice;
  int? serviceUrgentPrice;
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;

  Items(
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

  Items.fromJson(Map<String, dynamic> json) {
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
    price = json['Price'];
    servicePrice = json['ServicePrice'];
    serviceUrgentPrice = json['ServiceUrgentPrice'];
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

class BranchFee {
  int? id;
  int? deliveryProcessId;
  int? orderNo;
  String? representativeNameAr;
  String? representativeNameEn;
  int? branchId;
  String? branch;
  double? distanceKm;
  double? fee;

  BranchFee(
      {this.id,
        this.deliveryProcessId,
        this.orderNo,
        this.representativeNameAr,
        this.representativeNameEn,
        this.branchId,
        this.branch,
        this.distanceKm,
        this.fee});

  BranchFee.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    deliveryProcessId = json['DeliveryProcessId'];
    orderNo = json['OrderNo'];
    representativeNameAr = json['RepresentativeNameAr'];
    representativeNameEn = json['RepresentativeNameEn'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    distanceKm = json['DistanceKm'];
    fee = json['Fee'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['DeliveryProcessId'] = this.deliveryProcessId;
    data['OrderNo'] = this.orderNo;
    data['RepresentativeNameAr'] = this.representativeNameAr;
    data['RepresentativeNameEn'] = this.representativeNameEn;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['DistanceKm'] = this.distanceKm;
    data['Fee'] = this.fee;
    return data;
  }
}*/
/*class OrderWithDetailsModel {
  int? id;
  int? orderId;
  OrderForDeliveryProcessModel? order;
  int? representativeId;
  String? representativeNameAr;
  String? representativeNameEn;
  int? status;
  DateTime? pickedFromClientAt;
  DateTime? deliveredToLaundryAt;
  DateTime? pickedFromLaundryAt;
  DateTime? deliveredToClientAt;
  DateTime? assignedAt;
  DateTime? cancelledAt;
  String? cancelReason;
  bool? isCancelled;
  List<DeliveryImages>? deliveryImages;
  List<ReceiptImages>? receiptImages;
  double? distanceKm;
  double? deliveryFees;
  int? clientReward;
  String? name;
  String? address;
  List<BranchFee>? branchFee;

  OrderWithDetailsModel({
    this.id,
    this.orderId,
    this.order,
    this.representativeId,
    this.representativeNameAr,
    this.representativeNameEn,
    this.status,
    this.pickedFromClientAt,
    this.deliveredToLaundryAt,
    this.pickedFromLaundryAt,
    this.deliveredToClientAt,
    this.assignedAt,
    this.cancelledAt,
    this.cancelReason,
    this.isCancelled,
    this.deliveryImages,
    this.receiptImages,
    this.distanceKm,
    this.deliveryFees,
    this.clientReward,
    this.name,
    this.address,
    this.branchFee,
  });

  OrderWithDetailsModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order = json['Order'] != null ? OrderForDeliveryProcessModel.fromJson(json['Order']) : null;
    representativeId = json['RepresentativeId'];
    representativeNameAr = json['RepresentativeNameAr'];
    representativeNameEn = json['RepresentativeNameEn'];
    status = json['Status'];
    pickedFromClientAt = json['PickedFromClientAt'] != null
        ? DateTime.tryParse(json['PickedFromClientAt'])
        : null;
    deliveredToLaundryAt = json['DeliveredToLaundryAt'] != null
        ? DateTime.tryParse(json['DeliveredToLaundryAt'])
        : null;
    pickedFromLaundryAt = json['PickedFromLaundryAt'] != null
        ? DateTime.tryParse(json['PickedFromLaundryAt'])
        : null;
    deliveredToClientAt = json['DeliveredToClientAt'] != null
        ? DateTime.tryParse(json['DeliveredToClientAt'])
        : null;
    assignedAt = json['AssignedAt'] != null
        ? DateTime.tryParse(json['AssignedAt'])
        : null;
    cancelledAt = json['CancelledAt'] != null
        ? DateTime.tryParse(json['CancelledAt'])
        : null;
    cancelReason = json['CancelReason'];
    isCancelled = json['IsCancelled'];
    if (json['DeliveryImages'] != null) {
      deliveryImages = <DeliveryImages>[];
      json['DeliveryImages'].forEach((v) {
        deliveryImages!.add(DeliveryImages.fromJson(v));
      });
    }
    if (json['ReceiptImages'] != null) {
      receiptImages = <ReceiptImages>[];
      json['ReceiptImages'].forEach((v) {
        receiptImages!.add(ReceiptImages.fromJson(v));
      });
    }
    distanceKm = (json['DistanceKm'] as num?)?.toDouble();
    deliveryFees = (json['DeliveryFees'] as num?)?.toDouble();
    clientReward = json['ClientReward'];
    name = json['Name'];
    address = json['Address'];
    if (json['BranchFee'] != null) {
      branchFee = <BranchFee>[];
      json['BranchFee'].forEach((v) {
        branchFee!.add(BranchFee.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['Id'] = id;
    data['OrderId'] = orderId;
    data['Order'] = order?.toJson();
    data['RepresentativeId'] = representativeId;
    data['RepresentativeNameAr'] = representativeNameAr;
    data['RepresentativeNameEn'] = representativeNameEn;
    data['Status'] = status;
    data['PickedFromClientAt'] = pickedFromClientAt?.toIso8601String();
    data['DeliveredToLaundryAt'] = deliveredToLaundryAt?.toIso8601String();
    data['PickedFromLaundryAt'] = pickedFromLaundryAt?.toIso8601String();
    data['DeliveredToClientAt'] = deliveredToClientAt?.toIso8601String();
    data['AssignedAt'] = assignedAt?.toIso8601String();
    data['CancelledAt'] = cancelledAt?.toIso8601String();
    data['CancelReason'] = cancelReason;
    data['IsCancelled'] = isCancelled;
    if (deliveryImages != null) {
      data['DeliveryImages'] = deliveryImages!.map((v) => v.toJson()).toList();
    }
    if (receiptImages != null) {
      data['ReceiptImages'] = receiptImages!.map((v) => v.toJson()).toList();
    }
    data['DistanceKm'] = distanceKm;
    data['DeliveryFees'] = deliveryFees;
    data['ClientReward'] = clientReward;
    data['Name'] = name;
    data['Address'] = address;
    if (branchFee != null) {
      data['BranchFee'] = branchFee!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class OrderForDeliveryProcessModel {
  int? id;
  int? orderNo;
  String? description;
  DateTime? orderDate;
  List<OrderItem>? items;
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
  DateTime? urgentPickupTimeTo;
  int? regularPickupLocationId;
  String? regularPickupLocation;
  DateTime? regularPickupTimeFrom;
  DateTime? regularPickupTimeTo;
  int? paymentMethod;
  double? serviceFees;
  double? valueAddedTax;
  double? deliveryFees;
  int? trackingStatus;
  int? orderStatus;
  double? itemsTotalPrice;
  String? coupon;
  List<dynamic>? userCoupons;
  bool? refunded;
  bool? scheduled;
  DateTime? orderReceiptTime;
  DateTime? orderExecutionTime;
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
  int? flashDealId;
  dynamic flashDeal;

  OrderForDeliveryProcessModel({
    this.id,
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
    this.urgentPickupTimeTo,
    this.regularPickupLocationId,
    this.regularPickupLocation,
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
    this.flashDeal,
  });

  OrderForDeliveryProcessModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderNo = json['OrderNo'];
    description = json['Description'];
    orderDate = json['OrderDate'] != null ? DateTime.tryParse(json['OrderDate']) : null;
    if (json['Items'] != null) {
      items = <OrderItem>[];
      json['Items'].forEach((v) => items!.add(OrderItem.fromJson(v)));
    }
    shoppingCartId = json['ShoppingCartId'];
    userId = json['UserId'];
    user = json['User'];
    userPhoneNumber = json['UserPhoneNumber'];
    receiptAndDeliveryMethods = json['ReceiptAndDeliveryMethods'];
    deliveryLocationId = json['DeliveryLocationId'];
    deliveryLocation = json['DeliveryLocation'];
    deliveryTimeFrom = json['DeliveryTimeFrom'] != null ? DateTime.tryParse(json['DeliveryTimeFrom']) : null;
    deliveryTimeTo = json['DeliveryTimeTo'] != null ? DateTime.tryParse(json['DeliveryTimeTo']) : null;
    pickupLocationType = json['PickupLocationType'];
    pickupLocationId = json['PickupLocationId'];
    pickupLocation = json['PickupLocation'];
    pickupTimeFrom = json['PickupTimeFrom'] != null ? DateTime.tryParse(json['PickupTimeFrom']) : null;
    pickupTimeTo = json['PickupTimeTo'] != null ? DateTime.tryParse(json['PickupTimeTo']) : null;
    urgentPickupLocationId = json['UrgentPickupLocationId'];
    urgentPickupLocation = json['UrgentPickupLocation'];
    urgentPickupTimeFrom = json['UrgentPickupTimeFrom'] != null ? DateTime.tryParse(json['UrgentPickupTimeFrom']) : null;
    urgentPickupTimeTo = json['UrgentpickupTimeTo'] != null ? DateTime.tryParse(json['UrgentpickupTimeTo']) : null;
    regularPickupLocationId = json['RegularPickuplocationId'];
    regularPickupLocation = json['RegularPickuplocation'];
    regularPickupTimeFrom = json['RegularPickupTimeFrom'] != null ? DateTime.tryParse(json['RegularPickupTimeFrom']) : null;
    regularPickupTimeTo = json['RegularPickupTimeTo'] != null ? DateTime.tryParse(json['RegularPickupTimeTo']) : null;
    paymentMethod = json['PaymentMethod'];
    serviceFees = (json['ServiceFees'] as num?)?.toDouble();
    valueAddedTax = (json['ValueAddedTax'] as num?)?.toDouble();
    deliveryFees = (json['DeliveryFees'] as num?)?.toDouble();
    trackingStatus = json['TrackingStatus'];
    orderStatus = json['OrderStatus'];
    itemsTotalPrice = (json['ItemsTotalPrice'] as num?)?.toDouble();
    coupon = json['Coupon'];
    userCoupons = json['UserCoupons'] != null ? List<dynamic>.from(json['UserCoupons']) : null;
    refunded = json['Refunded'];
    scheduled = json['Scheduled'];
    orderReceiptTime = json['OrderReceiptTime'] != null ? DateTime.tryParse(json['OrderReceiptTime']) : null;
    orderExecutionTime = json['OrderExecutionTime'] != null ? DateTime.tryParse(json['OrderExecutionTime']) : null;
    if (json['DeliveryImages'] != null) {
      deliveryImages = <DeliveryImages>[];
      json['DeliveryImages'].forEach((v) => deliveryImages!.add(DeliveryImages.fromJson(v)));
    }
    if (json['ReceiptImages'] != null) {
      receiptImages = <ReceiptImages>[];
      json['ReceiptImages'].forEach((v) => receiptImages!.add(ReceiptImages.fromJson(v)));
    }
    internalNotes = json['InternalNotes'];
    isCancelled = json['IsCancelled'];
    cancelledBy = json['CancelledBy'];
    cancelledDate = json['CancelledDate'] != null ? DateTime.tryParse(json['CancelledDate']) : null;
    shipmentReceivedFromClient = json['ShipmentReceivedFromClient'] != null ? DateTime.tryParse(json['ShipmentReceivedFromClient']) : null;
    shipmentArrivedAtLaundry = json['ShipmentArrivedAtLaundry'] != null ? DateTime.tryParse(json['ShipmentArrivedAtLaundry']) : null;
    orderCompleted = json['OrderCompleted'] != null ? DateTime.tryParse(json['OrderCompleted']) : null;
    shipmentReceivedFromLaundry = json['ShipmentReceivedFromLaundry'] != null ? DateTime.tryParse(json['ShipmentReceivedFromLaundry']) : null;
    shipmentLeftLaundry = json['ShipmentLeftLaundry'] != null ? DateTime.tryParse(json['ShipmentLeftLaundry']) : null;
    shipmentDeliveredToClient = json['ShipmentDeliveredToClient'] != null ? DateTime.tryParse(json['ShipmentDeliveredToClient']) : null;
    flashDealId = json['FlashDealId'];
    flashDeal = json['FlashDeal'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['Id'] = id;
    data['OrderNo'] = orderNo;
    data['Description'] = description;
    data['OrderDate'] = orderDate?.toIso8601String();
    if (items != null) data['Items'] = items!.map((v) => v.toJson()).toList();
    data['ShoppingCartId'] = shoppingCartId;
    data['UserId'] = userId;
    data['User'] = user;
    data['UserPhoneNumber'] = userPhoneNumber;
    data['ReceiptAndDeliveryMethods'] = receiptAndDeliveryMethods;
    data['DeliveryLocationId'] = deliveryLocationId;
    data['DeliveryLocation'] = deliveryLocation;
    data['DeliveryTimeFrom'] = deliveryTimeFrom?.toIso8601String();
    data['DeliveryTimeTo'] = deliveryTimeTo?.toIso8601String();
    data['PickupLocationType'] = pickupLocationType;
    data['PickupLocationId'] = pickupLocationId;
    data['PickupLocation'] = pickupLocation;
    data['PickupTimeFrom'] = pickupTimeFrom?.toIso8601String();
    data['PickupTimeTo'] = pickupTimeTo?.toIso8601String();
    data['UrgentPickupLocationId'] = urgentPickupLocationId;
    data['UrgentPickupLocation'] = urgentPickupLocation;
    data['UrgentPickupTimeFrom'] = urgentPickupTimeFrom?.toIso8601String();
    data['UrgentpickupTimeTo'] = urgentPickupTimeTo?.toIso8601String();
    data['RegularPickuplocationId'] = regularPickupLocationId;
    data['RegularPickuplocation'] = regularPickupLocation;
    data['RegularPickupTimeFrom'] = regularPickupTimeFrom?.toIso8601String();
    data['RegularPickupTimeTo'] = regularPickupTimeTo?.toIso8601String();
    data['PaymentMethod'] = paymentMethod;
    data['ServiceFees'] = serviceFees;
    data['ValueAddedTax'] = valueAddedTax;
    data['DeliveryFees'] = deliveryFees;
    data['TrackingStatus'] = trackingStatus;
    data['OrderStatus'] = orderStatus;
    data['ItemsTotalPrice'] = itemsTotalPrice;
    data['Coupon'] = coupon;
    data['Refunded'] = refunded;
    data['Scheduled'] = scheduled;
    data['OrderReceiptTime'] = orderReceiptTime?.toIso8601String();
    data['OrderExecutionTime'] = orderExecutionTime?.toIso8601String();
    if (deliveryImages != null) data['DeliveryImages'] = deliveryImages!.map((v) => v.toJson()).toList();
    if (receiptImages != null) data['ReceiptImages'] = receiptImages!.map((v) => v.toJson()).toList();
    data['InternalNotes'] = internalNotes;
    data['IsCancelled'] = isCancelled;
    data['CancelledBy'] = cancelledBy;
    data['CancelledDate'] = cancelledDate?.toIso8601String();
    data['ShipmentReceivedFromClient'] = shipmentReceivedFromClient?.toIso8601String();
    data['ShipmentArrivedAtLaundry'] = shipmentArrivedAtLaundry?.toIso8601String();
    data['OrderCompleted'] = orderCompleted?.toIso8601String();
    data['ShipmentReceivedFromLaundry'] = shipmentReceivedFromLaundry?.toIso8601String();
    data['ShipmentLeftLaundry'] = shipmentLeftLaundry?.toIso8601String();
    data['ShipmentDeliveredToClient'] = shipmentDeliveredToClient?.toIso8601String();
    data['FlashDealId'] = flashDealId;
    data['FlashDeal'] = flashDeal;
    return data;
  }
}

class OrderItem {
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

  OrderItem({
    this.id,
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
    this.pieceType,
  });

  OrderItem.fromJson(Map<String, dynamic> json) {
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
    servicePrice = (json['ServicePrice'] as num?)?.toDouble();
    serviceUrgentPrice = (json['ServiceUrgentPrice'] as num?)?.toDouble();
    numberOfPieces = json['NumberOfPieces'];
    isUrgent = json['IsUrgent'];
    mainSectionId = json['MainSectionId'];
    mainSection = json['MainSection'];
    pieceTypeId = json['PieceTypeId'];
    pieceType = json['PieceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['Id'] = id;
    data['OrderId'] = orderId;
    data['Order'] = order;
    data['BranchServiceId'] = branchServiceId;
    data['ServiceId'] = serviceId;
    data['Service'] = service;
    data['ServiceImage'] = serviceImage;
    data['CategoryName'] = categoryName;
    data['BranchId'] = branchId;
    data['Branch'] = branch;
    data['Price'] = price;
    data['ServicePrice'] = servicePrice;
    data['ServiceUrgentPrice'] = serviceUrgentPrice;
    data['NumberOfPieces'] = numberOfPieces;
    data['IsUrgent'] = isUrgent;
    data['MainSectionId'] = mainSectionId;
    data['MainSection'] = mainSection;
    data['PieceTypeId'] = pieceTypeId;
    data['PieceType'] = pieceType;
    return data;
  }
}

class DeliveryImages {
  int? id;
  int? orderId;
  int? orderNo;
  String? imageUrl;

  DeliveryImages({this.id, this.orderId, this.orderNo, this.imageUrl});

  DeliveryImages.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    orderNo = json['OrderNo'];
    imageUrl = json['ImageUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['Id'] = id;
    data['OrderId'] = orderId;
    data['OrderNo'] = orderNo;
    data['ImageUrl'] = imageUrl;
    return data;
  }
}

class ReceiptImages {
  int? id;
  int? orderId;
  int? orderNo;
  String? imageUrl;

  ReceiptImages({this.id, this.orderId, this.orderNo, this.imageUrl});

  ReceiptImages.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    orderNo = json['OrderNo'];
    imageUrl = json['ImageUrl'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['Id'] = id;
    data['OrderId'] = orderId;
    data['OrderNo'] = orderNo;
    data['ImageUrl'] = imageUrl;
    return data;
  }
}

class BranchFee {
  int? id;
  int? deliveryProcessId;
  int? orderNo;
  String? representativeNameAr;
  String? representativeNameEn;
  int? branchId;
  String? branch;
  double? distanceKm;
  double? fee;

  BranchFee({
    this.id,
    this.deliveryProcessId,
    this.orderNo,
    this.representativeNameAr,
    this.representativeNameEn,
    this.branchId,
    this.branch,
    this.distanceKm,
    this.fee,
  });

  BranchFee.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    deliveryProcessId = json['DeliveryProcessId'];
    orderNo = json['OrderNo'];
    representativeNameAr = json['RepresentativeNameAr'];
    representativeNameEn = json['RepresentativeNameEn'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    distanceKm = (json['DistanceKm'] as num?)?.toDouble();
    fee = (json['Fee'] as num?)?.toDouble();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['Id'] = id;
    data['DeliveryProcessId'] = deliveryProcessId;
    return data;
  }
}*/