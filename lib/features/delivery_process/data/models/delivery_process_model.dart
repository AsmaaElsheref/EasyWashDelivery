/*class DeliveryProcessModel {
  int? id;
  int? orderId;
  int? orderNo;
  int? representativeId;
  String? representativeNameAr;
  String? representativeNameEn;
  int? status;
  String? pickedFromClientAt;
  String? deliveredToLaundryAt;
  String? pickedFromLaundryAt;
  String? deliveredToClientAt;
  String? assignedAt;
  List<DeliveryImages>? deliveryImages;
  List<DeliveryImages>? receiptImages;
  int? distanceKm;
  int? deliveryFees;
  int? clientReward;
  List<BranchFee>? branchFee;

  DeliveryProcessModel(
      {this.id,
        this.orderId,
        this.orderNo,
        this.representativeId,
        this.representativeNameAr,
        this.representativeNameEn,
        this.status,
        this.pickedFromClientAt,
        this.deliveredToLaundryAt,
        this.pickedFromLaundryAt,
        this.deliveredToClientAt,
        this.assignedAt,
        this.deliveryImages,
        this.receiptImages,
        this.distanceKm,
        this.deliveryFees,
        this.clientReward,
        this.branchFee});

  DeliveryProcessModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    orderNo = json['OrderNo'];
    representativeId = json['RepresentativeId'];
    representativeNameAr = json['RepresentativeNameAr'];
    representativeNameEn = json['RepresentativeNameEn'];
    status = json['Status'];
    pickedFromClientAt = json['PickedFromClientAt'];
    deliveredToLaundryAt = json['DeliveredToLaundryAt'];
    pickedFromLaundryAt = json['PickedFromLaundryAt'];
    deliveredToClientAt = json['DeliveredToClientAt'];
    assignedAt = json['AssignedAt'];
    if (json['DeliveryImages'] != null) {
      deliveryImages = <DeliveryImages>[];
      json['DeliveryImages'].forEach((v) {
        deliveryImages!.add(new DeliveryImages.fromJson(v));
      });
    }
    if (json['ReceiptImages'] != null) {
      receiptImages = <DeliveryImages>[];
      json['ReceiptImages'].forEach((v) {
        receiptImages!.add(new DeliveryImages.fromJson(v));
      });
    }
    distanceKm = json['DistanceKm'];
    deliveryFees = json['DeliveryFees'];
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
    data['OrderNo'] = this.orderNo;
    data['RepresentativeId'] = this.representativeId;
    data['RepresentativeNameAr'] = this.representativeNameAr;
    data['RepresentativeNameEn'] = this.representativeNameEn;
    data['Status'] = this.status;
    data['PickedFromClientAt'] = this.pickedFromClientAt;
    data['DeliveredToLaundryAt'] = this.deliveredToLaundryAt;
    data['PickedFromLaundryAt'] = this.pickedFromLaundryAt;
    data['DeliveredToClientAt'] = this.deliveredToClientAt;
    data['AssignedAt'] = this.assignedAt;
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

class BranchFee {
  int? id;
  int? deliveryProcessId;
  int? orderNo;
  String? representativeNameAr;
  String? representativeNameEn;
  int? branchId;
  String? branch;
  int? distanceKm;
  int? fee;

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
import '../../../order/data/models/order_model.dart';

class DeliveryProcessModel {
  int? id;
  int? orderId;

  /// Read-only order context used for representative workflow classification.
  OrderModel? order;
  int? orderNo;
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

  DeliveryProcessModel({
    this.id,
    this.orderId,
    this.order,
    this.orderNo,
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
    this.branchFee,
  });

  DeliveryProcessModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order =
        json['Order'] is Map<String, dynamic>
            ? OrderModel.fromJson(json['Order'])
            : null;
    orderNo = json['OrderNo'];
    representativeId = json['RepresentativeId'];
    representativeNameAr = json['RepresentativeNameAr'];
    representativeNameEn = json['RepresentativeNameEn'];
    status = json['Status'];
    if (json['PickedFromClientAt'] != null) {
      pickedFromClientAt = DateTime.tryParse(json['PickedFromClientAt']);
    }
    // startDate = json['StartDate'];
    if (json['DeliveredToLaundryAt'] != null) {
      deliveredToLaundryAt = DateTime.tryParse(json['DeliveredToLaundryAt']);
    }
    if (json['PickedFromLaundryAt'] != null) {
      pickedFromLaundryAt = DateTime.tryParse(json['PickedFromLaundryAt']);
    }
    // startDate = json['StartDate'];
    if (json['DeliveredToLaundryAt'] != null) {
      deliveredToLaundryAt = DateTime.tryParse(json['DeliveredToLaundryAt']);
    }

    if (json['DeliveredToClientAt'] != null) {
      deliveredToClientAt = DateTime.tryParse(json['DeliveredToClientAt']);
    }
    /*pickedFromClientAt = json['PickedFromClientAt'];
    deliveredToLaundryAt = json['DeliveredToLaundryAt'];
    pickedFromLaundryAt = json['PickedFromLaundryAt'];
    deliveredToClientAt = json['DeliveredToClientAt'];*/
    if (json['AssignedAt'] != null) {
      assignedAt = DateTime.tryParse(json['AssignedAt']);
    }
    // assignedAt = json['AssignedAt'];
    if (json['CancelledAt'] != null) {
      cancelledAt = DateTime.tryParse(json['CancelledAt']);
    }
    // cancelledAt = json['CancelledAt'];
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
    data['OrderNo'] = this.orderNo;
    data['RepresentativeId'] = this.representativeId;
    data['RepresentativeNameAr'] = this.representativeNameAr;
    data['RepresentativeNameEn'] = this.representativeNameEn;
    data['Status'] = this.status;
    data['PickedFromClientAt'] = this.pickedFromClientAt?.toIso8601String();
    data['DeliveredToLaundryAt'] = this.deliveredToLaundryAt?.toIso8601String();
    //  data['DeliveredToLaundryAt'] = this.deliveredToLaundryAt;
    data['PickedFromLaundryAt'] = this.pickedFromLaundryAt?.toIso8601String();
    // data['PickedFromLaundryAt'] = this.pickedFromLaundryAt;
    data['DeliveredToClientAt'] = this.deliveredToClientAt?.toIso8601String();
    // data['DeliveredToClientAt'] = this.deliveredToClientAt;
    data['AssignedAt'] = this.assignedAt?.toIso8601String();
    /*data['PickedFromClientAt'] = this.pickedFromClientAt;
    data['DeliveredToLaundryAt'] = this.deliveredToLaundryAt;
    data['PickedFromLaundryAt'] = this.pickedFromLaundryAt;
    data['DeliveredToClientAt'] = this.deliveredToClientAt;

    data['AssignedAt'] = this.assignedAt;*/
    data['CancelledAt'] = this.cancelledAt?.toIso8601String();
    // data['CancelledAt'] = this.cancelledAt;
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

  Map<String, dynamic> toInsertForCurrentUserJson() {
    final Map<String, dynamic> data = <String, dynamic>{};

    if (orderId != null && orderId! > 0) {
      data['OrderId'] = orderId;
    }
    if (orderNo != null && orderNo! > 0) {
      data['OrderNo'] = orderNo;
    }
    if (status != null) {
      data['Status'] = status;
    }
    if (assignedAt != null) {
      data['AssignedAt'] = assignedAt!.toIso8601String();
    }
    if (distanceKm != null) {
      data['DistanceKm'] = distanceKm;
    }
    if (deliveryFees != null) {
      data['DeliveryFees'] = deliveryFees;
    }
    if (clientReward != null) {
      data['ClientReward'] = clientReward;
    }

    return data;
  }
}

/*class DeliveryImages {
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

class BranchFee {
  int? id;
  int? deliveryProcessId;
  int? orderNo;
  String? representativeNameAr;
  String? representativeNameEn;
  int? branchId;
  String? branch;
  double? latitude;
  double? longitude;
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
    this.latitude,
    this.longitude,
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
    latitude = (json['Latitude'] as num?)?.toDouble();
    longitude = (json['Longitude'] as num?)?.toDouble();
    distanceKm = (json['DistanceKm'] as num?)?.toDouble();
    // distanceKm = json['DistanceKm'];
    fee = (json['Fee'] as num?)?.toDouble();
    /*distanceKm = json['DistanceKm'];
    fee = json['Fee'];*/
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
    data['Latitude'] = this.latitude;
    data['Longitude'] = this.longitude;
    data['DistanceKm'] = this.distanceKm;
    data['Fee'] = this.fee;
    return data;
  }
}

/*class DeliveryProcessModel {
  int? id;
  int? orderId;
  int? orderNo;
  int? representativeId;
  String? representativeNameAr;
  String? representativeNameEn;
  int? status;
  DateTime? pickedFromClientAt;
  DateTime? deliveredToLaundryAt;
  DateTime? pickedFromLaundryAt;
  DateTime? deliveredToClientAt;
  DateTime? assignedAt;
  List<DeliveryImages>? deliveryImages;
  List<ReceiptImages>? receiptImages;
  double? distanceKm;
  double? deliveryFees;
  int? clientReward;
  String? name;
  String? address;
  List<BranchFee>? branchFee;

  DeliveryProcessModel(
      {this.id,
        this.orderId,
        this.orderNo,
        this.representativeId,
        this.representativeNameAr,
        this.representativeNameEn,
        this.status,
        this.pickedFromClientAt,
        this.deliveredToLaundryAt,
        this.pickedFromLaundryAt,
        this.deliveredToClientAt,
        this.assignedAt,
        this.deliveryImages,
        this.receiptImages,
        this.distanceKm,
        this.deliveryFees,
        this.clientReward,
        this.name,
        this.address,
        this.branchFee});

  DeliveryProcessModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    orderNo = json['OrderNo'];
    representativeId = json['RepresentativeId'];
    representativeNameAr = json['RepresentativeNameAr'];
    representativeNameEn = json['RepresentativeNameEn'];
    status = json['Status'];
    if (json['PickedFromClientAt'] != null) {
      pickedFromClientAt = DateTime.tryParse(json['PickedFromClientAt']);
    }
    // startDate = json['StartDate'];
    if (json['DeliveredToLaundryAt'] != null) {
      deliveredToLaundryAt = DateTime.tryParse(json['DeliveredToLaundryAt']);
    }
    if (json['PickedFromLaundryAt'] != null) {
      pickedFromLaundryAt = DateTime.tryParse(json['PickedFromLaundryAt']);
    }
    // startDate = json['StartDate'];
    if (json['DeliveredToLaundryAt'] != null) {
      deliveredToLaundryAt = DateTime.tryParse(json['DeliveredToLaundryAt']);
    }

    if (json['DeliveredToClientAt'] != null) {
      deliveredToClientAt = DateTime.tryParse(json['DeliveredToClientAt']);
    }
    /* pickedFromClientAt = json['PickedFromClientAt'];
    deliveredToLaundryAt = json['DeliveredToLaundryAt'];*/
     /*pickedFromLaundryAt = json['PickedFromLaundryAt'];
    deliveredToClientAt = json['DeliveredToClientAt'];*/
    if (json['AssignedAt'] != null) {
      assignedAt = DateTime.tryParse(json['AssignedAt']);
    }
     // assignedAt = json['AssignedAt'];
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
    // distanceKm = json['DistanceKm'];
    distanceKm =(json['DistanceKm'] as num?)?.toDouble();
    deliveryFees =(json['DeliveryFees'] as num?)?.toDouble();
    // deliveryFees = json['DeliveryFees'];
    clientReward = json['ClientReward'];
    name = json['Name'];
    address = json['Address'];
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
    data['OrderNo'] = this.orderNo;
    data['RepresentativeId'] = this.representativeId;
    data['RepresentativeNameAr'] = this.representativeNameAr;
    data['RepresentativeNameEn'] = this.representativeNameEn;
    data['Status'] = this.status;
    data['PickedFromClientAt'] = this.pickedFromClientAt?.toIso8601String();
    data['DeliveredToLaundryAt'] = this.deliveredToLaundryAt?.toIso8601String();
   //  data['DeliveredToLaundryAt'] = this.deliveredToLaundryAt;
    data['PickedFromLaundryAt'] = this.pickedFromLaundryAt?.toIso8601String();
    // data['PickedFromLaundryAt'] = this.pickedFromLaundryAt;
    data['DeliveredToClientAt'] = this.deliveredToClientAt?.toIso8601String();
    // data['DeliveredToClientAt'] = this.deliveredToClientAt;
    data['AssignedAt'] = this.assignedAt?.toIso8601String();
    // data['AssignedAt'] = this.assignedAt;
    // data['PickedFromClientAt'] = this.pickedFromClientAt;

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
    data['Name'] = this.name;
    data['Address'] = this.address;
    if (this.branchFee != null) {
      data['BranchFee'] = this.branchFee!.map((v) => v.toJson()).toList();
    }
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderId'] = this.orderId;
    data['OrderNo'] = this.orderNo;
    data['ImageUrl'] = this.imageUrl;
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
    distanceKm =(json['DistanceKm'] as num?)?.toDouble();
    // distanceKm = json['DistanceKm'];
    fee =(json['Fee'] as num?)?.toDouble();
    // fee = json['Fee'];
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
