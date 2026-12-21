class BranchServiceModel {
  int? id;
  String? description;
  int? branchId;
  String? branchName;
  int? serviceId;
  String? serviceName;
  String? serviceDescription;
  int? categoryId;
  String? categoryName;
  double? price;
  double? urgentPrice;
  /*int? price;
  int? urgentPrice;*/
  bool? isActive;
  bool? isServiceAvailable;
  int? serviceEstimatedTime;
  int? serviceUrgentEstimatedTime;
  int? estimatedTime;
  int? urgentEstimatedTime;

  BranchServiceModel(
      {this.id,
        this.description,
        this.branchId,
        this.branchName,
        this.serviceId,
        this.serviceName,
        this.serviceDescription,
        this.categoryId,
        this.categoryName,
        this.price,
        this.urgentPrice,
        this.isActive,
        this.isServiceAvailable,
        this.serviceEstimatedTime,
        this.serviceUrgentEstimatedTime,
        this.estimatedTime,
        this.urgentEstimatedTime});

  BranchServiceModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    description = json['Description'];
    branchId = json['BranchId'];
    branchName = json['BranchName'];
    serviceId = json['ServiceId'];
    serviceName = json['ServiceName'];
    serviceDescription = json['ServiceDescription'];
    categoryId = json['CategoryId'];
    categoryName = json['CategoryName'];
    price = (json['Price'] as num?)?.toDouble();
    urgentPrice = (json['UrgentPrice'] as num?)?.toDouble();
    /*price = json['Price'];
    urgentPrice = json['UrgentPrice'];*/
    isActive = json['IsActive'];
    isServiceAvailable = json['IsServiceAvailable'];
    serviceEstimatedTime = json['ServiceEstimatedTime'];
    serviceUrgentEstimatedTime = json['ServiceUrgentEstimatedTime'];
    estimatedTime = json['EstimatedTime'];
    urgentEstimatedTime = json['UrgentEstimatedTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Description'] = this.description;
    data['BranchId'] = this.branchId;
    data['BranchName'] = this.branchName;
    data['ServiceId'] = this.serviceId;
    data['ServiceName'] = this.serviceName;
    data['ServiceDescription'] = this.serviceDescription;
    data['CategoryId'] = this.categoryId;
    data['CategoryName'] = this.categoryName;
    data['Price'] = this.price;
    data['UrgentPrice'] = this.urgentPrice;
    data['IsActive'] = this.isActive;
    data['IsServiceAvailable'] = this.isServiceAvailable;
    data['ServiceEstimatedTime'] = this.serviceEstimatedTime;
    data['ServiceUrgentEstimatedTime'] = this.serviceUrgentEstimatedTime;
    data['EstimatedTime'] = this.estimatedTime;
    data['UrgentEstimatedTime'] = this.urgentEstimatedTime;
    return data;
  }
}

/*class BranchServiceModel {
  int? id;
  String? description;
  int? branchId;
  String? branchName;
  int? serviceId;
  String? serviceName;
  String? serviceDescription;
  int? categoryId;
  String? categoryName;
  int? mainSectionId;
  int? pieceTypeId;
  String? mainSection;
  String? pieceType;
  double? price;
  double? urgentPrice;
  /*int? price;
  int? urgentPrice;*/
  bool? isActive;
  bool? isServiceAvailable;
  int? serviceEstimatedTime;
  int? serviceUrgentEstimatedTime;
  List<FavouritePieces>? favouritePieces;
  int? estimatedTime;
  int? urgentEstimatedTime;
  bool? isFavourite; // 👈 add this

  BranchServiceModel(
      {this.id,
        this.description,
        this.branchId,
        this.branchName,
        this.serviceId,
        this.serviceName,
        this.serviceDescription,
        this.categoryId,
        this.categoryName,
        this.mainSectionId,
        this.pieceTypeId,
        this.mainSection,
        this.pieceType,
        this.price,
        this.urgentPrice,
        this.isActive,
        this.isServiceAvailable,
        this.serviceEstimatedTime,
        this.serviceUrgentEstimatedTime,
        this.favouritePieces,
        this.estimatedTime,
        this.urgentEstimatedTime,
         this.isFavourite = false  ,  // default
      });

  BranchServiceModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    description = json['Description'];
    branchId = json['BranchId'];
    branchName = json['BranchName'];
    serviceId = json['ServiceId'];
    serviceName = json['ServiceName'];
    serviceDescription = json['ServiceDescription'];
    categoryId = json['CategoryId'];
    categoryName = json['CategoryName'];
    mainSectionId = json['MainSectionId'];
    pieceTypeId = json['PieceTypeId'];
    mainSection = json['MainSection'];
    pieceType = json['PieceType'];
    price = (json['Price'] as num?)?.toDouble();
    urgentPrice = (json['UrgentPrice'] as num?)?.toDouble();
    /*price = json['Price'];
    urgentPrice = json['UrgentPrice'];*/
    isActive = json['IsActive'];
    isServiceAvailable = json['IsServiceAvailable'];
    serviceEstimatedTime = json['ServiceEstimatedTime'];
    serviceUrgentEstimatedTime = json['ServiceUrgentEstimatedTime'];
    if (json['FavouritePieces'] != null) {
      favouritePieces = <FavouritePieces>[];
      json['FavouritePieces'].forEach((v) {
        favouritePieces!.add(new FavouritePieces.fromJson(v));
      });
    }
    estimatedTime = json['EstimatedTime'];
    urgentEstimatedTime = json['UrgentEstimatedTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Description'] = this.description;
    data['BranchId'] = this.branchId;
    data['BranchName'] = this.branchName;
    data['ServiceId'] = this.serviceId;
    data['ServiceName'] = this.serviceName;
    data['ServiceDescription'] = this.serviceDescription;
    data['CategoryId'] = this.categoryId;
    data['CategoryName'] = this.categoryName;
    data['MainSectionId'] = this.mainSectionId;
    data['PieceTypeId'] = this.pieceTypeId;
    data['MainSection'] = this.mainSection;
    data['PieceType'] = this.pieceType;
    data['Price'] = this.price;
    data['UrgentPrice'] = this.urgentPrice;
    data['IsActive'] = this.isActive;
    data['IsServiceAvailable'] = this.isServiceAvailable;
    data['ServiceEstimatedTime'] = this.serviceEstimatedTime;
    data['ServiceUrgentEstimatedTime'] = this.serviceUrgentEstimatedTime;
    if (this.favouritePieces != null) {
      data['FavouritePieces'] =
          this.favouritePieces!.map((v) => v.toJson()).toList();
    }
    data['EstimatedTime'] = this.estimatedTime;
    data['UrgentEstimatedTime'] = this.urgentEstimatedTime;
    return data;
  }
}

class FavouritePieces {
  int? id;
  int? userId;
  String? user;
  int? branchServiceId;
  String? pieceImage;
  String? pieceName;
  String? serviceName;
  String? laundryName;
  double? urgentPrice;
  double? price;
  /*int? urgentPrice;
  int? price;*/
  int? pieceId;
  int? mainSectionId;
  int? pieceTypeId;
  String? pieceType;
  String? mainSection;

  FavouritePieces(
      {this.id,
        this.userId,
        this.user,
        this.branchServiceId,
        this.pieceImage,
        this.pieceName,
        this.serviceName,
        this.laundryName,
        this.urgentPrice,
        this.price,
        this.pieceId,
        this.mainSectionId,
        this.pieceTypeId,
        this.pieceType,
        this.mainSection});

  FavouritePieces.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    branchServiceId = json['BranchServiceId'];
    pieceImage = json['PieceImage'];
    pieceName = json['PieceName'];
    serviceName = json['ServiceName'];
    laundryName = json['LaundryName'];
    price = (json['Price'] as num?)?.toDouble();
    urgentPrice = (json['UrgentPrice'] as num?)?.toDouble();
    /*urgentPrice = json['UrgentPrice'];
    price = json['Price'];*/
    pieceId = json['PieceId'];
    mainSectionId = json['MainSectionId'];
    pieceTypeId = json['PieceTypeId'];
    pieceType = json['PieceType'];
    mainSection = json['MainSection'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['BranchServiceId'] = this.branchServiceId;
    data['PieceImage'] = this.pieceImage;
    data['PieceName'] = this.pieceName;
    data['ServiceName'] = this.serviceName;
    data['LaundryName'] = this.laundryName;
    data['UrgentPrice'] = this.urgentPrice;
    data['Price'] = this.price;
    data['PieceId'] = this.pieceId;
    data['MainSectionId'] = this.mainSectionId;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    data['MainSection'] = this.mainSection;
    return data;
  }
}*/
/*class BranchServiceModel {
  int? id;
  String? description;
  int? branchId;
  String? branchName;
  int? serviceId;
  String? serviceName;
  String? serviceDescription;
  int? categoryId;
  String? categoryName;
  int? mainSectionId;
  int? pieceTypeId;
  String? mainSection;
  String? pieceType;
  double? price;
  double? urgentPrice;
  bool? isActive;
  bool? isServiceAvailable;
  int? serviceEstimatedTime;
  int? serviceUrgentEstimatedTime;
  List<FavouritePieces>? favouritePieces;
  bool? isFavourite; // 👈 add this

  BranchServiceModel(
      {this.id,
        this.description,
        this.branchId,
        this.branchName,
        this.serviceId,
        this.serviceName,
        this.serviceDescription,
        this.categoryId,
        this.categoryName,
        this.mainSectionId,
        this.pieceTypeId,
        this.mainSection,
        this.pieceType,
        this.price,
        this.urgentPrice,
        this.isActive,
        this.isServiceAvailable,
        this.serviceEstimatedTime,
        this.serviceUrgentEstimatedTime,
        this.favouritePieces,
        this.isFavourite = false, // default
      });

  BranchServiceModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    description = json['Description'];
    branchId = json['BranchId'];
    branchName = json['BranchName'];
    serviceId = json['ServiceId'];
    serviceName = json['ServiceName'];
    serviceDescription = json['ServiceDescription'];
    categoryId = json['CategoryId'];
    categoryName = json['CategoryName'];
    mainSectionId = json['MainSectionId'];
    pieceTypeId = json['PieceTypeId'];
    mainSection = json['MainSection'];
    pieceType = json['PieceType'];
    price = (json['Price'] as num?)?.toDouble();
    urgentPrice = (json['UrgentPrice'] as num?)?.toDouble();
    /*price = json['Price'];
    urgentPrice = json['UrgentPrice'];*/
    isActive = json['IsActive'];
    isServiceAvailable = json['IsServiceAvailable'];
    serviceEstimatedTime = json['ServiceEstimatedTime'];
    serviceUrgentEstimatedTime = json['ServiceUrgentEstimatedTime'];
    if (json['FavouritePieces'] != null) {
      favouritePieces = <FavouritePieces>[];
      json['FavouritePieces'].forEach((v) {
        favouritePieces!.add(new FavouritePieces.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Description'] = this.description;
    data['BranchId'] = this.branchId;
    data['BranchName'] = this.branchName;
    data['ServiceId'] = this.serviceId;
    data['ServiceName'] = this.serviceName;
    data['ServiceDescription'] = this.serviceDescription;
    data['CategoryId'] = this.categoryId;
    data['CategoryName'] = this.categoryName;
    data['MainSectionId'] = this.mainSectionId;
    data['PieceTypeId'] = this.pieceTypeId;
    data['MainSection'] = this.mainSection;
    data['PieceType'] = this.pieceType;
    data['Price'] = this.price;
    data['UrgentPrice'] = this.urgentPrice;
    data['IsActive'] = this.isActive;
    data['IsServiceAvailable'] = this.isServiceAvailable;
    data['ServiceEstimatedTime'] = this.serviceEstimatedTime;
    data['ServiceUrgentEstimatedTime'] = this.serviceUrgentEstimatedTime;
    if (this.favouritePieces != null) {
      data['FavouritePieces'] =
          this.favouritePieces!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class FavouritePieces {
  int? id;
  int? userId;
  String? user;
  int? branchServiceId;
  String? pieceImage;
  String? pieceName;
  String? serviceName;
  String? laundryName;
  double? urgentPrice;
  double? price;

  FavouritePieces(
      {this.id,
        this.userId,
        this.user,
        this.branchServiceId,
        this.pieceImage,
        this.pieceName,
        this.serviceName,
        this.laundryName,
        this.urgentPrice,
        this.price});

  FavouritePieces.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    branchServiceId = json['BranchServiceId'];
    pieceImage = json['PieceImage'];
    pieceName = json['PieceName'];
    serviceName = json['ServiceName'];
    laundryName = json['LaundryName'];
    urgentPrice = (json['UrgentPrice'] as num?)?.toDouble();
    price = (json['Price'] as num?)?.toDouble();
    /*price = (json['Price'] as num?)?.toDouble();
    urgentPrice = (json['UrgentPrice'] as num?)?.toDouble();*/
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['BranchServiceId'] = this.branchServiceId;
    data['PieceImage'] = this.pieceImage;
    data['PieceName'] = this.pieceName;
    data['ServiceName'] = this.serviceName;
    data['LaundryName'] = this.laundryName;
    data['UrgentPrice'] = this.urgentPrice;
    data['Price'] = this.price;
    return data;
  }
}*/