import '../../../delivery_process/data/models/location_model.dart';
import '../../../delivery_process/data/models/order_model.dart';

enum OrderStatus { pending, active, rejected, completed, accepted }

class OrderModel {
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
  int? type;
  int? subscriptionId;
  int? corporateSubscriptionId;
  double? serviceFees;
  double? valueAddedTax;
  double? deliveryFees;
  double? distanceKm;
  int? trackingStatus;
  int? orderStatus;
  double? itemsTotalPrice;
  String? coupon;
  List<UserCoupons>? userCoupons;
  bool? refunded;
  bool? scheduled;
  DateTime? orderReceiptTime;
  DateTime? orderExecutionTime;
  List<DeliveryImages>? deliveryImages;
  List<ReceiptImages>? receiptImages;
  String? internalNotes;

  /// الملاحظة التي اختارها العميل من قائمة "الملاحظات السريعة" أو كتبها بنفسه.
  String? customerNote;

  /// نص الملاحظة السريعة كما أضافها الأدمن.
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
  LocationModel? deliveryLocationObj;
  LocationModel? pickupLocationObj;
  LocationModel? urgentPickupLocationObj;
  LocationModel? regularPickuplocationObj;
  List<dynamic>? clientNotes;

  OrderModel({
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
    this.urgentpickupTimeTo,
    this.regularPickuplocationId,
    this.regularPickuplocation,
    this.regularPickupTimeFrom,
    this.regularPickupTimeTo,
    this.paymentMethod,
    this.type,
    this.subscriptionId,
    this.corporateSubscriptionId,
    this.serviceFees,
    this.valueAddedTax,
    this.deliveryFees,
    this.distanceKm,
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
    this.flashDeal,
    this.deliveryLocationObj,
    this.pickupLocationObj,
    this.urgentPickupLocationObj,
    this.regularPickuplocationObj,
    this.clientNotes,
  });

  OrderModel.fromJson(Map<String, dynamic> json) {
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
    } else if (json['BranchGroups'] != null) {
      items = <OrderItems>[];
      json['BranchGroups'].forEach((group) {
        if (group['Items'] != null) {
          group['Items'].forEach((v) {
            items!.add(new OrderItems.fromJson(v));
          });
        }
      });
    }
    shoppingCartId = json['ShoppingCartId'];
    userId = json['UserId'];
    user = json['User'];
    userPhoneNumber = json['UserPhoneNumber'];
    receiptAndDeliveryMethods = json['ReceiptAndDeliveryMethods'];
    deliveryLocationId = json['DeliveryLocationId'];
    deliveryLocation =
        json['DeliveryLocation'] is String ? json['DeliveryLocation'] : null;
    if (json['DeliveryTimeFrom'] != null) {
      deliveryTimeFrom = DateTime.tryParse(json['DeliveryTimeFrom']);
    }
    // deliveryTimeFrom = json['DeliveryTimeFrom'];
    if (json['DeliveryTimeTo'] != null) {
      deliveryTimeTo = DateTime.tryParse(json['DeliveryTimeTo']);
    }
    // deliveryTimeTo = json['DeliveryTimeTo'];
    /*deliveryTimeFrom = json['DeliveryTimeFrom'];
    deliveryTimeTo = json['DeliveryTimeTo'];*/
    pickupLocationType = json['PickupLocationType'];
    pickupLocationId = json['PickupLocationId'];
    pickupLocation =
        json['PickupLocation'] is String ? json['PickupLocation'] : null;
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
    urgentPickupLocation =
        json['UrgentPickupLocation'] is String
            ? json['UrgentPickupLocation']
            : null;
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
    regularPickuplocation =
        json['RegularPickuplocation'] is String
            ? json['RegularPickuplocation']
            : null;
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
    type = json['Type'];
    subscriptionId = json['SubscriptionId'];
    corporateSubscriptionId = json['CorporateSubscriptionId'];
    serviceFees = (json['ServiceFees'] as num?)?.toDouble();
    valueAddedTax = (json['ValueAddedTax'] as num?)?.toDouble();
    deliveryFees = (json['DeliveryFees'] as num?)?.toDouble();
    distanceKm = (json['DistanceKm'] as num?)?.toDouble();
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
    // orderReceiptTime = json['OrderReceiptTime'];
    if (json['OrderReceiptTime'] != null) {
      orderReceiptTime = DateTime.tryParse(json['OrderReceiptTime']);
    }
    // orderExecutionTime = json['OrderExecutionTime'];
    if (json['OrderExecutionTime'] != null) {
      orderExecutionTime = DateTime.tryParse(json['OrderExecutionTime']);
    }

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
      shipmentReceivedFromClient = DateTime.tryParse(
        json['ShipmentReceivedFromClient'],
      );
    }
    // cancelledDate = json['CancelledDate'];
    // shipmentReceivedFromClient = json['ShipmentReceivedFromClient'];
    if (json['ShipmentArrivedAtLaundry'] != null) {
      shipmentArrivedAtLaundry = DateTime.tryParse(
        json['ShipmentArrivedAtLaundry'],
      );
    }
    if (json['OrderCompleted'] != null) {
      orderCompleted = DateTime.tryParse(json['OrderCompleted']);
    }
    // shipmentArrivedAtLaundry = json['ShipmentArrivedAtLaundry'];
    // orderCompleted = json['OrderCompleted'];
    if (json['ShipmentReceivedFromLaundry'] != null) {
      shipmentReceivedFromLaundry = DateTime.tryParse(
        json['ShipmentReceivedFromLaundry'],
      );
    }
    // shipmentReceivedFromLaundry = json['ShipmentReceivedFromLaundry'];
    if (json['ShipmentLeftLaundry'] != null) {
      shipmentLeftLaundry = DateTime.tryParse(json['ShipmentLeftLaundry']);
    }
    if (json['ShipmentDeliveredToClient'] != null) {
      shipmentDeliveredToClient = DateTime.tryParse(
        json['ShipmentDeliveredToClient'],
      );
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
    // Parse location objects (new API returns objects, old API returns strings)
    if (json['DeliveryLocation'] is Map<String, dynamic>) {
      deliveryLocationObj = LocationModel.fromJson(json['DeliveryLocation']);
      deliveryLocation = deliveryLocationObj?.displayName;
    } else {
      deliveryLocationObj = _locationFromFlatJson(
        id: deliveryLocationId,
        name: deliveryLocation,
        latitude: json['DeliveryLocationLatitude'],
        longitude: json['DeliveryLocationLongitude'],
      );
    }
    if (json['PickupLocation'] is Map<String, dynamic>) {
      pickupLocationObj = LocationModel.fromJson(json['PickupLocation']);
      pickupLocation = pickupLocationObj?.displayName;
    } else {
      pickupLocationObj = _locationFromFlatJson(
        id: pickupLocationId,
        name: pickupLocation,
        latitude: json['PickupLocationLatitude'],
        longitude: json['PickupLocationLongitude'],
        fallbackLatitude:
            pickupLocationId != null && pickupLocationId == deliveryLocationId
                ? json['DeliveryLocationLatitude']
                : null,
        fallbackLongitude:
            pickupLocationId != null && pickupLocationId == deliveryLocationId
                ? json['DeliveryLocationLongitude']
                : null,
      );
    }
    if (json['UrgentPickupLocation'] is Map<String, dynamic>) {
      urgentPickupLocationObj = LocationModel.fromJson(
        json['UrgentPickupLocation'],
      );
      urgentPickupLocation = urgentPickupLocationObj?.displayName;
    } else {
      urgentPickupLocationObj = _locationFromFlatJson(
        id: urgentPickupLocationId,
        name: urgentPickupLocation,
        latitude: json['UrgentPickupLocationLatitude'],
        longitude: json['UrgentPickupLocationLongitude'],
        fallbackLatitude:
            urgentPickupLocationId != null &&
                    urgentPickupLocationId == deliveryLocationId
                ? json['DeliveryLocationLatitude']
                : null,
        fallbackLongitude:
            urgentPickupLocationId != null &&
                    urgentPickupLocationId == deliveryLocationId
                ? json['DeliveryLocationLongitude']
                : null,
      );
    }
    if (json['RegularPickuplocation'] is Map<String, dynamic>) {
      regularPickuplocationObj = LocationModel.fromJson(
        json['RegularPickuplocation'],
      );
      regularPickuplocation = regularPickuplocationObj?.displayName;
    } else {
      regularPickuplocationObj = _locationFromFlatJson(
        id: regularPickuplocationId,
        name: regularPickuplocation,
        latitude: json['RegularPickuplocationLatitude'],
        longitude: json['RegularPickuplocationLongitude'],
        fallbackLatitude:
            regularPickuplocationId != null &&
                    regularPickuplocationId == deliveryLocationId
                ? json['DeliveryLocationLatitude']
                : null,
        fallbackLongitude:
            regularPickuplocationId != null &&
                    regularPickuplocationId == deliveryLocationId
                ? json['DeliveryLocationLongitude']
                : null,
      );
    }
    if (json['ClientNotes'] != null) {
      clientNotes = json['ClientNotes'];
    }
  }

  LocationModel? _locationFromFlatJson({
    required int? id,
    required String? name,
    required dynamic latitude,
    required dynamic longitude,
    dynamic fallbackLatitude,
    dynamic fallbackLongitude,
  }) {
    final lat = (latitude ?? fallbackLatitude as num?)?.toDouble();
    final lng = (longitude ?? fallbackLongitude as num?)?.toDouble();

    if ((name == null || name.isEmpty) && lat == null && lng == null) {
      return null;
    }

    return LocationModel(
      id: id,
      name: name,
      residenceAddress: name,
      latitude: lat,
      longitude: lng,
    );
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
    //  data['DeliveryTimeFrom'] = this.deliveryTimeFrom;
    data['DeliveryTimeTo'] = this.deliveryTimeTo?.toIso8601String();
    // data['DeliveryTimeTo'] = this.deliveryTimeTo;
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
    // data['UrgentPickupTimeFrom'] = this.urgentPickupTimeFrom;
    data['UrgentpickupTimeTo'] = this.urgentpickupTimeTo?.toIso8601String();
    // data['UrgentpickupTimeTo'] = this.urgentpickupTimeTo;
    data['RegularPickuplocationId'] = this.regularPickuplocationId;
    data['RegularPickuplocation'] = this.regularPickuplocation;
    data['RegularPickupTimeFrom'] =
        this.regularPickupTimeFrom?.toIso8601String();
    // data['RegularPickupTimeFrom'] = this.regularPickupTimeFrom;
    data['RegularPickupTimeTo'] = this.regularPickupTimeTo?.toIso8601String();
    //  data['RegularPickupTimeTo'] = this.regularPickupTimeTo;
    data['PaymentMethod'] = this.paymentMethod;
    data['Type'] = this.type;
    data['SubscriptionId'] = this.subscriptionId;
    data['CorporateSubscriptionId'] = this.corporateSubscriptionId;
    data['ServiceFees'] = this.serviceFees;
    data['ValueAddedTax'] = this.valueAddedTax;
    data['DeliveryFees'] = this.deliveryFees;
    data['DistanceKm'] = this.distanceKm;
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
    data['CancelledDate'] = this.cancelledDate?.toIso8601String();
    // data['CancelledDate'] = this.cancelledDate;
    data['ShipmentReceivedFromClient'] =
        this.shipmentReceivedFromClient?.toIso8601String();
    // data['ShipmentReceivedFromClient'] = this.shipmentReceivedFromClient;
    data['ShipmentArrivedAtLaundry'] =
        this.shipmentArrivedAtLaundry?.toIso8601String();
    // data['ShipmentArrivedAtLaundry'] = this.shipmentArrivedAtLaundry;
    data['OrderCompleted'] = this.orderCompleted?.toIso8601String();
    // data['OrderCompleted'] = this.orderCompleted;
    data['ShipmentReceivedFromLaundry'] =
        this.shipmentReceivedFromLaundry?.toIso8601String();
    // data['ShipmentReceivedFromLaundry'] = this.shipmentReceivedFromLaundry;
    data['ShipmentLeftLaundry'] = this.shipmentLeftLaundry?.toIso8601String();
    // data['ShipmentLeftLaundry'] = this.shipmentLeftLaundry;
    data['ShipmentDeliveredToClient'] =
        this.shipmentDeliveredToClient?.toIso8601String();
    //  data['ShipmentDeliveredToClient'] = this.shipmentDeliveredToClient;
    data['FlashDealId'] = this.flashDealId;
    data['FlashDeal'] = this.flashDeal;
    if (this.deliveryLocationObj != null) {
      data['DeliveryLocation'] = this.deliveryLocationObj!.toJson();
    }
    if (this.pickupLocationObj != null) {
      data['PickupLocation'] = this.pickupLocationObj!.toJson();
    }
    if (this.urgentPickupLocationObj != null) {
      data['UrgentPickupLocation'] = this.urgentPickupLocationObj!.toJson();
    }
    if (this.regularPickuplocationObj != null) {
      data['RegularPickuplocation'] = this.regularPickuplocationObj!.toJson();
    }
    if (this.clientNotes != null) {
      data['ClientNotes'] = this.clientNotes;
    }
    return data;
  }
}

class OrderItems {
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
  double? branchLongitude;
  double? branchLatitude;
  double? price;
  double? servicePrice;
  double? serviceUrgentPrice;
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;

  OrderItems({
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
    this.branchLongitude,
    this.branchLatitude,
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

  OrderItems.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order = json['Order'];
    branchServiceId = json['BranchServiceId'];
    serviceId = json['ServiceId'];
    service = json['Service'];
    serviceImage = json['ServiceImage'];
    categoryName = json['CategoryName'];
    branchId = json['BranchId'];
    branch = json['Branch'] ?? json['BranchName'];
    branchLongitude = (json['BranchLongitude'] as num?)?.toDouble();
    branchLatitude = (json['BranchLatitude'] as num?)?.toDouble();
    price = (json['Price'] as num?)?.toDouble();
    servicePrice = (json['ServicePrice'] as num?)?.toDouble();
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
    data['BranchLongitude'] = this.branchLongitude;
    data['BranchLatitude'] = this.branchLatitude;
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

class UserCoupons {
  int? id;
  String? title;
  int? couponType;
  int? laundryId;
  String? laundry;
  int? serviceId;
  String? service;
  int? categoryId;
  String? category;
  int? pieceTypeId;
  String? pieceType;
  int? regionId;
  String? region;
  int? userId;
  String? user;
  List<CouponBranches>? couponBranches;
  String? code;
  DateTime? startDate;
  DateTime? endDate;
  int? usageLimitPerUser;
  int? discountType;
  double? discountValue;
  double? minPrice;
  bool? appSponsor;
  int? sponsorLaundryId;
  String? sponsorLaundry;
  int? sponsorBranchId;
  String? sponsorBranch;
  List<UserCouponModel>? userCoupons;
  bool? isNotActive;
  bool? isUsed;

  UserCoupons({
    this.id,
    this.title,
    this.couponType,
    this.laundryId,
    this.laundry,
    this.serviceId,
    this.service,
    this.categoryId,
    this.category,
    this.pieceTypeId,
    this.pieceType,
    this.regionId,
    this.region,
    this.userId,
    this.user,
    this.couponBranches,
    this.code,
    this.startDate,
    this.endDate,
    this.usageLimitPerUser,
    this.discountType,
    this.discountValue,
    this.minPrice,
    this.appSponsor,
    this.sponsorLaundryId,
    this.sponsorLaundry,
    this.sponsorBranchId,
    this.sponsorBranch,
    this.userCoupons,
    this.isNotActive,
    this.isUsed,
  });

  UserCoupons.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    title = json['Title'];
    couponType = json['CouponType'];
    laundryId = json['LaundryId'];
    laundry = json['Laundry'];
    serviceId = json['ServiceId'];
    service = json['Service'];
    categoryId = json['CategoryId'];
    category = json['Category'];
    pieceTypeId = json['PieceTypeId'];
    pieceType = json['PieceType'];
    regionId = json['RegionId'];
    region = json['Region'];
    userId = json['UserId'];
    user = json['User'];
    if (json['CouponBranches'] != null) {
      couponBranches = <CouponBranches>[];
      json['CouponBranches'].forEach((v) {
        couponBranches!.add(new CouponBranches.fromJson(v));
      });
    }
    code = json['Code'];
    if (json['StartDate'] != null) {
      startDate = DateTime.tryParse(json['StartDate']);
    }
    // startDate = json['StartDate'];
    if (json['EndDate'] != null) {
      endDate = DateTime.tryParse(json['EndDate']);
    }
    /*startDate = json['StartDate'];
    endDate = json['EndDate'];*/
    usageLimitPerUser = json['UsageLimitPerUser'];
    discountType = json['DiscountType'];
    discountValue = (json['DiscountValue'] as num?)?.toDouble();
    minPrice = (json['MinPrice'] as num?)?.toDouble();
    /* discountValue = json['DiscountValue'];
    minPrice = json['MinPrice'];*/
    appSponsor = json['AppSponsor'];
    sponsorLaundryId = json['SponsorLaundryId'];
    sponsorLaundry = json['SponsorLaundry'];
    sponsorBranchId = json['SponsorBranchId'];
    sponsorBranch = json['SponsorBranch'];
    if (json['UserCoupons'] != null) {
      userCoupons = <UserCouponModel>[];
      json['UserCoupons'].forEach((v) {
        userCoupons!.add(new UserCouponModel.fromJson(v));
      });
    }
    isNotActive = json['IsNotActive'];
    isUsed = json['IsUsed'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Title'] = this.title;
    data['CouponType'] = this.couponType;
    data['LaundryId'] = this.laundryId;
    data['Laundry'] = this.laundry;
    data['ServiceId'] = this.serviceId;
    data['Service'] = this.service;
    data['CategoryId'] = this.categoryId;
    data['Category'] = this.category;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    data['RegionId'] = this.regionId;
    data['Region'] = this.region;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    if (this.couponBranches != null) {
      data['CouponBranches'] =
          this.couponBranches!.map((v) => v.toJson()).toList();
    }
    data['Code'] = this.code;
    data['StartDate'] = this.startDate?.toIso8601String();
    // data['StartDate'] = this.startDate;
    data['EndDate'] = this.endDate?.toIso8601String();
    // data['EndDate'] = this.endDate;
    data['UsageLimitPerUser'] = this.usageLimitPerUser;
    data['DiscountType'] = this.discountType;
    data['DiscountValue'] = this.discountValue;
    data['MinPrice'] = this.minPrice;
    data['AppSponsor'] = this.appSponsor;
    data['SponsorLaundryId'] = this.sponsorLaundryId;
    data['SponsorLaundry'] = this.sponsorLaundry;
    data['SponsorBranchId'] = this.sponsorBranchId;
    data['SponsorBranch'] = this.sponsorBranch;
    if (this.userCoupons != null) {
      data['UserCoupons'] = this.userCoupons!.map((v) => v.toJson()).toList();
    }
    data['IsNotActive'] = this.isNotActive;
    data['IsUsed'] = this.isUsed;
    return data;
  }
}

class CouponBranches {
  int? id;
  int? branchId;
  String? branch;
  int? couponId;
  String? coupon;

  CouponBranches({
    this.id,
    this.branchId,
    this.branch,
    this.couponId,
    this.coupon,
  });

  CouponBranches.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    couponId = json['CouponId'];
    coupon = json['Coupon'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['CouponId'] = this.couponId;
    data['Coupon'] = this.coupon;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderId'] = this.orderId;
    data['OrderNo'] = this.orderNo;
    data['ImageUrl'] = this.imageUrl;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['OrderId'] = orderId;
    data['OrderNo'] = orderNo;
    data['ImageUrl'] = imageUrl;
    return data;
  }
}

/*enum OrderStatus {
  pending,
  active,
  rejected,
  completed,
  accepted,
}

class OrderModel {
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

  /// الملاحظة التي اختارها العميل من قائمة "الملاحظات السريعة" أو كتبها بنفسه.
  String? customerNote;

  /// نص الملاحظة السريعة كما أضافها الأدمن.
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
  OrderModel(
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
        this.shipmentDeliveredToClient});

  OrderModel.fromJson(Map<String, dynamic> json) {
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
    // shipmentLeftLaundry = json['ShipmentLeftLaundry'];
    // shipmentDeliveredToClient = json['ShipmentDeliveredToClient'];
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
    data['CustomerNote'] = this.customerNote;
    data['QuickNote'] = this.quickNote;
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
    // data['ShipmentDeliveredToClient'] = this.shipmentDeliveredToClient;
    return data;
  }
}

class OrderItems {
  int? id;
  int? orderId;
  int? order;
  int? branchServiceId;
  int? serviceId;
  String? service;
  String? serviceImage;
  String? categoryName;
  String? branch;
  double? price;
  double? servicePrice;
  double? serviceUrgentPrice;
  /*int? price;
  int? servicePrice;
  int? serviceUrgentPrice;*/
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;

  OrderItems(
      {this.id,
        this.orderId,
        this.order,
        this.branchServiceId,
        this.serviceId,
        this.service,
        this.serviceImage,
        this.categoryName,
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

  OrderItems.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order = json['Order'];
    branchServiceId = json['BranchServiceId'];
    serviceId = json['ServiceId'];
    service = json['Service'];
    serviceImage = json['ServiceImage'];
    categoryName = json['CategoryName'];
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

class UserCoupons {
  int? id;
  String? title;
  int? couponType;
  int? laundryId;
  String? laundry;
  int? serviceId;
  String? service;
  int? categoryId;
  String? category;
  int? pieceTypeId;
  String? pieceType;
  int? regionId;
  String? region;
  int? userId;
  String? user;
  List<CouponBranches>? couponBranches;
  String? code;
  DateTime? startDate;
  DateTime? endDate;
  int? usageLimitPerUser;
  int? discountType;
  double? discountValue;
  double? minPrice;
  bool? appSponsor;
  int? sponsorLaundryId;
  String? sponsorLaundry;
  int? sponsorBranchId;
  String? sponsorBranch;
  List<UserCouponModel>? userCoupons;
  bool? isNotActive;

  UserCoupons(
      {this.id,
        this.title,
        this.couponType,
        this.laundryId,
        this.laundry,
        this.serviceId,
        this.service,
        this.categoryId,
        this.category,
        this.pieceTypeId,
        this.pieceType,
        this.regionId,
        this.region,
        this.userId,
        this.user,
        this.couponBranches,
        this.code,
        this.startDate,
        this.endDate,
        this.usageLimitPerUser,
        this.discountType,
        this.discountValue,
        this.minPrice,
        this.appSponsor,
        this.sponsorLaundryId,
        this.sponsorLaundry,
        this.sponsorBranchId,
        this.sponsorBranch,
        this.userCoupons,
        this.isNotActive});

  UserCoupons.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    title = json['Title'];
    couponType = json['CouponType'];
    laundryId = json['LaundryId'];
    laundry = json['Laundry'];
    serviceId = json['ServiceId'];
    service = json['Service'];
    categoryId = json['CategoryId'];
    category = json['Category'];
    pieceTypeId = json['PieceTypeId'];
    pieceType = json['PieceType'];
    regionId = json['RegionId'];
    region = json['Region'];
    userId = json['UserId'];
    user = json['User'];
    if (json['CouponBranches'] != null) {
      couponBranches = <CouponBranches>[];
      json['CouponBranches'].forEach((v) {
        couponBranches!.add(new CouponBranches.fromJson(v));
      });
    }
    code = json['Code'];
    if (json['StartDate'] != null) {
      startDate = DateTime.tryParse(json['StartDate']);
    }
    // startDate = json['StartDate'];
    if (json['EndDate'] != null) {
      endDate = DateTime.tryParse(json['EndDate']);
    }
    // endDate = json['EndDate'];
    usageLimitPerUser = json['UsageLimitPerUser'];
    discountType = json['DiscountType'];
    discountValue =(json['DiscountValue'] as num?)?.toDouble();
    minPrice = (json['MinPrice'] as num?)?.toDouble();
    /*discountValue = json['DiscountValue'];
    minPrice = json['MinPrice'];*/
    appSponsor = json['AppSponsor'];
    sponsorLaundryId = json['SponsorLaundryId'];
    sponsorLaundry = json['SponsorLaundry'];
    sponsorBranchId = json['SponsorBranchId'];
    sponsorBranch = json['SponsorBranch'];
    if (json['UserCoupons'] != null) {
      userCoupons = <UserCouponModel>[];
      json['UserCoupons'].forEach((v) {
        userCoupons!.add(new UserCouponModel.fromJson(v));
      });
    }
    isNotActive = json['IsNotActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Title'] = this.title;
    data['CouponType'] = this.couponType;
    data['LaundryId'] = this.laundryId;
    data['Laundry'] = this.laundry;
    data['ServiceId'] = this.serviceId;
    data['Service'] = this.service;
    data['CategoryId'] = this.categoryId;
    data['Category'] = this.category;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    data['RegionId'] = this.regionId;
    data['Region'] = this.region;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    if (this.couponBranches != null) {
      data['CouponBranches'] =
          this.couponBranches!.map((v) => v.toJson()).toList();
    }
    data['Code'] = this.code;
    data['StartDate'] = this.startDate;
    data['EndDate'] = this.endDate;
    data['UsageLimitPerUser'] = this.usageLimitPerUser;
    data['DiscountType'] = this.discountType;
    data['DiscountValue'] = this.discountValue;
    data['MinPrice'] = this.minPrice;
    data['AppSponsor'] = this.appSponsor;
    data['SponsorLaundryId'] = this.sponsorLaundryId;
    data['SponsorLaundry'] = this.sponsorLaundry;
    data['SponsorBranchId'] = this.sponsorBranchId;
    data['SponsorBranch'] = this.sponsorBranch;
    if (this.userCoupons != null) {
      data['UserCoupons'] = this.userCoupons!.map((v) => v.toJson()).toList();
    }
    data['IsNotActive'] = this.isNotActive;
    return data;
  }
}

class CouponBranches {
  int? id;
  int? branchId;
  String? branch;
  int? couponId;
  String? coupon;

  CouponBranches(
      {this.id, this.branchId, this.branch, this.couponId, this.coupon});

  CouponBranches.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    couponId = json['CouponId'];
    coupon = json['Coupon'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['CouponId'] = this.couponId;
    data['Coupon'] = this.coupon;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderId'] = this.orderId;
    data['OrderNo'] = this.orderNo;
    data['ImageUrl'] = this.imageUrl;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['OrderId'] = orderId;
    data['OrderNo'] = orderNo;
    data['ImageUrl'] = imageUrl;
    return data;
  }
}*/
/*class OrderModel {
  int? id;
  int? orderNo;
  String? description;
  DateTime? orderDate;
  // String? orderDate;
  List<OrderItems>? items;
  int? shoppingCartId;
  int? userId;
  String? user;
  String? userPhoneNumber;
  int? receiptAndDeliveryMethods;
  int? deliveryLocationId;
  String? deliveryLocation;
  String? deliveryTimeFrom;
  String? deliveryTimeTo;
  /*DeliveryTimeFrom? deliveryTimeFrom;
  DeliveryTimeFrom? deliveryTimeTo;*/
  int? pickupLocationType;
  int? pickupLocationId;
  String? pickupLocation;
  String? pickupTimeFrom;
  String? pickupTimeTo;
  /*DeliveryTimeFrom? pickupTimeFrom;
  DeliveryTimeFrom? pickupTimeTo;*/
  int? urgentPickupLocationId;
  String? urgentPickupLocation;
  String? urgentPickupTimeFrom;
  String? urgentpickupTimeTo;
  /*DeliveryTimeFrom? urgentPickupTimeFrom;
  DeliveryTimeFrom? urgentpickupTimeTo;*/
  int? regularPickuplocationId;
  String? regularPickuplocation;
  String? regularPickupTimeFrom;
  String? regularPickupTimeTo;
  /*DeliveryTimeFrom? regularPickupTimeFrom;
  DeliveryTimeFrom? regularPickupTimeTo;*/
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

  OrderModel(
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
        this.internalNotes});

  OrderModel.fromJson(Map<String, dynamic> json) {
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

    /*deliveryTimeFrom = json['DeliveryTimeFrom'] ;
    deliveryTimeTo = json['DeliveryTimeTo'];*/

    /*deliveryTimeFrom = json['DeliveryTimeFrom'] ;
    deliveryTimeTo = json['DeliveryTimeTo'];*/
    /*deliveryTimeFrom = json['DeliveryTimeFrom'] != null
        ? new DeliveryTimeFrom.fromJson(json['DeliveryTimeFrom'])
        : null;
    deliveryTimeTo = json['DeliveryTimeTo'] != null
        ? new DeliveryTimeFrom.fromJson(json['DeliveryTimeTo'])
        : null;*/

    pickupLocationType = json['PickupLocationType'];
    pickupLocationId = json['PickupLocationId'];
    pickupLocation = json['PickupLocation'];

    urgentPickupLocationId = json['UrgentPickupLocationId'];
    urgentPickupLocation = json['UrgentPickupLocation'];

    /*urgentPickupTimeFrom = json['UrgentPickupTimeFrom'] != null
        ? new DeliveryTimeFrom.fromJson(json['UrgentPickupTimeFrom'])
        : null;*/

    /* urgentpickupTimeTo = json['UrgentpickupTimeTo'] != null
        ? new DeliveryTimeFrom.fromJson(json['UrgentpickupTimeTo'])
        : null;*/
    regularPickuplocationId = json['RegularPickuplocationId'];
    regularPickuplocation = json['RegularPickuplocation'];
    regularPickupTimeFrom = json['RegularPickupTimeFrom'] ;
    regularPickupTimeTo = json['RegularPickupTimeTo'] ;
    deliveryTimeFrom = json['DeliveryTimeFrom'] ;
    deliveryTimeTo = json['DeliveryTimeTo'] ;
    pickupTimeFrom = json['PickupTimeFrom'] ;
    pickupTimeTo = json['PickupTimeTo'] ;
    urgentPickupTimeFrom = json['UrgentPickupTimeFrom'] ;
    urgentpickupTimeTo = json['UrgentpickupTimeTo'] ;
    /*regularPickupTimeFrom = json['RegularPickupTimeFrom'] != null
        ? new DeliveryTimeFrom.fromJson(json['RegularPickupTimeFrom'])
        : null;
    regularPickupTimeTo = json['RegularPickupTimeTo'] != null
        ? new DeliveryTimeFrom.fromJson(json['RegularPickupTimeTo'])
        : null;*/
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
    customerNote = json['CustomerNote'];
    quickNote = json['QuickNote'];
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
    data['UrgentPickupTimeFrom'] = this.urgentPickupTimeFrom;
    data['UrgentpickupTimeTo'] = this.urgentpickupTimeTo;
    data['RegularPickupTimeFrom'] = this.regularPickupTimeFrom;
    data['RegularPickupTimeTo'] = this.regularPickupTimeTo;
    data['PickupTimeFrom'] = this.pickupTimeFrom;
    data['PickupTimeTo'] = this.pickupTimeTo;
    data['DeliveryTimeFrom'] = this.deliveryTimeFrom;
    /*if (this.deliveryTimeFrom != null) {
      data['DeliveryTimeFrom'] = this.deliveryTimeFrom!.toJson();
    }*/
    data['DeliveryTimeTo'] = this.deliveryTimeTo;
    /*if (this.deliveryTimeTo != null) {
      data['DeliveryTimeTo'] = this.deliveryTimeTo!.toJson();
    }*/
    data['PickupLocationType'] = this.pickupLocationType;
    data['PickupLocationId'] = this.pickupLocationId;
    data['PickupLocation'] = this.pickupLocation;
    /*if (this.pickupTimeTo != null) {
      data['PickupTimeTo'] = this.pickupTimeTo!.toJson();
    }*/
    data['UrgentPickupLocationId'] = this.urgentPickupLocationId;
    data['UrgentPickupLocation'] = this.urgentPickupLocation;
    /*if (this.urgentPickupTimeFrom != null) {
      data['UrgentPickupTimeFrom'] = this.urgentPickupTimeFrom!.toJson();
    }*/
    // data['UrgentpickupTimeTo'] = this.urgentpickupTimeTo;
    /*if (this.urgentpickupTimeTo != null) {
      data['UrgentpickupTimeTo'] = this.urgentpickupTimeTo!.toJson();
    }*/
    data['RegularPickuplocationId'] = this.regularPickuplocationId;
    data['RegularPickuplocation'] = this.regularPickuplocation;
    /*data['RegularPickupTimeFrom'] = this.regularPickupTimeFrom;
    data['RegularPickupTimeTo'] = this.regularPickupTimeTo;*/
    /*if (this.regularPickupTimeFrom != null) {
      data['RegularPickupTimeFrom'] = this.regularPickupTimeFrom!.toJson();
    }
    if (this.regularPickupTimeTo != null) {
      data['RegularPickupTimeTo'] = this.regularPickupTimeTo!.toJson();
    }*/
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
    return data;
  }
}
class OrderItems {
  int? id;
  int? orderId;
  int? order;
  int? branchServiceId;
  int? serviceId;
  String? service;
  String? serviceImage;
  String? categoryName;
  String? branch;
  double? price;
  double? servicePrice;
  double? serviceUrgentPrice;
  /*int? price;
  int? servicePrice;
  int? serviceUrgentPrice;*/
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;

  OrderItems(
      {this.id,
        this.orderId,
        this.order,
        this.branchServiceId,
        this.serviceId,
        this.service,
        this.serviceImage,
        this.categoryName,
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

  OrderItems.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order = json['Order'];
    branchServiceId = json['BranchServiceId'];
    serviceId = json['ServiceId'];
    service = json['Service'];
    serviceImage = json['ServiceImage'];
    categoryName = json['CategoryName'];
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
class DeliveryTimeFrom {
  int? ticks;

  DeliveryTimeFrom({this.ticks});

  DeliveryTimeFrom.fromJson(Map<String, dynamic> json) {
    ticks = json['Ticks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Ticks'] = this.ticks;
    return data;
  }
}
class UserCoupons {
  int? id;
  String? title;
  int? couponType;
  int? laundryId;
  String? laundry;
  int? serviceId;
  String? service;
  int? categoryId;
  String? category;
  int? pieceTypeId;
  String? pieceType;
  int? regionId;
  String? region;
  int? userId;
  String? user;
  List<CouponBranches>? couponBranches;
  String? code;
  DateTime? startDate;
  // String? startDate;
  DateTime? endDate;
  // String? endDate;
  int? usageLimitPerUser;
  int? discountType;
  double? discountValue;
  double? minPrice;
  bool? appSponsor;
  int? sponsorLaundryId;
  String? sponsorLaundry;
  int? sponsorBranchId;
  String? sponsorBranch;
  List<UserCouponModel>? userCoupons;
  bool? isNotActive;

  UserCoupons(
      {this.id,
        this.title,
        this.couponType,
        this.laundryId,
        this.laundry,
        this.serviceId,
        this.service,
        this.categoryId,
        this.category,
        this.pieceTypeId,
        this.pieceType,
        this.regionId,
        this.region,
        this.userId,
        this.user,
        this.couponBranches,
        this.code,
        this.startDate,
        this.endDate,
        this.usageLimitPerUser,
        this.discountType,
        this.discountValue,
        this.minPrice,
        this.appSponsor,
        this.sponsorLaundryId,
        this.sponsorLaundry,
        this.sponsorBranchId,
        this.sponsorBranch,
        this.userCoupons,
        this.isNotActive});

  UserCoupons.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    title = json['Title'];
    couponType = json['CouponType'];
    laundryId = json['LaundryId'];
    laundry = json['Laundry'];
    serviceId = json['ServiceId'];
    service = json['Service'];
    categoryId = json['CategoryId'];
    category = json['Category'];
    pieceTypeId = json['PieceTypeId'];
    pieceType = json['PieceType'];
    regionId = json['RegionId'];
    region = json['Region'];
    userId = json['UserId'];
    user = json['User'];
    if (json['CouponBranches'] != null) {
      couponBranches = <CouponBranches>[];
      json['CouponBranches'].forEach((v) {
        couponBranches!.add(new CouponBranches.fromJson(v));
      });
    }
    code = json['Code'];
    if (json['StartDate'] != null) {
      startDate = DateTime.tryParse(json['StartDate']);
    }
    /*startDate = json['StartDate'];*/
    if (json['EndDate'] != null) {
      endDate = DateTime.tryParse(json['EndDate']);
    }
    // endDate = json['EndDate'];
    usageLimitPerUser = json['UsageLimitPerUser'];
    discountType = json['DiscountType'];
    discountValue = (json['DiscountValue'] as num?)?.toDouble();
    minPrice =(json['MinPrice'] as num?)?.toDouble();
    /*discountValue = json['DiscountValue'];
    minPrice = json['MinPrice'];*/
    appSponsor = json['AppSponsor'];
    sponsorLaundryId = json['SponsorLaundryId'];
    sponsorLaundry = json['SponsorLaundry'];
    sponsorBranchId = json['SponsorBranchId'];
    sponsorBranch = json['SponsorBranch'];
    if (json['UserCoupons'] != null) {
      userCoupons = <UserCouponModel>[];
      json['UserCoupons'].forEach((v) {
        userCoupons!.add(new UserCouponModel.fromJson(v));
      });
    }
    isNotActive = json['IsNotActive'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Title'] = this.title;
    data['CouponType'] = this.couponType;
    data['LaundryId'] = this.laundryId;
    data['Laundry'] = this.laundry;
    data['ServiceId'] = this.serviceId;
    data['Service'] = this.service;
    data['CategoryId'] = this.categoryId;
    data['Category'] = this.category;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    data['RegionId'] = this.regionId;
    data['Region'] = this.region;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    if (this.couponBranches != null) {
      data['CouponBranches'] =
          this.couponBranches!.map((v) => v.toJson()).toList();
    }
    data['Code'] = this.code;
    data['StartDate'] = this.startDate?.toIso8601String();
    // data['StartDate'] = this.startDate;
    data['EndDate'] = this.endDate?.toIso8601String();
    data['UsageLimitPerUser'] = this.usageLimitPerUser;
    data['DiscountType'] = this.discountType;
    data['DiscountValue'] = this.discountValue;
    data['MinPrice'] = this.minPrice;
    data['AppSponsor'] = this.appSponsor;
    data['SponsorLaundryId'] = this.sponsorLaundryId;
    data['SponsorLaundry'] = this.sponsorLaundry;
    data['SponsorBranchId'] = this.sponsorBranchId;
    data['SponsorBranch'] = this.sponsorBranch;
    if (this.userCoupons != null) {
      data['UserCoupons'] = this.userCoupons!.map((v) => v.toJson()).toList();
    }
    data['IsNotActive'] = this.isNotActive;
    return data;
  }
}
class CouponBranches {
  int? id;
  int? branchId;
  String? branch;
  int? couponId;
  String? coupon;

  CouponBranches(
      {this.id, this.branchId, this.branch, this.couponId, this.coupon});

  CouponBranches.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    couponId = json['CouponId'];
    coupon = json['Coupon'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['CouponId'] = this.couponId;
    data['Coupon'] = this.coupon;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderId'] = this.orderId;
    data['OrderNo'] = this.orderNo;
    data['ImageUrl'] = this.imageUrl;
    return data;
  }
}*/
/*class UserCoupons {
  int? id;
  int? couponId;
  String? coupon;
  int? userId;
  String? user;
  int? orderId;
  int? orderNo;
  String? usedAt;

  UserCoupons(
      {this.id,
        this.couponId,
        this.coupon,
        this.userId,
        this.user,
        this.orderId,
        this.orderNo,
        this.usedAt});

  UserCoupons.fromJson(Map<String, dynamic> json) {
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
/*class OrderModel {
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
  String? deliveryTimeFrom;
  String? deliveryTimeTo;
  int? pickupLocationType;
  int? pickupLocationId;
  String? pickupLocation;
  String? pickupTimeFrom;
  String? pickupTimeTo;
  int? urgentPickupLocationId;
  String? urgentPickupLocation;
  String? urgentPickupTimeFrom;
  String? urgentpickupTimeTo;
  int? regularPickuplocationId;
  String? regularPickuplocation;
  String? regularPickupTimeFrom;
  String? regularPickupTimeTo;
  int? paymentMethod;
  double? serviceFees;
  double? valueAddedTax;
  double? deliveryFees;
  int? trackingStatus;
  int? orderStatus;
  double? itemsTotalPrice;
  String? coupon;
  bool? refunded;
  bool? scheduled;
  String? orderReceiptTime;
  String? orderExecutionTime;

  OrderModel(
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
        this.refunded,
        this.scheduled,
        this.orderReceiptTime,
        this.orderExecutionTime});

  OrderModel.fromJson(Map<String, dynamic> json) {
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
    deliveryTimeFrom = json['DeliveryTimeFrom'] ;
    deliveryTimeTo = json['DeliveryTimeTo'] ;
    pickupLocationType = json['PickupLocationType'];
    pickupLocationId = json['PickupLocationId'];
    pickupLocation = json['PickupLocation'];
    deliveryTimeFrom = json['DeliveryTimeFrom'] ;
    deliveryTimeTo = json['DeliveryTimeTo'];
    pickupLocationType = json['PickupLocationType'];
    pickupLocationId = json['PickupLocationId'];
    pickupLocation = json['PickupLocation'];
    pickupTimeFrom = json['PickupTimeFrom'] ;
    pickupTimeTo = json['PickupTimeTo'] ;
    urgentPickupLocationId = json['UrgentPickupLocationId'];
    urgentPickupLocation = json['UrgentPickupLocation'];
    urgentPickupTimeFrom = json['UrgentPickupTimeFrom'] ;
    urgentpickupTimeTo = json['UrgentpickupTimeTo'] ;
    regularPickuplocationId = json['RegularPickuplocationId'];
    regularPickuplocation = json['RegularPickuplocation'];
    regularPickupTimeFrom = json['RegularPickupTimeFrom'] ;
    regularPickupTimeTo = json['RegularPickupTimeTo'] ;
    pickupTimeFrom = json['PickupTimeFrom'] ;
    pickupTimeTo = json['PickupTimeTo'] ;
    urgentPickupLocationId = json['UrgentPickupLocationId'];
    urgentPickupLocation = json['UrgentPickupLocation'];
    urgentPickupTimeFrom = json['UrgentPickupTimeFrom'] ;
    regularPickuplocationId = json['RegularPickuplocationId'];
    regularPickuplocation = json['RegularPickuplocation'];
    paymentMethod = json['PaymentMethod'];
    serviceFees = (json['ServiceFees'] as num?)?.toDouble();
    valueAddedTax =(json['ValueAddedTax'] as num?)?.toDouble();
    deliveryFees = (json['DeliveryFees'] as num?)?.toDouble();
    /*serviceFees = json['ServiceFees'];
    valueAddedTax = json['ValueAddedTax'];
    deliveryFees = json['DeliveryFees'];*/
    trackingStatus = json['TrackingStatus'];
    orderStatus = json['OrderStatus'];
    itemsTotalPrice = json['ItemsTotalPrice'];
    coupon = json['Coupon'];
    refunded = json['Refunded'];
    scheduled = json['Scheduled'];
    orderReceiptTime = json['OrderReceiptTime'];
    orderExecutionTime = json['OrderExecutionTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderNo'] = this.orderNo;
    data['Description'] = this.description;
    // data['OrderDate'] = this.orderDate;
    data['OrderDate'] = this.orderDate?.toIso8601String();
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
    data['Refunded'] = this.refunded;
    data['Scheduled'] = this.scheduled;
    data['OrderReceiptTime'] = this.orderReceiptTime;
    data['OrderExecutionTime'] = this.orderExecutionTime;
    return data;
  }
}

class OrderItems {
  int? id;
  int? orderId;
  int? order;
  int? branchServiceId;
  int? serviceId;
  String? service;
  String? serviceImage;
  String? categoryName;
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

  OrderItems(
      {this.id,
        this.orderId,
        this.order,
        this.branchServiceId,
        this.serviceId,
        this.service,
        this.serviceImage,
        this.categoryName,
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

  OrderItems.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order = json['Order'];
    branchServiceId = json['BranchServiceId'];
    serviceId = json['ServiceId'];
    service = json['Service'];
    serviceImage = json['ServiceImage'];
    categoryName = json['CategoryName'];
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

class DeliveryTimeFrom {
  int? ticks;

  DeliveryTimeFrom({this.ticks});

  DeliveryTimeFrom.fromJson(Map<String, dynamic> json) {
    ticks = json['Ticks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Ticks'] = this.ticks;
    return data;
  }
}*/
/// Original Model for Order
/*class OrderModel {
  int? id;
  int? orderNo;
  String? description;
  DateTime? orderDate;
  // String? orderDate;
  List<OrderItems>? items;
  int? shoppingCartId;
  int? userId;
  String? user;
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
  int? urgentPickupLocationId;
  String? urgentPickupLocation;
  String? urgentPickupTimeFrom;
  String? urgentpickupTimeTo;
  int? regularPickuplocationId;
  String? regularPickuplocation;
  String? regularPickupTimeFrom;
  String? regularPickupTimeTo;
  int? paymentMethod;
  double? serviceFees;
  double? valueAddedTax;
  double? deliveryFees;
  double? itemsTotalPrice;
  int? trackingStatus;
  int? orderStatus;
  String? coupon;

  OrderModel(
      {this.id,
        this.orderNo,
        this.description,
        this.orderDate,
        this.items,
        this.shoppingCartId,
        this.userId,
        this.user,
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
        this.coupon});

  OrderModel.fromJson(Map<String, dynamic> json) {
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
    receiptAndDeliveryMethods = json['ReceiptAndDeliveryMethods'];
    deliveryLocationId = json['DeliveryLocationId'];
    deliveryLocation = json['DeliveryLocation'];
    deliveryTimeFrom = json['DeliveryTimeFrom'] ;
    deliveryTimeTo = json['DeliveryTimeTo'];
    pickupLocationType = json['PickupLocationType'];
    pickupLocationId = json['PickupLocationId'];
    pickupLocation = json['PickupLocation'];
    pickupTimeFrom = json['PickupTimeFrom'] ;
    pickupTimeTo = json['PickupTimeTo'] ;
    urgentPickupLocationId = json['UrgentPickupLocationId'];
    urgentPickupLocation = json['UrgentPickupLocation'];
    urgentPickupTimeFrom = json['UrgentPickupTimeFrom'] ;
    urgentpickupTimeTo = json['UrgentpickupTimeTo'] ;
    regularPickuplocationId = json['RegularPickuplocationId'];
    regularPickuplocation = json['RegularPickuplocation'];
    regularPickupTimeFrom = json['RegularPickupTimeFrom'] ;
    regularPickupTimeTo = json['RegularPickupTimeTo'] ;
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderNo'] = this.orderNo;
    data['Description'] = this.description;
    data['OrderDate'] = this.orderDate?.toIso8601String();
    if (this.items != null) {
      data['Items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['ShoppingCartId'] = this.shoppingCartId;
    data['UserId'] = this.userId;
    data['User'] = this.user;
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
    return data;
  }
}
class OrderItems {
  int? id;
  int? orderId;
  int? order;
  int? branchServiceId;
  String? service;
  String? serviceImage;
  String? categoryName;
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

  OrderItems(
      {this.id,
        this.orderId,
        this.order,
        this.branchServiceId,
        this.service,
        this.serviceImage,
        this.categoryName,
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

  OrderItems.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order = json['Order'];
    branchServiceId = json['BranchServiceId'];
    service = json['Service'];
    serviceImage = json['ServiceImage'];
    categoryName = json['CategoryName'];
    branch = json['Branch'];
    price = (json['Price'] as num?)?.toDouble();
    servicePrice =(json['ServicePrice'] as num?)?.toDouble();
    serviceUrgentPrice = (json['ServiceUrgentPrice'] as num?)?.toDouble();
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
    data['Service'] = this.service;
    data['ServiceImage'] = this.serviceImage;
    data['CategoryName'] = this.categoryName;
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
class DeliveryTimeFrom {
  int? ticks;

  DeliveryTimeFrom({this.ticks});

  DeliveryTimeFrom.fromJson(Map<String, dynamic> json) {
    ticks = json['Ticks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Ticks'] = this.ticks;
    return data;
  }
}*/
/*class OrderModel {
  int? id;
  int? orderNo;
  String? description;
  List<OrderItem>? items;
  int? shoppingCartId;
  int? userId;
  String? user;
  int? receiptAndDeliveryMethods;
  int? deliveryLocationId;
  String? deliveryLocation;
  DeliveryTimeFrom? deliveryTimeFrom;
  DeliveryTimeFrom? deliveryTimeTo;
  int? pickupLocationType;
  int? pickupLocationId;
  String? pickupLocation;
  DeliveryTimeFrom? pickupTimeFrom;
  DeliveryTimeFrom? pickupTimeTo;
  int? urgentPickupLocationId;
  String? urgentPickupLocation;
  DeliveryTimeFrom? urgentPickupTimeFrom;
  DeliveryTimeFrom? urgentpickupTimeTo;
  int? regularPickuplocationId;
  String? regularPickuplocation;
  DeliveryTimeFrom? regularPickupTimeFrom;
  DeliveryTimeFrom? regularPickupTimeTo;
  int? paymentMethod;
  int? serviceFees;
  int? valueAddedTax;
  int? deliveryFees;

  OrderModel(
      {this.id,
        this.orderNo,
        this.description,
        this.items,
        this.shoppingCartId,
        this.userId,
        this.user,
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
        this.deliveryFees});

  OrderModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderNo = json['OrderNo'];
    description = json['Description'];
    if (json['Items'] != null) {
      items = <OrderItem>[];
      json['Items'].forEach((v) {
        items!.add(new OrderItem.fromJson(v));
      });
    }
    shoppingCartId = json['ShoppingCartId'];
    userId = json['UserId'];
    user = json['User'];
    receiptAndDeliveryMethods = json['ReceiptAndDeliveryMethods'];
    deliveryLocationId = json['DeliveryLocationId'];
    deliveryLocation = json['DeliveryLocation'];
    deliveryTimeFrom = json['DeliveryTimeFrom'] != null
        ? new DeliveryTimeFrom.fromJson(json['DeliveryTimeFrom'])
        : null;
    deliveryTimeTo = json['DeliveryTimeTo'] != null
        ? new DeliveryTimeFrom.fromJson(json['DeliveryTimeTo'])
        : null;
    pickupLocationType = json['PickupLocationType'];
    pickupLocationId = json['PickupLocationId'];
    pickupLocation = json['PickupLocation'];
    pickupTimeFrom = json['PickupTimeFrom'] != null
        ? new DeliveryTimeFrom.fromJson(json['PickupTimeFrom'])
        : null;
    pickupTimeTo = json['PickupTimeTo'] != null
        ? new DeliveryTimeFrom.fromJson(json['PickupTimeTo'])
        : null;
    urgentPickupLocationId = json['UrgentPickupLocationId'];
    urgentPickupLocation = json['UrgentPickupLocation'];
    urgentPickupTimeFrom = json['UrgentPickupTimeFrom'] != null
        ? new DeliveryTimeFrom.fromJson(json['UrgentPickupTimeFrom'])
        : null;
    urgentpickupTimeTo = json['UrgentpickupTimeTo'] != null
        ? new DeliveryTimeFrom.fromJson(json['UrgentpickupTimeTo'])
        : null;
    regularPickuplocationId = json['RegularPickuplocationId'];
    regularPickuplocation = json['RegularPickuplocation'];
    regularPickupTimeFrom = json['RegularPickupTimeFrom'] != null
        ? new DeliveryTimeFrom.fromJson(json['RegularPickupTimeFrom'])
        : null;
    regularPickupTimeTo = json['RegularPickupTimeTo'] != null
        ? new DeliveryTimeFrom.fromJson(json['RegularPickupTimeTo'])
        : null;
    paymentMethod = json['PaymentMethod'];
    serviceFees = json['ServiceFees'];
    valueAddedTax = json['ValueAddedTax'];
    deliveryFees = json['DeliveryFees'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderNo'] = this.orderNo;
    data['Description'] = this.description;
    if (this.items != null) {
      data['Items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['ShoppingCartId'] = this.shoppingCartId;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['ReceiptAndDeliveryMethods'] = this.receiptAndDeliveryMethods;
    data['DeliveryLocationId'] = this.deliveryLocationId;
    data['DeliveryLocation'] = this.deliveryLocation;
    if (this.deliveryTimeFrom != null) {
      data['DeliveryTimeFrom'] = this.deliveryTimeFrom!.toJson();
    }
    if (this.deliveryTimeTo != null) {
      data['DeliveryTimeTo'] = this.deliveryTimeTo!.toJson();
    }
    data['PickupLocationType'] = this.pickupLocationType;
    data['PickupLocationId'] = this.pickupLocationId;
    data['PickupLocation'] = this.pickupLocation;
    if (this.pickupTimeFrom != null) {
      data['PickupTimeFrom'] = this.pickupTimeFrom!.toJson();
    }
    if (this.pickupTimeTo != null) {
      data['PickupTimeTo'] = this.pickupTimeTo!.toJson();
    }
    data['UrgentPickupLocationId'] = this.urgentPickupLocationId;
    data['UrgentPickupLocation'] = this.urgentPickupLocation;
    if (this.urgentPickupTimeFrom != null) {
      data['UrgentPickupTimeFrom'] = this.urgentPickupTimeFrom!.toJson();
    }
    if (this.urgentpickupTimeTo != null) {
      data['UrgentpickupTimeTo'] = this.urgentpickupTimeTo!.toJson();
    }
    data['RegularPickuplocationId'] = this.regularPickuplocationId;
    data['RegularPickuplocation'] = this.regularPickuplocation;
    if (this.regularPickupTimeFrom != null) {
      data['RegularPickupTimeFrom'] = this.regularPickupTimeFrom!.toJson();
    }
    if (this.regularPickupTimeTo != null) {
      data['RegularPickupTimeTo'] = this.regularPickupTimeTo!.toJson();
    }
    data['PaymentMethod'] = this.paymentMethod;
    data['ServiceFees'] = this.serviceFees;
    data['ValueAddedTax'] = this.valueAddedTax;
    data['DeliveryFees'] = this.deliveryFees;
    return data;
  }
}
enum OrderStatus {
  pending,
  inProgress,
  completed,
  delivered,
  cancelled,
}
class OrderItem {
  int? id;
  int? orderId;
  int? order;
  int? serviceId;
  String? service;
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;

  OrderItem(
      {this.id,
        this.orderId,
        this.order,
        this.serviceId,
        this.service,
        this.numberOfPieces,
        this.isUrgent,
        this.mainSectionId,
        this.mainSection,
        this.pieceTypeId,
        this.pieceType});

  OrderItem.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order = json['Order'];
    serviceId = json['ServiceId'];
    service = json['Service'];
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
    data['ServiceId'] = this.serviceId;
    data['Service'] = this.service;
    data['NumberOfPieces'] = this.numberOfPieces;
    data['IsUrgent'] = this.isUrgent;
    data['MainSectionId'] = this.mainSectionId;
    data['MainSection'] = this.mainSection;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    return data;
  }
}
class DeliveryTimeFrom {
  int? ticks;

  DeliveryTimeFrom({this.ticks});

  DeliveryTimeFrom.fromJson(Map<String, dynamic> json) {
    ticks = json['Ticks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Ticks'] = this.ticks;
    return data;
  }
}*/
/*enum OrderStatus {
  pending,
  inProgress,
  completed,
  delivered,
  cancelled,
}*/
/*enum OrderStatus {
  pending,
  inProgress,
  completed,
  delivered,
  cancelled,
}*/
