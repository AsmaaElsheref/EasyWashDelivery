/*class SignUpModel {
  int? id;
  String? userId;
  String? name;
  String? familyName;
  String? phoneNumber;
  String? email;
  String? password;
  int? gender;
  String? imageUrl;
  int? walletBalance;
  int? ordersTotalNumber;
  int? totalLoyaltyPointsNumber;
  ShoppingCart? shoppingCart;
  List<Addresses>? addresses;

  SignUpModel(
      {this.id,
        this.userId,
        this.name,
        this.familyName,
        this.phoneNumber,
        this.email,
        this.password,
        this.gender,
        this.imageUrl,
        this.walletBalance,
        this.ordersTotalNumber,
        this.totalLoyaltyPointsNumber,
        this.shoppingCart,
        this.addresses});

  SignUpModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    name = json['Name'];
    familyName = json['FamilyName'];
    phoneNumber = json['PhoneNumber'];
    email = json['Email'];
    password = json['Password'];
    gender = json['Gender'];
    imageUrl = json['ImageUrl'];
    walletBalance = json['WalletBalance'];
    ordersTotalNumber = json['OrdersTotalNumber'];
    totalLoyaltyPointsNumber = json['TotalLoyaltyPointsNumber'];
    shoppingCart = json['ShoppingCart'] != null
        ? new ShoppingCart.fromJson(json['ShoppingCart'])
        : null;
    if (json['Addresses'] != null) {
      addresses = <Addresses>[];
      json['Addresses'].forEach((v) {
        addresses!.add(new Addresses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['Name'] = this.name;
    data['FamilyName'] = this.familyName;
    data['PhoneNumber'] = this.phoneNumber;
    data['Email'] = this.email;
    data['Password'] = this.password;
    data['Gender'] = this.gender;
    data['ImageUrl'] = this.imageUrl;
    data['WalletBalance'] = this.walletBalance;
    data['OrdersTotalNumber'] = this.ordersTotalNumber;
    data['TotalLoyaltyPointsNumber'] = this.totalLoyaltyPointsNumber;
    if (this.shoppingCart != null) {
      data['ShoppingCart'] = this.shoppingCart!.toJson();
    }
    if (this.addresses != null) {
      data['Addresses'] = this.addresses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ShoppingCart {
  int? id;
  List<Items>? items;
  int? userId;
  String? user;

  ShoppingCart({this.id, this.items, this.userId, this.user});

  ShoppingCart.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    if (json['Items'] != null) {
      items = <Items>[];
      json['Items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    userId = json['UserId'];
    user = json['User'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    if (this.items != null) {
      data['Items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['UserId'] = this.userId;
    data['User'] = this.user;
    return data;
  }
}

class Items {
  int? id;
  int? serviceId;
  String? service;
  int? shoppingCartId;
  String? shoppingCart;
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;

  Items(
      {this.id,
        this.serviceId,
        this.service,
        this.shoppingCartId,
        this.shoppingCart,
        this.numberOfPieces,
        this.isUrgent,
        this.mainSectionId,
        this.mainSection,
        this.pieceTypeId,
        this.pieceType});

  Items.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    serviceId = json['ServiceId'];
    service = json['Service'];
    shoppingCartId = json['ShoppingCartId'];
    shoppingCart = json['ShoppingCart'];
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
    data['ServiceId'] = this.serviceId;
    data['Service'] = this.service;
    data['ShoppingCartId'] = this.shoppingCartId;
    data['ShoppingCart'] = this.shoppingCart;
    data['NumberOfPieces'] = this.numberOfPieces;
    data['IsUrgent'] = this.isUrgent;
    data['MainSectionId'] = this.mainSectionId;
    data['MainSection'] = this.mainSection;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    return data;
  }
}

class Addresses {
  int? id;
  String? name;
  String? city;
  String? region;
  String? residenceAddress;
  String? phoneNumber;
  String? longitude;
  String? latitude;
  bool? isMain;
  int? userId;

  Addresses(
      {this.id,
        this.name,
        this.city,
        this.region,
        this.residenceAddress,
        this.phoneNumber,
        this.longitude,
        this.latitude,
        this.isMain,
        this.userId});

  Addresses.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    city = json['City'];
    region = json['Region'];
    residenceAddress = json['ResidenceAddress'];
    phoneNumber = json['PhoneNumber'];
    longitude = json['Longitude'];
    latitude = json['Latitude'];
    isMain = json['IsMain'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['City'] = this.city;
    data['Region'] = this.region;
    data['ResidenceAddress'] = this.residenceAddress;
    data['PhoneNumber'] = this.phoneNumber;
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['IsMain'] = this.isMain;
    data['UserId'] = this.userId;
    return data;
  }
}*/
/*class SignUpModel {
  int? id;
  String? userId;
  String? name;
  String? familyName;
  String? phoneNumber;
  String? email;
  String? password;
  int? gender;
  String? imageUrl;
  int? walletBalance;
  int? ordersTotalNumber;
  int? totalLoyaltyPointsNumber;
  ShoppingCart? shoppingCart;
  List<Addresses>? addresses;

  SignUpModel(
      {this.id,
        this.userId,
        this.name,
        this.familyName,
        this.phoneNumber,
        this.email,
        this.password,
        this.gender,
        this.imageUrl,
        this.walletBalance,
        this.ordersTotalNumber,
        this.totalLoyaltyPointsNumber,
        this.shoppingCart,
        this.addresses});

  SignUpModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    name = json['Name'];
    familyName = json['FamilyName'];
    phoneNumber = json['PhoneNumber'];
    email = json['Email'];
    password = json['Password'];
    gender = json['Gender'];
    imageUrl = json['ImageUrl'];
    walletBalance = json['WalletBalance'];
    ordersTotalNumber = json['OrdersTotalNumber'];
    totalLoyaltyPointsNumber = json['TotalLoyaltyPointsNumber'];
    shoppingCart = json['ShoppingCart'] != null
        ? new ShoppingCart.fromJson(json['ShoppingCart'])
        : null;
    if (json['Addresses'] != null) {
      addresses = <Addresses>[];
      json['Addresses'].forEach((v) {
        addresses!.add(new Addresses.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['Name'] = this.name;
    data['FamilyName'] = this.familyName;
    data['PhoneNumber'] = this.phoneNumber;
    data['Email'] = this.email;
    data['Password'] = this.password;
    data['Gender'] = this.gender;
    data['ImageUrl'] = this.imageUrl;
    data['WalletBalance'] = this.walletBalance;
    data['OrdersTotalNumber'] = this.ordersTotalNumber;
    data['TotalLoyaltyPointsNumber'] = this.totalLoyaltyPointsNumber;
    if (this.shoppingCart != null) {
      data['ShoppingCart'] = this.shoppingCart!.toJson();
    }
    if (this.addresses != null) {
      data['Addresses'] = this.addresses!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ShoppingCart {
  int? id;
  List<Items>? items;
  int? userId;
  String? user;

  ShoppingCart({this.id, this.items, this.userId, this.user});

  ShoppingCart.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    if (json['Items'] != null) {
      items = <Items>[];
      json['Items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    userId = json['UserId'];
    user = json['User'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    if (this.items != null) {
      data['Items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['UserId'] = this.userId;
    data['User'] = this.user;
    return data;
  }
}

class Items {
  int? id;
  int? serviceId;
  String? service;
  int? shoppingCartId;
  String? shoppingCart;
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;

  Items(
      {this.id,
        this.serviceId,
        this.service,
        this.shoppingCartId,
        this.shoppingCart,
        this.numberOfPieces,
        this.isUrgent,
        this.mainSectionId,
        this.mainSection,
        this.pieceTypeId,
        this.pieceType});

  Items.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    serviceId = json['ServiceId'];
    service = json['Service'];
    shoppingCartId = json['ShoppingCartId'];
    shoppingCart = json['ShoppingCart'];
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
    data['ServiceId'] = this.serviceId;
    data['Service'] = this.service;
    data['ShoppingCartId'] = this.shoppingCartId;
    data['ShoppingCart'] = this.shoppingCart;
    data['NumberOfPieces'] = this.numberOfPieces;
    data['IsUrgent'] = this.isUrgent;
    data['MainSectionId'] = this.mainSectionId;
    data['MainSection'] = this.mainSection;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    return data;
  }
}

class Addresses {
  int? id;
  String? name;
  String? city;
  String? region;
  String? residenceAddress;
  String? phoneNumber;
  String? longitude;
  String? latitude;
  bool? isMain;
  int? userId;

  Addresses(
      {this.id,
        this.name,
        this.city,
        this.region,
        this.residenceAddress,
        this.phoneNumber,
        this.longitude,
        this.latitude,
        this.isMain,
        this.userId});

  Addresses.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    city = json['City'];
    region = json['Region'];
    residenceAddress = json['ResidenceAddress'];
    phoneNumber = json['PhoneNumber'];
    longitude = json['Longitude'];
    latitude = json['Latitude'];
    isMain = json['IsMain'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['City'] = this.city;
    data['Region'] = this.region;
    data['ResidenceAddress'] = this.residenceAddress;
    data['PhoneNumber'] = this.phoneNumber;
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['IsMain'] = this.isMain;
    data['UserId'] = this.userId;
    return data;
  }
}*/
/*class UserModel {
  int? id;
  String? userId;
  String? name;
  String? familyName;
  String? phoneNumber;
  String? email;
  String? password;
  int? gender;
  String? imageUrl;
  double? walletBalance;
  int? ordersTotalNumber;
  int? totalLoyaltyPointsNumber;
  ShoppingCart? shoppingCart;
  List<AddressModel>? addresses;
  List<UserCouponModel>? userCoupons;
  List<OrderModel>? orders;
  List<RatingModel>? ratings;
  List<FavouriteLaundries>? favouriteLaundries;
  List<FavouritePiece>? favouritePieces;
  List<CorporateSubscriptions>? corporateSubscriptions;

  UserModel(
      {this.id,
        this.userId,
        this.name,
        this.familyName,
        this.phoneNumber,
        this.email,
        this.password,
        this.gender,
        this.imageUrl,
        this.walletBalance,
        this.ordersTotalNumber,
        this.totalLoyaltyPointsNumber,
        this.shoppingCart,
        this.addresses,
        this.userCoupons,
        this.orders,
        this.ratings,
        this.favouriteLaundries,
        this.favouritePieces,
        this.corporateSubscriptions});

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    name = json['Name'];
    familyName = json['FamilyName'];
    phoneNumber = json['PhoneNumber'];
    email = json['Email'];
    password = json['Password'];
    gender = json['Gender'];
    imageUrl = json['ImageUrl'];
    walletBalance = (json['WalletBalance'] as num?)?.toDouble();
    //  walletBalance = json['WalletBalance'];
    ordersTotalNumber = json['OrdersTotalNumber'];
    totalLoyaltyPointsNumber = json['TotalLoyaltyPointsNumber'];
    shoppingCart = json['ShoppingCart'] != null
        ? new ShoppingCart.fromJson(json['ShoppingCart'])
        : null;
    if (json['Addresses'] != null) {
      addresses = <AddressModel>[];
      json['Addresses'].forEach((v) {
        addresses!.add(new AddressModel.fromJson(v));
      });
    }
    if (json['UserCoupons'] != null) {
      userCoupons = <UserCouponModel>[];
      json['UserCoupons'].forEach((v) {
        userCoupons!.add(new UserCouponModel.fromJson(v));
      });
    }
    if (json['Orders'] != null) {
      orders = <OrderModel>[];
      json['Orders'].forEach((v) {
        orders!.add(new OrderModel.fromJson(v));
      });
    }
    if (json['Ratings'] != null) {
      ratings = <RatingModel>[];
      json['Ratings'].forEach((v) {
        ratings!.add(new RatingModel.fromJson(v));
      });
    }
    if (json['FavouriteLaundries'] != null) {
      favouriteLaundries = <FavouriteLaundries>[];
      json['FavouriteLaundries'].forEach((v) {
        favouriteLaundries!.add(new FavouriteLaundries.fromJson(v));
      });
    }
    if (json['FavouritePieces'] != null) {
      favouritePieces = <FavouritePiece>[];
      json['FavouritePieces'].forEach((v) {
        favouritePieces!.add(new FavouritePiece.fromJson(v));
      });
    }
    if (json['CorporateSubscriptions'] != null) {
      corporateSubscriptions = <CorporateSubscriptions>[];
      json['CorporateSubscriptions'].forEach((v) {
        corporateSubscriptions!.add(new CorporateSubscriptions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['Name'] = this.name;
    data['FamilyName'] = this.familyName;
    data['PhoneNumber'] = this.phoneNumber;
    data['Email'] = this.email;
    data['Password'] = this.password;
    data['Gender'] = this.gender;
    data['ImageUrl'] = this.imageUrl;
    data['WalletBalance'] = this.walletBalance;
    data['OrdersTotalNumber'] = this.ordersTotalNumber;
    data['TotalLoyaltyPointsNumber'] = this.totalLoyaltyPointsNumber;
    if (this.shoppingCart != null) {
      data['ShoppingCart'] = this.shoppingCart!.toJson();
    }
    if (this.addresses != null) {
      data['Addresses'] = this.addresses!.map((v) => v.toJson()).toList();
    }
    if (this.userCoupons != null) {
      data['UserCoupons'] = this.userCoupons!.map((v) => v.toJson()).toList();
    }
    if (this.orders != null) {
      data['Orders'] = this.orders!.map((v) => v.toJson()).toList();
    }
    if (this.ratings != null) {
      data['Ratings'] = this.ratings!.map((v) => v.toJson()).toList();
    }
    if (this.favouriteLaundries != null) {
      data['FavouriteLaundries'] =
          this.favouriteLaundries!.map((v) => v.toJson()).toList();
    }
    if (this.favouritePieces != null) {
      data['FavouritePieces'] =
          this.favouritePieces!.map((v) => v.toJson()).toList();
    }
    if (this.corporateSubscriptions != null) {
      data['CorporateSubscriptions'] =
          this.corporateSubscriptions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ShoppingCart {
  int? id;
  List<CartItems>? items;
  int? userId;
  String? user;
  double? totalPrice;

  ShoppingCart({this.id, this.items, this.userId, this.user, this.totalPrice});

  ShoppingCart.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    if (json['Items'] != null) {
      items = <CartItems>[];
      json['Items'].forEach((v) {
        items!.add(new CartItems.fromJson(v));
      });
    }
    userId = json['UserId'];
    user = json['User'];
    totalPrice = (json['TotalPrice'] as num?)?.toDouble();
    // totalPrice = json['TotalPrice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    if (this.items != null) {
      data['Items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['TotalPrice'] = this.totalPrice;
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
  String? startDate;
  String? endDate;
  int? usageLimitPerUser;
  int? discountType;
  int? discountValue;
  int? minPrice;
  bool? appSponsor;
  int? sponsorLaundryId;
  String? sponsorLaundry;
  int? sponsorBranchId;
  String? sponsorBranch;
  List<UserCoupons>? userCoupons;
  bool? isNotActive;
  bool? isUsed;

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
        this.isNotActive,
        this.isUsed});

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
    startDate = json['StartDate'];
    endDate = json['EndDate'];
    usageLimitPerUser = json['UsageLimitPerUser'];
    discountType = json['DiscountType'];
    discountValue = json['DiscountValue'];
    minPrice = json['MinPrice'];
    appSponsor = json['AppSponsor'];
    sponsorLaundryId = json['SponsorLaundryId'];
    sponsorLaundry = json['SponsorLaundry'];
    sponsorBranchId = json['SponsorBranchId'];
    sponsorBranch = json['SponsorBranch'];
    if (json['UserCoupons'] != null) {
      userCoupons = <UserCoupons>[];
      json['UserCoupons'].forEach((v) {
        userCoupons!.add(new UserCoupons.fromJson(v));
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
/*class Items {
  int? id;
  int? branchServiceId;
  String? service;
  String? serviceImage;
  String? categoryName;
  int? servicePrice;
  int? serviceUrgentPrice;
  String? branch;
  int? price;
  int? shoppingCartId;
  String? shoppingCart;
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;
  String? pieceImage;
  String? pieceName;
  bool? isCompleted;
  String? createdDate;
  String? notes;
  int? estimatedTime;
  int? urgentEstimatedTime;

  Items(
      {this.id,
        this.branchServiceId,
        this.service,
        this.serviceImage,
        this.categoryName,
        this.servicePrice,
        this.serviceUrgentPrice,
        this.branch,
        this.price,
        this.shoppingCartId,
        this.shoppingCart,
        this.numberOfPieces,
        this.isUrgent,
        this.mainSectionId,
        this.mainSection,
        this.pieceTypeId,
        this.pieceType,
        this.pieceImage,
        this.pieceName,
        this.isCompleted,
        this.createdDate,
        this.notes,
        this.estimatedTime,
        this.urgentEstimatedTime});

  Items.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchServiceId = json['BranchServiceId'];
    service = json['Service'];
    serviceImage = json['ServiceImage'];
    categoryName = json['CategoryName'];
    servicePrice = json['ServicePrice'];
    serviceUrgentPrice = json['ServiceUrgentPrice'];
    branch = json['Branch'];
    price = json['Price'];
    shoppingCartId = json['ShoppingCartId'];
    shoppingCart = json['ShoppingCart'];
    numberOfPieces = json['NumberOfPieces'];
    isUrgent = json['IsUrgent'];
    mainSectionId = json['MainSectionId'];
    mainSection = json['MainSection'];
    pieceTypeId = json['PieceTypeId'];
    pieceType = json['PieceType'];
    pieceImage = json['PieceImage'];
    pieceName = json['PieceName'];
    isCompleted = json['IsCompleted'];
    createdDate = json['CreatedDate'];
    notes = json['Notes'];
    estimatedTime = json['EstimatedTime'];
    urgentEstimatedTime = json['UrgentEstimatedTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchServiceId'] = this.branchServiceId;
    data['Service'] = this.service;
    data['ServiceImage'] = this.serviceImage;
    data['CategoryName'] = this.categoryName;
    data['ServicePrice'] = this.servicePrice;
    data['ServiceUrgentPrice'] = this.serviceUrgentPrice;
    data['Branch'] = this.branch;
    data['Price'] = this.price;
    data['ShoppingCartId'] = this.shoppingCartId;
    data['ShoppingCart'] = this.shoppingCart;
    data['NumberOfPieces'] = this.numberOfPieces;
    data['IsUrgent'] = this.isUrgent;
    data['MainSectionId'] = this.mainSectionId;
    data['MainSection'] = this.mainSection;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    data['PieceImage'] = this.pieceImage;
    data['PieceName'] = this.pieceName;
    data['IsCompleted'] = this.isCompleted;
    data['CreatedDate'] = this.createdDate;
    data['Notes'] = this.notes;
    data['EstimatedTime'] = this.estimatedTime;
    data['UrgentEstimatedTime'] = this.urgentEstimatedTime;
    return data;
  }
}*/

/*class Addresses {
  int? id;
  String? name;
  int? cityId;
  String? city;
  int? regionId;
  String? region;
  String? residenceAddress;
  String? phoneNumber;
  int? longitude;
  int? latitude;
  bool? isMain;
  int? userId;

  Addresses(
      {this.id,
        this.name,
        this.cityId,
        this.city,
        this.regionId,
        this.region,
        this.residenceAddress,
        this.phoneNumber,
        this.longitude,
        this.latitude,
        this.isMain,
        this.userId});

  Addresses.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    cityId = json['CityId'];
    city = json['City'];
    regionId = json['RegionId'];
    region = json['Region'];
    residenceAddress = json['ResidenceAddress'];
    phoneNumber = json['PhoneNumber'];
    longitude = json['Longitude'];
    latitude = json['Latitude'];
    isMain = json['IsMain'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['CityId'] = this.cityId;
    data['City'] = this.city;
    data['RegionId'] = this.regionId;
    data['Region'] = this.region;
    data['ResidenceAddress'] = this.residenceAddress;
    data['PhoneNumber'] = this.phoneNumber;
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['IsMain'] = this.isMain;
    data['UserId'] = this.userId;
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

/*class Orders {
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
  int? urgentPickupLocationId;
  String? urgentPickupLocation;
  String? urgentPickupTimeFrom;
  String? urgentpickupTimeTo;
  int? regularPickuplocationId;
  String? regularPickuplocation;
  String? regularPickupTimeFrom;
  String? regularPickupTimeTo;
  int? paymentMethod;
  int? serviceFees;
  int? valueAddedTax;
  int? deliveryFees;
  int? trackingStatus;
  int? orderStatus;
  int? itemsTotalPrice;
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
  String? cancelledDate;
  String? shipmentReceivedFromClient;
  String? shipmentArrivedAtLaundry;
  String? orderCompleted;
  String? shipmentReceivedFromLaundry;
  String? shipmentLeftLaundry;
  String? shipmentDeliveredToClient;

  Orders(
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
        this.shipmentDeliveredToClient});

  Orders.fromJson(Map<String, dynamic> json) {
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
    cancelledDate = json['CancelledDate'];
    shipmentReceivedFromClient = json['ShipmentReceivedFromClient'];
    shipmentArrivedAtLaundry = json['ShipmentArrivedAtLaundry'];
    orderCompleted = json['OrderCompleted'];
    shipmentReceivedFromLaundry = json['ShipmentReceivedFromLaundry'];
    shipmentLeftLaundry = json['ShipmentLeftLaundry'];
    shipmentDeliveredToClient = json['ShipmentDeliveredToClient'];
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
}*/



/*class Ratings {
  int? id;
  int? userId;
  String? user;
  int? branchId;
  String? branch;
  int? rate;
  String? comment;
  String? commentedAt;
  String? reply;
  String? repliedById;
  String? repliedAt;
  int? status;

  Ratings(
      {this.id,
        this.userId,
        this.user,
        this.branchId,
        this.branch,
        this.rate,
        this.comment,
        this.commentedAt,
        this.reply,
        this.repliedById,
        this.repliedAt,
        this.status});

  Ratings.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    rate = json['Rate'];
    comment = json['Comment'];
    commentedAt = json['CommentedAt'];
    reply = json['Reply'];
    repliedById = json['RepliedById'];
    repliedAt = json['RepliedAt'];
    status = json['Status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['Rate'] = this.rate;
    data['Comment'] = this.comment;
    data['CommentedAt'] = this.commentedAt;
    data['Reply'] = this.reply;
    data['RepliedById'] = this.repliedById;
    data['RepliedAt'] = this.repliedAt;
    data['Status'] = this.status;
    return data;
  }
}*/

class FavouriteLaundries {
  int? id;
  int? userId;
  String? user;
  int? branchId;
  String? branchName;
  String? branchImage;
  int? geoLocationStatus;
  int? avgRate;
  int? approximateServiceTime;
  int? numberOfOrders;

  FavouriteLaundries(
      {this.id,
        this.userId,
        this.user,
        this.branchId,
        this.branchName,
        this.branchImage,
        this.geoLocationStatus,
        this.avgRate,
        this.approximateServiceTime,
        this.numberOfOrders});

  FavouriteLaundries.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    branchId = json['BranchId'];
    branchName = json['BranchName'];
    branchImage = json['BranchImage'];
    geoLocationStatus = json['GeoLocationStatus'];
    avgRate = json['AvgRate'];
    approximateServiceTime = json['ApproximateServiceTime'];
    numberOfOrders = json['NumberOfOrders'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['BranchId'] = this.branchId;
    data['BranchName'] = this.branchName;
    data['BranchImage'] = this.branchImage;
    data['GeoLocationStatus'] = this.geoLocationStatus;
    data['AvgRate'] = this.avgRate;
    data['ApproximateServiceTime'] = this.approximateServiceTime;
    data['NumberOfOrders'] = this.numberOfOrders;
    return data;
  }
}

/*class FavouritePieces {
  int? id;
  int? userId;
  String? user;
  int? pieceTypeId;
  String? pieceImage;
  String? pieceName;
  int? branchServiceId;
  int? mainSectionIdId;
  String? serviceName;
  String? serviceImage;
  String? categoryName;
  String? branchNameName;
  String? mainSection;
  int? urgentPrice;
  int? price;
  bool? isUrgent;

  FavouritePieces(
      {this.id,
        this.userId,
        this.user,
        this.pieceTypeId,
        this.pieceImage,
        this.pieceName,
        this.branchServiceId,
        this.mainSectionIdId,
        this.serviceName,
        this.serviceImage,
        this.categoryName,
        this.branchNameName,
        this.mainSection,
        this.urgentPrice,
        this.price,
        this.isUrgent});

  FavouritePieces.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    pieceTypeId = json['PieceTypeId'];
    pieceImage = json['PieceImage'];
    pieceName = json['PieceName'];
    branchServiceId = json['BranchServiceId'];
    mainSectionIdId = json['MainSectionIdId'];
    serviceName = json['ServiceName'];
    serviceImage = json['ServiceImage'];
    categoryName = json['CategoryName'];
    branchNameName = json['BranchNameName'];
    mainSection = json['MainSection'];
    urgentPrice = json['UrgentPrice'];
    price = json['Price'];
    isUrgent = json['IsUrgent'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceImage'] = this.pieceImage;
    data['PieceName'] = this.pieceName;
    data['BranchServiceId'] = this.branchServiceId;
    data['MainSectionIdId'] = this.mainSectionIdId;
    data['ServiceName'] = this.serviceName;
    data['ServiceImage'] = this.serviceImage;
    data['CategoryName'] = this.categoryName;
    data['BranchNameName'] = this.branchNameName;
    data['MainSection'] = this.mainSection;
    data['UrgentPrice'] = this.urgentPrice;
    data['Price'] = this.price;
    data['IsUrgent'] = this.isUrgent;
    return data;
  }
}*/

class CorporateSubscriptions {
  int? id;
  int? corporateSubscriptionId;
  String? corporateSubscriptionName;
  int? numberOfDeliveries;
  int? deliveryDurationType;
  int? availableDeliveries;
  int? consumedDeliveries;
  bool? isActive;
  int? userId;
  List<UserCorporateSubscriptionContent>? userCorporateSubscriptionContent;

  CorporateSubscriptions(
      {this.id,
        this.corporateSubscriptionId,
        this.corporateSubscriptionName,
        this.numberOfDeliveries,
        this.deliveryDurationType,
        this.availableDeliveries,
        this.consumedDeliveries,
        this.isActive,
        this.userId,
        this.userCorporateSubscriptionContent});

  CorporateSubscriptions.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    corporateSubscriptionId = json['CorporateSubscriptionId'];
    corporateSubscriptionName = json['CorporateSubscriptionName'];
    numberOfDeliveries = json['NumberOfDeliveries'];
    deliveryDurationType = json['DeliveryDurationType'];
    availableDeliveries = json['AvailableDeliveries'];
    consumedDeliveries = json['ConsumedDeliveries'];
    isActive = json['IsActive'];
    userId = json['UserId'];
    if (json['UserCorporateSubscriptionContent'] != null) {
      userCorporateSubscriptionContent = <UserCorporateSubscriptionContent>[];
      json['UserCorporateSubscriptionContent'].forEach((v) {
        userCorporateSubscriptionContent!
            .add(new UserCorporateSubscriptionContent.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['CorporateSubscriptionId'] = this.corporateSubscriptionId;
    data['CorporateSubscriptionName'] = this.corporateSubscriptionName;
    data['NumberOfDeliveries'] = this.numberOfDeliveries;
    data['DeliveryDurationType'] = this.deliveryDurationType;
    data['AvailableDeliveries'] = this.availableDeliveries;
    data['ConsumedDeliveries'] = this.consumedDeliveries;
    data['IsActive'] = this.isActive;
    data['UserId'] = this.userId;
    if (this.userCorporateSubscriptionContent != null) {
      data['UserCorporateSubscriptionContent'] = this
          .userCorporateSubscriptionContent!
          .map((v) => v.toJson())
          .toList();
    }
    return data;
  }
}

class UserCorporateSubscriptionContent {
  int? id;
  int? userCorporateSubscriptionId;
  int? corporateSubscriptionContentId;
  String? subscriptionName;
  int? branchServiceId;
  String? branchServiceName;
  int? mainSectionId;
  String? mainSectionName;
  int? pieceTypeId;
  String? pieceTypeName;
  int? pieceAvailableNumber;
  bool? isUrgent;
  int? consumedQuantity;
  int? remainingPieces;
  String? userName;

  UserCorporateSubscriptionContent(
      {this.id,
        this.userCorporateSubscriptionId,
        this.corporateSubscriptionContentId,
        this.subscriptionName,
        this.branchServiceId,
        this.branchServiceName,
        this.mainSectionId,
        this.mainSectionName,
        this.pieceTypeId,
        this.pieceTypeName,
        this.pieceAvailableNumber,
        this.isUrgent,
        this.consumedQuantity,
        this.remainingPieces,
        this.userName});

  UserCorporateSubscriptionContent.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userCorporateSubscriptionId = json['UserCorporateSubscriptionId'];
    corporateSubscriptionContentId = json['CorporateSubscriptionContentId'];
    subscriptionName = json['SubscriptionName'];
    branchServiceId = json['BranchServiceId'];
    branchServiceName = json['BranchServiceName'];
    mainSectionId = json['MainSectionId'];
    mainSectionName = json['MainSectionName'];
    pieceTypeId = json['PieceTypeId'];
    pieceTypeName = json['PieceTypeName'];
    pieceAvailableNumber = json['PieceAvailableNumber'];
    isUrgent = json['IsUrgent'];
    consumedQuantity = json['ConsumedQuantity'];
    remainingPieces = json['RemainingPieces'];
    userName = json['UserName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserCorporateSubscriptionId'] = this.userCorporateSubscriptionId;
    data['CorporateSubscriptionContentId'] =
        this.corporateSubscriptionContentId;
    data['SubscriptionName'] = this.subscriptionName;
    data['BranchServiceId'] = this.branchServiceId;
    data['BranchServiceName'] = this.branchServiceName;
    data['MainSectionId'] = this.mainSectionId;
    data['MainSectionName'] = this.mainSectionName;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceTypeName'] = this.pieceTypeName;
    data['PieceAvailableNumber'] = this.pieceAvailableNumber;
    data['IsUrgent'] = this.isUrgent;
    data['ConsumedQuantity'] = this.consumedQuantity;
    data['RemainingPieces'] = this.remainingPieces;
    data['UserName'] = this.userName;
    return data;
  }
/*
class UserModel {
  int? id;
  String? userId;
  String? name;
  String? familyName;
  String? phoneNumber;
  String? email;
  String? password;
  int? gender;
  String? imageUrl;
  double? walletBalance;
  int? ordersTotalNumber;
  int? totalLoyaltyPointsNumber;
  ShoppingCart? shoppingCart;
  List<Addresses>? addresses;
  List<UserCoupons>? userCoupons;
  List<Orders>? orders;
  int? laundryId;
  String? laundry;
  int? branchId;
  String? branch;
  List<Ratings>? ratings;
  List<FavouriteLaundries>? favouriteLaundries;
  List<FavouritePieces>? favouritePieces;

  UserModel(
      {this.id,
        this.userId,
        this.name,
        this.familyName,
        this.phoneNumber,
        this.email,
        this.password,
        this.gender,
        this.imageUrl,
        this.walletBalance,
        this.ordersTotalNumber,
        this.totalLoyaltyPointsNumber,
        this.shoppingCart,
        this.addresses,
        this.userCoupons,
        this.orders,
        this.laundryId,
        this.laundry,
        this.branchId,
        this.branch,
        this.ratings,
        this.favouriteLaundries,
        this.favouritePieces});

  UserModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    name = json['Name'];
    familyName = json['FamilyName'];
    phoneNumber = json['PhoneNumber'];
    email = json['Email'];
    password = json['Password'];
    gender = json['Gender'];
    imageUrl = json['ImageUrl'];
    walletBalance = (json['WalletBalance'] as num?)?.toDouble();
    ordersTotalNumber = json['OrdersTotalNumber'];
    totalLoyaltyPointsNumber = json['TotalLoyaltyPointsNumber'];
    shoppingCart = json['ShoppingCart'] != null
        ? new ShoppingCart.fromJson(json['ShoppingCart'])
        : null;
    if (json['Addresses'] != null) {
      addresses = <Addresses>[];
      json['Addresses'].forEach((v) {
        addresses!.add(new Addresses.fromJson(v));
      });
    }
    if (json['UserCoupons'] != null) {
      userCoupons = <UserCoupons>[];
      json['UserCoupons'].forEach((v) {
        userCoupons!.add(new UserCoupons.fromJson(v));
      });
    }
    if (json['Orders'] != null) {
      orders = <Orders>[];
      json['Orders'].forEach((v) {
        orders!.add(new Orders.fromJson(v));
      });
    }
    laundryId = json['LaundryId'];
    laundry = json['Laundry'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    if (json['Ratings'] != null) {
      ratings = <Ratings>[];
      json['Ratings'].forEach((v) {
        ratings!.add(new Ratings.fromJson(v));
      });
    }
    if (json['FavouriteLaundries'] != null) {
      favouriteLaundries = <FavouriteLaundries>[];
      json['FavouriteLaundries'].forEach((v) {
        favouriteLaundries!.add(new FavouriteLaundries.fromJson(v));
      });
    }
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
    data['UserId'] = this.userId;
    data['Name'] = this.name;
    data['FamilyName'] = this.familyName;
    data['PhoneNumber'] = this.phoneNumber;
    data['Email'] = this.email;
    data['Password'] = this.password;
    data['Gender'] = this.gender;
    data['ImageUrl'] = this.imageUrl;
    data['WalletBalance'] = this.walletBalance;
    data['OrdersTotalNumber'] = this.ordersTotalNumber;
    data['TotalLoyaltyPointsNumber'] = this.totalLoyaltyPointsNumber;
    if (this.shoppingCart != null) {
      data['ShoppingCart'] = this.shoppingCart!.toJson();
    }
    if (this.addresses != null) {
      data['Addresses'] = this.addresses!.map((v) => v.toJson()).toList();
    }
    if (this.userCoupons != null) {
      data['UserCoupons'] = this.userCoupons!.map((v) => v.toJson()).toList();
    }
    if (this.orders != null) {
      data['Orders'] = this.orders!.map((v) => v.toJson()).toList();
    }
    data['LaundryId'] = this.laundryId;
    data['Laundry'] = this.laundry;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    if (this.ratings != null) {
      data['Ratings'] = this.ratings!.map((v) => v.toJson()).toList();
    }
    if (this.favouriteLaundries != null) {
      data['FavouriteLaundries'] =
          this.favouriteLaundries!.map((v) => v.toJson()).toList();
    }
    if (this.favouritePieces != null) {
      data['FavouritePieces'] =
          this.favouritePieces!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ShoppingCart {
  int? id;
  List<Items>? items;
  int? userId;
  String? user;
  int? totalPrice;

  ShoppingCart({this.id, this.items, this.userId, this.user, this.totalPrice});

  ShoppingCart.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    if (json['Items'] != null) {
      items = <Items>[];
      json['Items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    userId = json['UserId'];
    user = json['User'];
    totalPrice = json['TotalPrice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    if (this.items != null) {
      data['Items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['TotalPrice'] = this.totalPrice;
    return data;
  }
}

class Items {
  int? id;
  int? branchServiceId;
  String? service;
  String? serviceImage;
  String? categoryName;
  double? servicePrice;
  double? serviceUrgentPrice;
  String? branch;
  double? price;
  double? urgentPrice;
  int? shoppingCartId;
  String? shoppingCart;
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;
  bool? isCompleted;
  String? createdDate;

  Items(
      {this.id,
        this.branchServiceId,
        this.service,
        this.serviceImage,
        this.categoryName,
        this.servicePrice,
        this.serviceUrgentPrice,
        this.branch,
        this.price,
        this.urgentPrice,
        this.shoppingCartId,
        this.shoppingCart,
        this.numberOfPieces,
        this.isUrgent,
        this.mainSectionId,
        this.mainSection,
        this.pieceTypeId,
        this.pieceType,
        this.isCompleted,
        this.createdDate});

  Items.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchServiceId = json['BranchServiceId'];
    service = json['Service'];
    serviceImage = json['ServiceImage'];
    categoryName = json['CategoryName'];
     // json['ServicePrice'];
    servicePrice = (json['ServicePrice'] as num?)?.toDouble();
    // json['ServiceUrgentPrice'];
    serviceUrgentPrice = (json['ServiceUrgentPrice'] as num?)?.toDouble();
    branch = json['Branch'];
    price = (json['Price'] as num?)?.toDouble(); // json['Price'];
    urgentPrice =  (json['UrgentPrice'] as num?)?.toDouble(); // json['UrgentPrice'];
    shoppingCartId = json['ShoppingCartId'];
    shoppingCart = json['ShoppingCart'];
    numberOfPieces = json['NumberOfPieces'];
    isUrgent = json['IsUrgent'];
    mainSectionId = json['MainSectionId'];
    mainSection = json['MainSection'];
    pieceTypeId = json['PieceTypeId'];
    pieceType = json['PieceType'];
    isCompleted = json['IsCompleted'];
    createdDate = json['CreatedDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchServiceId'] = this.branchServiceId;
    data['Service'] = this.service;
    data['ServiceImage'] = this.serviceImage;
    data['CategoryName'] = this.categoryName;
    data['ServicePrice'] = this.servicePrice;
    data['ServiceUrgentPrice'] = this.serviceUrgentPrice;
    data['Branch'] = this.branch;
    data['Price'] = this.price;
    data['UrgentPrice'] = this.urgentPrice;
    data['ShoppingCartId'] = this.shoppingCartId;
    data['ShoppingCart'] = this.shoppingCart;
    data['NumberOfPieces'] = this.numberOfPieces;
    data['IsUrgent'] = this.isUrgent;
    data['MainSectionId'] = this.mainSectionId;
    data['MainSection'] = this.mainSection;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    data['IsCompleted'] = this.isCompleted;
    data['CreatedDate'] = this.createdDate;
    return data;
  }
}

class Addresses {
  int? id;
  String? name;
  String? city;
  String? region;
  String? residenceAddress;
  String? phoneNumber;
  double? longitude;
  double? latitude;
  bool? isMain;
  int? userId;

  Addresses(
      {this.id,
        this.name,
        this.city,
        this.region,
        this.residenceAddress,
        this.phoneNumber,
        this.longitude,
        this.latitude,
        this.isMain,
        this.userId});

  Addresses.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    city = json['City'];
    region = json['Region'];
    residenceAddress = json['ResidenceAddress'];
    phoneNumber = json['PhoneNumber'];
    longitude = (json['Longitude'] as num?)?.toDouble();
    latitude = (json['Latitude'] as num?)?.toDouble();
   /* longitude = json['Longitude'];
    latitude = json['Latitude'];*/
    isMain = json['IsMain'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['City'] = this.city;
    data['Region'] = this.region;
    data['ResidenceAddress'] = this.residenceAddress;
    data['PhoneNumber'] = this.phoneNumber;
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['IsMain'] = this.isMain;
    data['UserId'] = this.userId;
    return data;
  }
}

class UserCoupons {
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
}

class Orders {
  int? id;
  int? orderNo;
  String? description;
  String? orderDate;
  List<UserOrderItems>? items;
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
  int? trackingStatus;
  int? orderStatus;
  int? itemsTotalPrice;
  String? coupon;

  Orders(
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

  Orders.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderNo = json['OrderNo'];
    description = json['Description'];
    orderDate = json['OrderDate'];
    if (json['Items'] != null) {
      items = <UserOrderItems>[];
      json['Items'].forEach((v) {
        items!.add(new UserOrderItems.fromJson(v));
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
    trackingStatus = json['TrackingStatus'];
    orderStatus = json['OrderStatus'];
    itemsTotalPrice = json['ItemsTotalPrice'];
    coupon = json['Coupon'];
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
    data['TrackingStatus'] = this.trackingStatus;
    data['OrderStatus'] = this.orderStatus;
    data['ItemsTotalPrice'] = this.itemsTotalPrice;
    data['Coupon'] = this.coupon;
    return data;
  }
}

class UserOrderItems {
  int? id;
  int? orderId;
  int? order;
  int? branchServiceId;
  String? service;
  String? serviceImage;
  String? categoryName;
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

  UserOrderItems(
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

  UserOrderItems.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order = json['Order'];
    branchServiceId = json['BranchServiceId'];
    service = json['Service'];
    serviceImage = json['ServiceImage'];
    categoryName = json['CategoryName'];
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

class Ratings {
  int? id;
  int? userId;
  String? user;
  int? branchId;
  String? branch;
  int? rate;

  Ratings(
      {this.id, this.userId, this.user, this.branchId, this.branch, this.rate});

  Ratings.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    rate = json['Rate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['Rate'] = this.rate;
    return data;
  }
}

class FavouriteLaundries {
  int? id;
  int? userId;
  String? user;
  int? branchId;
  String? branch;

  FavouriteLaundries(
      {this.id, this.userId, this.user, this.branchId, this.branch});

  FavouriteLaundries.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    branchId = json['BranchId'];
    branch = json['Branch'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    return data;
  }
}

class FavouritePieces {
  int? id;
  int? userId;
  String? user;
  int? pieceTypeId;
  String? pieceType;

  FavouritePieces(
      {this.id, this.userId, this.user, this.pieceTypeId, this.pieceType});

  FavouritePieces.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    pieceTypeId = json['PieceTypeId'];
    pieceType = json['PieceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    return data;
  }*/
}
/*class SignUpModel {
  int? id;
  String? userId;
  String? name;
  String? familyName;
  String? phoneNumber;
  String? email;
  String? password;
  int? gender;
  String? imageUrl;
  int? walletBalance;
  int? ordersTotalNumber;
  int? totalLoyaltyPointsNumber;
  ShoppingCart? shoppingCart;
  List<Addresses>? addresses;
  List<UserCoupons>? userCoupons;
  List<Orders>? orders;
  SignUpModel(
      {this.id,
        this.userId,
        this.name,
        this.familyName,
        this.phoneNumber,
        this.email,
        this.password,
        this.gender,
        this.imageUrl,
        this.walletBalance,
        this.ordersTotalNumber,
        this.totalLoyaltyPointsNumber,
        this.shoppingCart,
        this.addresses,
        this.userCoupons,
        this.orders});

  SignUpModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    name = json['Name'];
    familyName = json['FamilyName'];
    phoneNumber = json['PhoneNumber'];
    email = json['Email'];
    password = json['Password'];
    gender = json['Gender'];
    imageUrl = json['ImageUrl'];
    walletBalance = json['WalletBalance'];
    ordersTotalNumber = json['OrdersTotalNumber'];
    totalLoyaltyPointsNumber = json['TotalLoyaltyPointsNumber'];
    shoppingCart = json['ShoppingCart'] != null
        ? new ShoppingCart.fromJson(json['ShoppingCart'])
        : null;
    if (json['Addresses'] != null) {
      addresses = <Addresses>[];
      json['Addresses'].forEach((v) {
        addresses!.add(new Addresses.fromJson(v));
      });
    }
    if (json['UserCoupons'] != null) {
      userCoupons = <UserCoupons>[];
      json['UserCoupons'].forEach((v) {
        userCoupons!.add(new UserCoupons.fromJson(v));
      });
    }
    if (json['Orders'] != null) {
      orders = <Orders>[];
      json['Orders'].forEach((v) {
        orders!.add(new Orders.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['Name'] = this.name;
    data['FamilyName'] = this.familyName;
    data['PhoneNumber'] = this.phoneNumber;
    data['Email'] = this.email;
    data['Password'] = this.password;
    data['Gender'] = this.gender;
    data['ImageUrl'] = this.imageUrl;
    data['WalletBalance'] = this.walletBalance;
    data['OrdersTotalNumber'] = this.ordersTotalNumber;
    data['TotalLoyaltyPointsNumber'] = this.totalLoyaltyPointsNumber;
    if (this.shoppingCart != null) {
      data['ShoppingCart'] = this.shoppingCart!.toJson();
    }
    if (this.addresses != null) {
      data['Addresses'] = this.addresses!.map((v) => v.toJson()).toList();
    }
    if (this.userCoupons != null) {
      data['UserCoupons'] = this.userCoupons!.map((v) => v.toJson()).toList();
    }
    if (this.orders != null) {
      data['Orders'] = this.orders!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ShoppingCart {
  int? id;
  List<Items>? items;
  int? userId;
  String? user;
  int? totalPrice;

  ShoppingCart({this.id, this.items, this.userId, this.user, this.totalPrice});

  ShoppingCart.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    if (json['Items'] != null) {
      items = <Items>[];
      json['Items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    userId = json['UserId'];
    user = json['User'];
    totalPrice = json['TotalPrice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    if (this.items != null) {
      data['Items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['TotalPrice'] = this.totalPrice;
    return data;
  }
}

class Items {
  int? id;
  int? branchServiceId;
  String? service;
  String? branch;
  int? price;
  int? urgentPrice;
  int? shoppingCartId;
  String? shoppingCart;
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;
  bool? isCompleted;

  Items(
      {this.id,
        this.branchServiceId,
        this.service,
        this.branch,
        this.price,
        this.urgentPrice,
        this.shoppingCartId,
        this.shoppingCart,
        this.numberOfPieces,
        this.isUrgent,
        this.mainSectionId,
        this.mainSection,
        this.pieceTypeId,
        this.pieceType,
        this.isCompleted});

  Items.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchServiceId = json['BranchServiceId'];
    service = json['Service'];
    branch = json['Branch'];
    price = json['Price'];
    urgentPrice = json['UrgentPrice'];
    shoppingCartId = json['ShoppingCartId'];
    shoppingCart = json['ShoppingCart'];
    numberOfPieces = json['NumberOfPieces'];
    isUrgent = json['IsUrgent'];
    mainSectionId = json['MainSectionId'];
    mainSection = json['MainSection'];
    pieceTypeId = json['PieceTypeId'];
    pieceType = json['PieceType'];
    isCompleted = json['IsCompleted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchServiceId'] = this.branchServiceId;
    data['Service'] = this.service;
    data['Branch'] = this.branch;
    data['Price'] = this.price;
    data['UrgentPrice'] = this.urgentPrice;
    data['ShoppingCartId'] = this.shoppingCartId;
    data['ShoppingCart'] = this.shoppingCart;
    data['NumberOfPieces'] = this.numberOfPieces;
    data['IsUrgent'] = this.isUrgent;
    data['MainSectionId'] = this.mainSectionId;
    data['MainSection'] = this.mainSection;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    data['IsCompleted'] = this.isCompleted;
    return data;
  }
}

class Addresses {
  int? id;
  String? name;
  String? city;
  String? region;
  String? residenceAddress;
  String? phoneNumber;
  String? longitude;
  String? latitude;
  bool? isMain;
  int? userId;

  Addresses(
      {this.id,
        this.name,
        this.city,
        this.region,
        this.residenceAddress,
        this.phoneNumber,
        this.longitude,
        this.latitude,
        this.isMain,
        this.userId});

  Addresses.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    city = json['City'];
    region = json['Region'];
    residenceAddress = json['ResidenceAddress'];
    phoneNumber = json['PhoneNumber'];
    longitude = json['Longitude'];
    latitude = json['Latitude'];
    isMain = json['IsMain'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['City'] = this.city;
    data['Region'] = this.region;
    data['ResidenceAddress'] = this.residenceAddress;
    data['PhoneNumber'] = this.phoneNumber;
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['IsMain'] = this.isMain;
    data['UserId'] = this.userId;
    return data;
  }
}

class UserCoupons {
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
}

class Orders {
  int? id;
  int? orderNo;
  String? description;
  List<OrdersItems>? orderItems;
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
  int? trackingStatus;
  int? orderStatus;
  int? itemsTotalPrice;
  String? coupon;

  Orders(
      {this.id,
        this.orderNo,
        this.description,
        this.orderItems,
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

  Orders.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderNo = json['OrderNo'];
    description = json['Description'];
    if (json['Items'] != null) {
      orderItems = <OrdersItems>[];
      json['Items'].forEach((v) {
        orderItems!.add(new OrdersItems.fromJson(v));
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
    trackingStatus = json['TrackingStatus'];
    orderStatus = json['OrderStatus'];
    itemsTotalPrice = json['ItemsTotalPrice'];
    coupon = json['Coupon'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['OrderNo'] = this.orderNo;
    data['Description'] = this.description;
    if (this.orderItems != null) {
      data['Items'] = this.orderItems!.map((v) => v.toJson()).toList();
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
    data['TrackingStatus'] = this.trackingStatus;
    data['OrderStatus'] = this.orderStatus;
    data['ItemsTotalPrice'] = this.itemsTotalPrice;
    data['Coupon'] = this.coupon;
    return data;
  }
}

class OrdersItems {
  int? id;
  int? orderId;
  int? order;
  int? branchServiceId;
  String? service;
  String? branch;
  int? price;
  int? urgentPrice;
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;

  OrdersItems(
      {this.id,
        this.orderId,
        this.order,
        this.branchServiceId,
        this.service,
        this.branch,
        this.price,
        this.urgentPrice,
        this.numberOfPieces,
        this.isUrgent,
        this.mainSectionId,
        this.mainSection,
        this.pieceTypeId,
        this.pieceType});

  OrdersItems.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderId = json['OrderId'];
    order = json['Order'];
    branchServiceId = json['BranchServiceId'];
    service = json['Service'];
    branch = json['Branch'];
    price = json['Price'];
    urgentPrice = json['UrgentPrice'];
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
    data['Branch'] = this.branch;
    data['Price'] = this.price;
    data['UrgentPrice'] = this.urgentPrice;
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
/* class SignUpModel {
  int? id;
  String? userId;
  String? name;
  String? familyName;
  String? phoneNumber;
  String? email;
  String? password;
  int? gender;
  String? imageUrl;
  int? walletBalance;
  int? ordersTotalNumber;
  int? totalLoyaltyPointsNumber;
  ShoppingCart? shoppingCart;
  List<Addresses>? addresses;
  List<UserCoupons>? userCoupons;
  List<Orders>? orders;

  SignUpModel(
      {this.id,
        this.userId,
        this.name,
        this.familyName,
        this.phoneNumber,
        this.email,
        this.password,
        this.gender,
        this.imageUrl,
        this.walletBalance,
        this.ordersTotalNumber,
        this.totalLoyaltyPointsNumber,
        this.shoppingCart,
        this.addresses,
        this.userCoupons,
        this.orders});

  SignUpModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    name = json['Name'];
    familyName = json['FamilyName'];
    phoneNumber = json['PhoneNumber'];
    email = json['Email'];
    password = json['Password'];
    gender = json['Gender'];
    imageUrl = json['ImageUrl'];
    walletBalance = json['WalletBalance'];
    ordersTotalNumber = json['OrdersTotalNumber'];
    totalLoyaltyPointsNumber = json['TotalLoyaltyPointsNumber'];
    shoppingCart = json['ShoppingCart'] != null
        ? new ShoppingCart.fromJson(json['ShoppingCart'])
        : null;
    if (json['Addresses'] != null) {
      addresses = <Addresses>[];
      json['Addresses'].forEach((v) {
        addresses!.add(new Addresses.fromJson(v));
      });
    }
    if (json['UserCoupons'] != null) {
      userCoupons = <UserCoupons>[];
      json['UserCoupons'].forEach((v) {
        userCoupons!.add(new UserCoupons.fromJson(v));
      });
    }
    if (json['Orders'] != null) {
      orders = <Orders>[];
      json['Orders'].forEach((v) {
        orders!.add(new Orders.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['Name'] = this.name;
    data['FamilyName'] = this.familyName;
    data['PhoneNumber'] = this.phoneNumber;
    data['Email'] = this.email;
    data['Password'] = this.password;
    data['Gender'] = this.gender;
    data['ImageUrl'] = this.imageUrl;
    data['WalletBalance'] = this.walletBalance;
    data['OrdersTotalNumber'] = this.ordersTotalNumber;
    data['TotalLoyaltyPointsNumber'] = this.totalLoyaltyPointsNumber;
    if (this.shoppingCart != null) {
      data['ShoppingCart'] = this.shoppingCart!.toJson();
    }
    if (this.addresses != null) {
      data['Addresses'] = this.addresses!.map((v) => v.toJson()).toList();
    }
    if (this.userCoupons != null) {
      data['UserCoupons'] = this.userCoupons!.map((v) => v.toJson()).toList();
    }
    if (this.orders != null) {
      data['Orders'] = this.orders!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ShoppingCart {
  int? id;
  List<Items>? items;
  int? userId;
  String? user;
  int? totalPrice;

  ShoppingCart({this.id, this.items, this.userId, this.user, this.totalPrice});

  ShoppingCart.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    if (json['Items'] != null) {
      items = <Items>[];
      json['Items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
    userId = json['UserId'];
    user = json['User'];
    totalPrice = json['TotalPrice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    if (this.items != null) {
      data['Items'] = this.items!.map((v) => v.toJson()).toList();
    }
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['TotalPrice'] = this.totalPrice;
    return data;
  }
}

class Items {
  int? id;
  int? branchServiceId;
  String? service;
  String? branch;
  int? price;
  int? urgentPrice;
  int? shoppingCartId;
  String? shoppingCart;
  int? numberOfPieces;
  bool? isUrgent;
  int? mainSectionId;
  String? mainSection;
  int? pieceTypeId;
  String? pieceType;
  bool? isCompleted;

  Items(
      {this.id,
        this.branchServiceId,
        this.service,
        this.branch,
        this.price,
        this.urgentPrice,
        this.shoppingCartId,
        this.shoppingCart,
        this.numberOfPieces,
        this.isUrgent,
        this.mainSectionId,
        this.mainSection,
        this.pieceTypeId,
        this.pieceType,
        this.isCompleted});

  Items.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchServiceId = json['BranchServiceId'];
    service = json['Service'];
    branch = json['Branch'];
    price = json['Price'];
    urgentPrice = json['UrgentPrice'];
    shoppingCartId = json['ShoppingCartId'];
    shoppingCart = json['ShoppingCart'];
    numberOfPieces = json['NumberOfPieces'];
    isUrgent = json['IsUrgent'];
    mainSectionId = json['MainSectionId'];
    mainSection = json['MainSection'];
    pieceTypeId = json['PieceTypeId'];
    pieceType = json['PieceType'];
    isCompleted = json['IsCompleted'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchServiceId'] = this.branchServiceId;
    data['Service'] = this.service;
    data['Branch'] = this.branch;
    data['Price'] = this.price;
    data['UrgentPrice'] = this.urgentPrice;
    data['ShoppingCartId'] = this.shoppingCartId;
    data['ShoppingCart'] = this.shoppingCart;
    data['NumberOfPieces'] = this.numberOfPieces;
    data['IsUrgent'] = this.isUrgent;
    data['MainSectionId'] = this.mainSectionId;
    data['MainSection'] = this.mainSection;
    data['PieceTypeId'] = this.pieceTypeId;
    data['PieceType'] = this.pieceType;
    data['IsCompleted'] = this.isCompleted;
    return data;
  }
}

class Addresses {
  int? id;
  String? name;
  String? city;
  String? region;
  String? residenceAddress;
  String? phoneNumber;
  String? longitude;
  String? latitude;
  bool? isMain;
  int? userId;

  Addresses(
      {this.id,
        this.name,
        this.city,
        this.region,
        this.residenceAddress,
        this.phoneNumber,
        this.longitude,
        this.latitude,
        this.isMain,
        this.userId});

  Addresses.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    city = json['City'];
    region = json['Region'];
    residenceAddress = json['ResidenceAddress'];
    phoneNumber = json['PhoneNumber'];
    longitude = json['Longitude'];
    latitude = json['Latitude'];
    isMain = json['IsMain'];
    userId = json['UserId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['City'] = this.city;
    data['Region'] = this.region;
    data['ResidenceAddress'] = this.residenceAddress;
    data['PhoneNumber'] = this.phoneNumber;
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['IsMain'] = this.isMain;
    data['UserId'] = this.userId;
    return data;
  }
}

class UserCoupons {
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
}

class Orders {
  int? id;
  int? orderNo;
  String? description;
  List<OrderItems>? items;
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
  int? trackingStatus;
  int? orderStatus;
  int? itemsTotalPrice;
  String? coupon;

  Orders(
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
        this.deliveryFees,
        this.trackingStatus,
        this.orderStatus,
        this.itemsTotalPrice,
        this.coupon});

  Orders.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    orderNo = json['OrderNo'];
    description = json['Description'];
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
    trackingStatus = json['TrackingStatus'];
    orderStatus = json['OrderStatus'];
    itemsTotalPrice = json['ItemsTotalPrice'];
    coupon = json['Coupon'];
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
  String? branch;
  int? price;
  int? urgentPrice;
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
        this.branch,
        this.price,
        this.urgentPrice,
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
    branch = json['Branch'];
    price = json['Price'];
    urgentPrice = json['UrgentPrice'];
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
    data['Branch'] = this.branch;
    data['Price'] = this.price;
    data['UrgentPrice'] = this.urgentPrice;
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