
import '../../../branch_service/data/models/branch_service_model.dart';
import '../../../rating/data/models/rating_model.dart';

class BranchModel {
  int? id;
  String? name;
  String? email;
  String? imageUrl;
  String? phoneNumber;
  String? commercialRegistrationImageUrl;
  String? branchLicenceImageUrl;
  String? taxNumberImageUrl;
  String? nationalAddressImageUrl;
  String? zakatAndIncomeCertificateImageUrl;
  int? laundryId;
  String? laundryName;
  List<BranchServiceModel>? services;
  List<BranchUsers>? branchUsers;
  List<CouponBranches>? couponBranches;
  double? longitude;
  double? latitude;
  double? distanceKm;
  double? deliveryMinMinutes;
  double? deliveryMaxMinutes;
  double? avgRate;
  int? approximateServiceTime;
  int? minPrice;
  int? maxPrice;
  /* int? longitude;
  int? latitude;
  int? distanceKm;
  int? deliveryMinMinutes;
  int? deliveryMaxMinutes;
  int? avgRate;*/
  bool? isNotActive;
  bool? isOpen;
  List<RatingModel>? ratings;
  List<FavouriteLaundries>? favouriteLaundries;
  List<BranchWorkDays>? branchWorkDays;
  List<BranchPeakDays>? branchPeakDays;
  List<BranchManagers>? branchManagers;
  List<BranchRoles>? roles;
  List<Penalties>? penalties;

  BranchModel(
      {this.id,
        this.name,
        this.email,
        this.imageUrl,
        this.phoneNumber,
        this.commercialRegistrationImageUrl,
        this.branchLicenceImageUrl,
        this.taxNumberImageUrl,
        this.nationalAddressImageUrl,
        this.zakatAndIncomeCertificateImageUrl,
        this.laundryId,
        this.laundryName,
        this.services,
        this.branchUsers,
        this.couponBranches,
        this.longitude,
        this.latitude,
        this.distanceKm,
        this.deliveryMinMinutes,
        this.deliveryMaxMinutes,
        this.approximateServiceTime,
        this.minPrice,
        this.maxPrice,
        this.avgRate,
        this.isNotActive,
        this.isOpen,
        this.ratings,
        this.favouriteLaundries,
        this.branchWorkDays,
        this.branchPeakDays,
        this.branchManagers,
        this.roles,
        this.penalties});

  BranchModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    email = json['Email'];
    imageUrl = json['ImageUrl'];
    phoneNumber = json['PhoneNumber'];
    commercialRegistrationImageUrl = json['CommercialRegistrationImageUrl'];
    branchLicenceImageUrl = json['BranchLicenceImageUrl'];
    taxNumberImageUrl = json['TaxNumberImageUrl'];
    nationalAddressImageUrl = json['NationalAddressImageUrl'];
    zakatAndIncomeCertificateImageUrl =
    json['ZakatAndIncomeCertificateImageUrl'];
    laundryId = json['LaundryId'];
    laundryName = json['LaundryName'];
    if (json['Services'] != null) {
      services = <BranchServiceModel>[];
      json['Services'].forEach((v) {
        services!.add(new BranchServiceModel.fromJson(v));
      });
    }
    if (json['BranchUsers'] != null) {
      branchUsers = <BranchUsers>[];
      json['BranchUsers'].forEach((v) {
        branchUsers!.add(new BranchUsers.fromJson(v));
      });
    }
    if (json['CouponBranches'] != null) {
      couponBranches = <CouponBranches>[];
      json['CouponBranches'].forEach((v) {
        couponBranches!.add(new CouponBranches.fromJson(v));
      });
    }
    longitude = (json['Longitude'] as num?)?.toDouble();
    //  longitude = json['Longitude'];
    latitude = (json['Latitude'] as num?)?.toDouble();
    // latitude = json['Latitude'];
    distanceKm = (json['DistanceKm'] as num?)?.toDouble();
    // distanceKm = json['DistanceKm'];
    deliveryMinMinutes = (json['DeliveryMinMinutes'] as num?)?.toDouble();
    // deliveryMinMinutes = json['DeliveryMinMinutes'];
    deliveryMaxMinutes = (json['DeliveryMaxMinutes'] as num?)?.toDouble();
    // deliveryMaxMinutes = json['DeliveryMaxMinutes'];
    avgRate = (json['AvgRate'] as num?)?.toDouble();
    minPrice = (json['MinPrice'] as num?)?.toInt();
    maxPrice = (json['MaxPrice'] as num?)?.toInt();
    /*longitude = json['Longitude'];
    latitude = json['Latitude'];
    avgRate = json['AvgRate'];
    minPrice = json['MinPrice'];
    maxPrice = json['MaxPrice'];
    distanceKm = json['DistanceKm'];
    deliveryMinMinutes = json['DeliveryMinMinutes'];
    deliveryMaxMinutes = json['DeliveryMaxMinutes'];*/
    approximateServiceTime = json['ApproximateServiceTime'];


    isNotActive = json['IsNotActive'];
    isOpen = json['IsOpen'];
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
    if (json['BranchWorkDays'] != null) {
      branchWorkDays = <BranchWorkDays>[];
      json['BranchWorkDays'].forEach((v) {
        branchWorkDays!.add(new BranchWorkDays.fromJson(v));
      });
    }
    if (json['BranchPeakDays'] != null) {
      branchPeakDays = <BranchPeakDays>[];
      json['BranchPeakDays'].forEach((v) {
        branchPeakDays!.add(new BranchPeakDays.fromJson(v));
      });
    }
    if (json['BranchManagers'] != null) {
      branchManagers = <BranchManagers>[];
      json['BranchManagers'].forEach((v) {
        branchManagers!.add(new BranchManagers.fromJson(v));
      });
    }
    if (json['Roles'] != null) {
      roles = <BranchRoles>[];
      json['Roles'].forEach((v) {
        roles!.add(new BranchRoles.fromJson(v));
      });
    }
    if (json['Penalties'] != null) {
      penalties = <Penalties>[];
      json['Penalties'].forEach((v) {
        penalties!.add(new Penalties.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['Email'] = this.email;
    data['ImageUrl'] = this.imageUrl;
    data['PhoneNumber'] = this.phoneNumber;
    data['CommercialRegistrationImageUrl'] =
        this.commercialRegistrationImageUrl;
    data['BranchLicenceImageUrl'] = this.branchLicenceImageUrl;
    data['TaxNumberImageUrl'] = this.taxNumberImageUrl;
    data['NationalAddressImageUrl'] = this.nationalAddressImageUrl;
    data['ZakatAndIncomeCertificateImageUrl'] =
        this.zakatAndIncomeCertificateImageUrl;
    data['LaundryId'] = this.laundryId;
    data['LaundryName'] = this.laundryName;
    if (this.services != null) {
      data['Services'] = this.services!.map((v) => v.toJson()).toList();
    }
    if (this.branchUsers != null) {
      data['BranchUsers'] = this.branchUsers!.map((v) => v.toJson()).toList();
    }
    if (this.couponBranches != null) {
      data['CouponBranches'] =
          this.couponBranches!.map((v) => v.toJson()).toList();
    }
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['DistanceKm'] = this.distanceKm;
    data['DeliveryMinMinutes'] = this.deliveryMinMinutes;
    data['DeliveryMaxMinutes'] = this.deliveryMaxMinutes;
    data['ApproximateServiceTime'] = this.approximateServiceTime;
    data['MinPrice'] = this.minPrice;
    data['MaxPrice'] = this.maxPrice;
    data['AvgRate'] = this.avgRate;
    data['IsNotActive'] = this.isNotActive;
    data['IsOpen'] = this.isOpen;
    if (this.ratings != null) {
      data['Ratings'] = this.ratings!.map((v) => v.toJson()).toList();
    }
    if (this.favouriteLaundries != null) {
      data['FavouriteLaundries'] =
          this.favouriteLaundries!.map((v) => v.toJson()).toList();
    }
    if (this.branchWorkDays != null) {
      data['BranchWorkDays'] =
          this.branchWorkDays!.map((v) => v.toJson()).toList();
    }
    if (this.branchPeakDays != null) {
      data['BranchPeakDays'] =
          this.branchPeakDays!.map((v) => v.toJson()).toList();
    }
    if (this.branchManagers != null) {
      data['BranchManagers'] =
          this.branchManagers!.map((v) => v.toJson()).toList();
    }
    if (this.roles != null) {
      data['Roles'] = this.roles!.map((v) => v.toJson()).toList();
    }
    if (this.penalties != null) {
      data['Penalties'] = this.penalties!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

/*class Services {
  int? id;
  String? description;
  int? branchId;
  String? branchName;
  int? serviceId;
  String? serviceName;
  String? serviceDescription;
  int? categoryId;
  String? categoryName;
  int? price;
  int? urgentPrice;
  bool? isActive;
  bool? isServiceAvailable;
  int? serviceEstimatedTime;
  int? serviceUrgentEstimatedTime;
  int? estimatedTime;
  int? urgentEstimatedTime;

  Services(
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

  Services.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    description = json['Description'];
    branchId = json['BranchId'];
    branchName = json['BranchName'];
    serviceId = json['ServiceId'];
    serviceName = json['ServiceName'];
    serviceDescription = json['ServiceDescription'];
    categoryId = json['CategoryId'];
    categoryName = json['CategoryName'];
    price = json['Price'];
    urgentPrice = json['UrgentPrice'];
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
}*/

class BranchUsers {
  int? id;
  String? userId;
  String? name;
  String? familyName;
  String? phoneNumber;
  String? email;
  String? password;
  int? gender;
  String? imageUrl;
  int? branchId;
  String? branch;
  List<BranchManagers>? branchManagers;
  List<Roles>? roles;
  List<Timeline>? timeline;
  List<Objections>? objections;

  BranchUsers(
      {this.id,
        this.userId,
        this.name,
        this.familyName,
        this.phoneNumber,
        this.email,
        this.password,
        this.gender,
        this.imageUrl,
        this.branchId,
        this.branch,
        this.branchManagers,
        this.roles,
        this.timeline,
        this.objections});

  BranchUsers.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    name = json['Name'];
    familyName = json['FamilyName'];
    phoneNumber = json['PhoneNumber'];
    email = json['Email'];
    password = json['Password'];
    gender = json['Gender'];
    imageUrl = json['ImageUrl'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    if (json['BranchManagers'] != null) {
      branchManagers = <BranchManagers>[];
      json['BranchManagers'].forEach((v) {
        branchManagers!.add(new BranchManagers.fromJson(v));
      });
    }
    if (json['Roles'] != null) {
      roles = <Roles>[];
      json['Roles'].forEach((v) {
        roles!.add(new Roles.fromJson(v));
      });
    }
    if (json['Timeline'] != null) {
      timeline = <Timeline>[];
      json['Timeline'].forEach((v) {
        timeline!.add(new Timeline.fromJson(v));
      });
    }
    if (json['Objections'] != null) {
      objections = <Objections>[];
      json['Objections'].forEach((v) {
        objections!.add(new Objections.fromJson(v));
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
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    if (this.branchManagers != null) {
      data['BranchManagers'] =
          this.branchManagers!.map((v) => v.toJson()).toList();
    }
    if (this.roles != null) {
      data['Roles'] = this.roles!.map((v) => v.toJson()).toList();
    }
    if (this.timeline != null) {
      data['Timeline'] = this.timeline!.map((v) => v.toJson()).toList();
    }
    if (this.objections != null) {
      data['Objections'] = this.objections!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BranchManagers {
  int? id;
  int? branchId;
  String? branch;
  int? managerId;
  String? manager;

  BranchManagers(
      {this.id, this.branchId, this.branch, this.managerId, this.manager});

  BranchManagers.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    managerId = json['ManagerId'];
    manager = json['Manager'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['ManagerId'] = this.managerId;
    data['Manager'] = this.manager;
    return data;
  }
}

class Roles {
  int? id;
  int? userId;
  String? user;
  int? roleId;
  String? role;

  Roles({this.id, this.userId, this.user, this.roleId, this.role});

  Roles.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    roleId = json['RoleId'];
    role = json['Role'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['RoleId'] = this.roleId;
    data['Role'] = this.role;
    return data;
  }
}

class Timeline {
  int? id;
  int? userId;
  String? user;
  String? userAdded;
  String? title;
  String? icon;
  DateTime? date;

  Timeline(
      {this.id,
        this.userId,
        this.user,
        this.userAdded,
        this.title,
        this.icon,
        this.date});

  Timeline.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    userAdded = json['UserAdded'];
    title = json['Title'];
    icon = json['Icon'];
    // date = json['Date'];
    if (json['Date'] != null) {
      date = DateTime.tryParse(json['Date']);
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['UserAdded'] = this.userAdded;
    data['Title'] = this.title;
    data['Icon'] = this.icon;
    // data['Date'] = this.date;
    data['Date'] = this.date?.toIso8601String();
    return data;
  }
}

class Objections {
  int? id;
  int? penaltyId;
  int? penalty;
  String? objection;
  int? userId;
  String? user;
  int? objectionStatus;

  Objections(
      {this.id,
        this.penaltyId,
        this.penalty,
        this.objection,
        this.userId,
        this.user,
        this.objectionStatus});

  Objections.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    penaltyId = json['PenaltyId'];
    penalty = json['Penalty'];
    objection = json['Objection'];
    userId = json['UserId'];
    user = json['User'];
    objectionStatus = json['ObjectionStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['PenaltyId'] = this.penaltyId;
    data['Penalty'] = this.penalty;
    data['Objection'] = this.objection;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['ObjectionStatus'] = this.objectionStatus;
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
  double? avgRate;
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
    avgRate = (json['AvgRate'] as num?)?.toDouble();
    //  avgRate = json['AvgRate'];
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

class BranchWorkDays {
  int? id;
  int? dayId;
  String? day;
  int? branchId;
  String? branch;
  FromHour? fromHour;
  FromHour? toHour;

  BranchWorkDays(
      {this.id,
        this.dayId,
        this.day,
        this.branchId,
        this.branch,
        this.fromHour,
        this.toHour});

  BranchWorkDays.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    dayId = json['DayId'];
    day = json['Day'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    fromHour = json['FromHour'] != null
        ? new FromHour.fromJson(json['FromHour'])
        : null;
    toHour =
    json['ToHour'] != null ? new FromHour.fromJson(json['ToHour']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['DayId'] = this.dayId;
    data['Day'] = this.day;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    if (this.fromHour != null) {
      data['FromHour'] = this.fromHour!.toJson();
    }
    if (this.toHour != null) {
      data['ToHour'] = this.toHour!.toJson();
    }
    return data;
  }
}

class FromHour {
  int? ticks;

  FromHour({this.ticks});

  FromHour.fromJson(Map<String, dynamic> json) {
    ticks = json['Ticks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Ticks'] = this.ticks;
    return data;
  }
}

class BranchPeakDays {
  int? id;
  int? peakDayId;
  String? peakDay;
  int? branchId;
  String? branch;
  FromHour? fromHour;
  FromHour? toHour;

  BranchPeakDays(
      {this.id,
        this.peakDayId,
        this.peakDay,
        this.branchId,
        this.branch,
        this.fromHour,
        this.toHour});

  BranchPeakDays.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    peakDayId = json['PeakDayId'];
    peakDay = json['PeakDay'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    fromHour = json['FromHour'] != null
        ? new FromHour.fromJson(json['FromHour'])
        : null;
    toHour =
    json['ToHour'] != null ? new FromHour.fromJson(json['ToHour']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['PeakDayId'] = this.peakDayId;
    data['PeakDay'] = this.peakDay;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    if (this.fromHour != null) {
      data['FromHour'] = this.fromHour!.toJson();
    }
    if (this.toHour != null) {
      data['ToHour'] = this.toHour!.toJson();
    }
    return data;
  }
}

class BranchRoles {
  int? id;
  String? name;
  int? branchId;
  String? branch;
  List<RolePages>? rolePages;

  BranchRoles({this.id, this.name, this.branchId, this.branch, this.rolePages});

  BranchRoles.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    if (json['RolePages'] != null) {
      rolePages = <RolePages>[];
      json['RolePages'].forEach((v) {
        rolePages!.add(new RolePages.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    if (this.rolePages != null) {
      data['RolePages'] = this.rolePages!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RolePages {
  int? id;
  String? role;
  int? roleId;
  String? page;
  int? pageId;
  bool? view;
  bool? add;
  bool? edit;
  bool? delete;
  bool? viewOther;
  String? pageName;
  String? url;
  String? imgurl;
  String? icon;
  String? nameOfParentMenu;
  int? priority;
  int? menuItemId;

  RolePages(
      {this.id,
        this.role,
        this.roleId,
        this.page,
        this.pageId,
        this.view,
        this.add,
        this.edit,
        this.delete,
        this.viewOther,
        this.pageName,
        this.url,
        this.imgurl,
        this.icon,
        this.nameOfParentMenu,
        this.priority,
        this.menuItemId});

  RolePages.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    role = json['Role'];
    roleId = json['RoleId'];
    page = json['Page'];
    pageId = json['PageId'];
    view = json['View'];
    add = json['Add'];
    edit = json['Edit'];
    delete = json['Delete'];
    viewOther = json['ViewOther'];
    pageName = json['PageName'];
    url = json['url'];
    imgurl = json['imgurl'];
    icon = json['Icon'];
    nameOfParentMenu = json['NameOfParentMenu'];
    priority = json['Priority'];
    menuItemId = json['MenuItemId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Role'] = this.role;
    data['RoleId'] = this.roleId;
    data['Page'] = this.page;
    data['PageId'] = this.pageId;
    data['View'] = this.view;
    data['Add'] = this.add;
    data['Edit'] = this.edit;
    data['Delete'] = this.delete;
    data['ViewOther'] = this.viewOther;
    data['PageName'] = this.pageName;
    data['url'] = this.url;
    data['imgurl'] = this.imgurl;
    data['Icon'] = this.icon;
    data['NameOfParentMenu'] = this.nameOfParentMenu;
    data['Priority'] = this.priority;
    data['MenuItemId'] = this.menuItemId;
    return data;
  }
}

class Penalties {
  int? id;
  int? branchId;
  String? branch;
  int? penaltyFee;
  String? reason;
  String? applicationDate;
  List<Objections>? objections;

  Penalties(
      {this.id,
        this.branchId,
        this.branch,
        this.penaltyFee,
        this.reason,
        this.applicationDate,
        this.objections});

  Penalties.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    penaltyFee = json['PenaltyFee'];
    reason = json['Reason'];
    applicationDate = json['ApplicationDate'];
    if (json['Objections'] != null) {
      objections = <Objections>[];
      json['Objections'].forEach((v) {
        objections!.add(new Objections.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['PenaltyFee'] = this.penaltyFee;
    data['Reason'] = this.reason;
    data['ApplicationDate'] = this.applicationDate;
    if (this.objections != null) {
      data['Objections'] = this.objections!.map((v) => v.toJson()).toList();
    }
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
  int? price;
  int? urgentPrice;
  bool? isActive;
  bool? isServiceAvailable;
  int? serviceEstimatedTime;
  int? serviceUrgentEstimatedTime;
  List<FavouritePieces>? favouritePieces;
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
    mainSectionId = json['MainSectionId'];
    pieceTypeId = json['PieceTypeId'];
    mainSection = json['MainSection'];
    pieceType = json['PieceType'];
    price = json['Price'];
    urgentPrice = json['UrgentPrice'];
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
/*class BranchModel {
  int? id;
  String? name;
  String? email;
  String? imageUrl;
  String? phoneNumber;
  String? commercialRegistrationImageUrl;
  String? branchLicenceImageUrl;
  String? taxNumberImageUrl;
  String? nationalAddressImageUrl;
  String? zakatAndIncomeCertificateImageUrl;
  int? laundryId;
  String? laundryName;
  List<BranchServiceModel>? services;
  List<BranchUsers>? branchUsers;
  List<CouponBranches>? couponBranches;
  double? longitude;
  double? latitude;
  double? distanceKm;
  double? deliveryMinMinutes;
  double? deliveryMaxMinutes;
  double? avgRate;
  /*int? longitude;
  int? latitude;
  int? distanceKm;
  int? deliveryMinMinutes;
  int? deliveryMaxMinutes;
  int? avgRate;*/
  int? approximateServiceTime;
  int? minPrice;
  int? maxPrice;
  bool? isNotActive;
  List<RatingModel>? ratings;
  List<FavouriteLaundries>? favouriteLaundries;
  List<BranchWorkDays>? branchWorkDays;
  List<BranchPeakDays>? branchPeakDays;
  List<BranchManagers>? branchManagers;
  List<Roles>? roles;
  List<Penalties>? penalties;

  BranchModel(
      {this.id,
        this.name,
        this.email,
        this.imageUrl,
        this.phoneNumber,
        this.commercialRegistrationImageUrl,
        this.branchLicenceImageUrl,
        this.taxNumberImageUrl,
        this.nationalAddressImageUrl,
        this.zakatAndIncomeCertificateImageUrl,
        this.laundryId,
        this.laundryName,
        this.services,
        this.branchUsers,
        this.couponBranches,
        this.longitude,
        this.latitude,
        this.distanceKm,
        this.deliveryMinMinutes,
        this.deliveryMaxMinutes,
        this.approximateServiceTime,
        this.minPrice,
        this.maxPrice,
        this.avgRate,
        this.isNotActive,
        this.ratings,
        this.favouriteLaundries,
        this.branchWorkDays,
        this.branchPeakDays,
        this.branchManagers,
        this.roles,
        this.penalties});

  BranchModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    email = json['Email'];
    imageUrl = json['ImageUrl'];
    phoneNumber = json['PhoneNumber'];
    commercialRegistrationImageUrl = json['CommercialRegistrationImageUrl'];
    branchLicenceImageUrl = json['BranchLicenceImageUrl'];
    taxNumberImageUrl = json['TaxNumberImageUrl'];
    nationalAddressImageUrl = json['NationalAddressImageUrl'];
    zakatAndIncomeCertificateImageUrl =
    json['ZakatAndIncomeCertificateImageUrl'];
    laundryId = json['LaundryId'];
    laundryName = json['LaundryName'];
    if (json['Services'] != null) {
      services = <BranchServiceModel>[];
      json['Services'].forEach((v) {
        services!.add(new BranchServiceModel.fromJson(v));
      });
    }
    if (json['BranchUsers'] != null) {
      branchUsers = <BranchUsers>[];
      json['BranchUsers'].forEach((v) {
        branchUsers!.add(new BranchUsers.fromJson(v));
      });
    }
    if (json['CouponBranches'] != null) {
      couponBranches = <CouponBranches>[];
      json['CouponBranches'].forEach((v) {
        couponBranches!.add(new CouponBranches.fromJson(v));
      });
    }
    longitude = (json['Longitude'] as num?)?.toDouble();
    //  longitude = json['Longitude'];
    latitude = (json['Latitude'] as num?)?.toDouble();
    // latitude = json['Latitude'];
    distanceKm = (json['DistanceKm'] as num?)?.toDouble();
    // distanceKm = json['DistanceKm'];
    deliveryMinMinutes = (json['DeliveryMinMinutes'] as num?)?.toDouble();
    // deliveryMinMinutes = json['DeliveryMinMinutes'];
    deliveryMaxMinutes = (json['DeliveryMaxMinutes'] as num?)?.toDouble();
    // deliveryMaxMinutes = json['DeliveryMaxMinutes'];
    avgRate = (json['AvgRate'] as num?)?.toDouble();
    minPrice = (json['MinPrice'] as num?)?.toInt();
    maxPrice = (json['MaxPrice'] as num?)?.toInt();
    // avgRate = json['AvgRate'];
    /*longitude = json['Longitude'];
    latitude = json['Latitude'];
    distanceKm = json['DistanceKm'];
    deliveryMinMinutes = json['DeliveryMinMinutes'];
    deliveryMaxMinutes = json['DeliveryMaxMinutes'];
    avgRate = json['AvgRate'];*/
    approximateServiceTime = json['ApproximateServiceTime'];

    /*minPrice = json['MinPrice'];
    maxPrice = json['MaxPrice'];*/
    isNotActive = json['IsNotActive'];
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
    if (json['BranchWorkDays'] != null) {
      branchWorkDays = <BranchWorkDays>[];
      json['BranchWorkDays'].forEach((v) {
        branchWorkDays!.add(new BranchWorkDays.fromJson(v));
      });
    }
    if (json['BranchPeakDays'] != null) {
      branchPeakDays = <BranchPeakDays>[];
      json['BranchPeakDays'].forEach((v) {
        branchPeakDays!.add(new BranchPeakDays.fromJson(v));
      });
    }
    if (json['BranchManagers'] != null) {
      branchManagers = <BranchManagers>[];
      json['BranchManagers'].forEach((v) {
        branchManagers!.add(new BranchManagers.fromJson(v));
      });
    }
    if (json['Roles'] != null) {
      roles = <Roles>[];
      json['Roles'].forEach((v) {
        roles!.add(new Roles.fromJson(v));
      });
    }
    if (json['Penalties'] != null) {
      penalties = <Penalties>[];
      json['Penalties'].forEach((v) {
        penalties!.add(new Penalties.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['Email'] = this.email;
    data['ImageUrl'] = this.imageUrl;
    data['PhoneNumber'] = this.phoneNumber;
    data['CommercialRegistrationImageUrl'] =
        this.commercialRegistrationImageUrl;
    data['BranchLicenceImageUrl'] = this.branchLicenceImageUrl;
    data['TaxNumberImageUrl'] = this.taxNumberImageUrl;
    data['NationalAddressImageUrl'] = this.nationalAddressImageUrl;
    data['ZakatAndIncomeCertificateImageUrl'] =
        this.zakatAndIncomeCertificateImageUrl;
    data['LaundryId'] = this.laundryId;
    data['LaundryName'] = this.laundryName;
    if (this.services != null) {
      data['Services'] = this.services!.map((v) => v.toJson()).toList();
    }
    if (this.branchUsers != null) {
      data['BranchUsers'] = this.branchUsers!.map((v) => v.toJson()).toList();
    }
    if (this.couponBranches != null) {
      data['CouponBranches'] =
          this.couponBranches!.map((v) => v.toJson()).toList();
    }
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['DistanceKm'] = this.distanceKm;
    data['DeliveryMinMinutes'] = this.deliveryMinMinutes;
    data['DeliveryMaxMinutes'] = this.deliveryMaxMinutes;
    data['ApproximateServiceTime'] = this.approximateServiceTime;
    data['MinPrice'] = this.minPrice;
    data['MaxPrice'] = this.maxPrice;
    data['AvgRate'] = this.avgRate;
    data['IsNotActive'] = this.isNotActive;
    if (this.ratings != null) {
      data['Ratings'] = this.ratings!.map((v) => v.toJson()).toList();
    }
    if (this.favouriteLaundries != null) {
      data['FavouriteLaundries'] =
          this.favouriteLaundries!.map((v) => v.toJson()).toList();
    }
    if (this.branchWorkDays != null) {
      data['BranchWorkDays'] =
          this.branchWorkDays!.map((v) => v.toJson()).toList();
    }
    if (this.branchPeakDays != null) {
      data['BranchPeakDays'] =
          this.branchPeakDays!.map((v) => v.toJson()).toList();
    }
    if (this.branchManagers != null) {
      data['BranchManagers'] =
          this.branchManagers!.map((v) => v.toJson()).toList();
    }
    if (this.roles != null) {
      data['Roles'] = this.roles!.map((v) => v.toJson()).toList();
    }
    if (this.penalties != null) {
      data['Penalties'] = this.penalties!.map((v) => v.toJson()).toList();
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
  int? urgentPrice;
  int? price;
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
    urgentPrice = json['UrgentPrice'];
    price = json['Price'];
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
}

class BranchUsers {
  int? id;
  String? userId;
  String? name;
  String? familyName;
  String? phoneNumber;
  String? email;
  String? password;
  int? gender;
  String? imageUrl;
  int? branchId;
  String? branch;
  List<BranchManagers>? branchManagers;
  List<Roles>? roles;
  List<Timeline>? timeline;
  List<Objections>? objections;

  BranchUsers(
      {this.id,
        this.userId,
        this.name,
        this.familyName,
        this.phoneNumber,
        this.email,
        this.password,
        this.gender,
        this.imageUrl,
        this.branchId,
        this.branch,
        this.branchManagers,
        this.roles,
        this.timeline,
        this.objections});

  BranchUsers.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    name = json['Name'];
    familyName = json['FamilyName'];
    phoneNumber = json['PhoneNumber'];
    email = json['Email'];
    password = json['Password'];
    gender = json['Gender'];
    imageUrl = json['ImageUrl'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    if (json['BranchManagers'] != null) {
      branchManagers = <BranchManagers>[];
      json['BranchManagers'].forEach((v) {
        branchManagers!.add(new BranchManagers.fromJson(v));
      });
    }
    if (json['Roles'] != null) {
      roles = <Roles>[];
      json['Roles'].forEach((v) {
        roles!.add(new Roles.fromJson(v));
      });
    }
    if (json['Timeline'] != null) {
      timeline = <Timeline>[];
      json['Timeline'].forEach((v) {
        timeline!.add(new Timeline.fromJson(v));
      });
    }
    if (json['Objections'] != null) {
      objections = <Objections>[];
      json['Objections'].forEach((v) {
        objections!.add(new Objections.fromJson(v));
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
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    if (this.branchManagers != null) {
      data['BranchManagers'] =
          this.branchManagers!.map((v) => v.toJson()).toList();
    }
    if (this.roles != null) {
      data['Roles'] = this.roles!.map((v) => v.toJson()).toList();
    }
    if (this.timeline != null) {
      data['Timeline'] = this.timeline!.map((v) => v.toJson()).toList();
    }
    if (this.objections != null) {
      data['Objections'] = this.objections!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BranchManagers {
  int? id;
  int? branchId;
  String? branch;
  int? managerId;
  String? manager;

  BranchManagers(
      {this.id, this.branchId, this.branch, this.managerId, this.manager});

  BranchManagers.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    managerId = json['ManagerId'];
    manager = json['Manager'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['ManagerId'] = this.managerId;
    data['Manager'] = this.manager;
    return data;
  }
}

class BranchRoles {
  int? id;
  int? userId;
  String? user;
  int? roleId;
  String? role;

  BranchRoles({this.id, this.userId, this.user, this.roleId, this.role});

  BranchRoles.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    roleId = json['RoleId'];
    role = json['Role'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['RoleId'] = this.roleId;
    data['Role'] = this.role;
    return data;
  }
}

class Timeline {
  int? id;
  int? userId;
  String? user;
  String? userAdded;
  String? title;
  String? icon;
  String? date;

  Timeline(
      {this.id,
        this.userId,
        this.user,
        this.userAdded,
        this.title,
        this.icon,
        this.date});

  Timeline.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    user = json['User'];
    userAdded = json['UserAdded'];
    title = json['Title'];
    icon = json['Icon'];
    date = json['Date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['UserAdded'] = this.userAdded;
    data['Title'] = this.title;
    data['Icon'] = this.icon;
    data['Date'] = this.date;
    return data;
  }
}

class Objections {
  int? id;
  int? penaltyId;
  int? penalty;
  String? objection;
  int? userId;
  String? user;
  int? objectionStatus;

  Objections(
      {this.id,
        this.penaltyId,
        this.penalty,
        this.objection,
        this.userId,
        this.user,
        this.objectionStatus});

  Objections.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    penaltyId = json['PenaltyId'];
    penalty = json['Penalty'];
    objection = json['Objection'];
    userId = json['UserId'];
    user = json['User'];
    objectionStatus = json['ObjectionStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['PenaltyId'] = this.penaltyId;
    data['Penalty'] = this.penalty;
    data['Objection'] = this.objection;
    data['UserId'] = this.userId;
    data['User'] = this.user;
    data['ObjectionStatus'] = this.objectionStatus;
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

class BranchWorkDays {
  int? id;
  int? dayId;
  String? day;
  int? branchId;
  String? branch;
  FromHour? fromHour;
  FromHour? toHour;

  BranchWorkDays(
      {this.id,
        this.dayId,
        this.day,
        this.branchId,
        this.branch,
        this.fromHour,
        this.toHour});

  BranchWorkDays.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    dayId = json['DayId'];
    day = json['Day'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    fromHour = json['FromHour'] != null
        ? new FromHour.fromJson(json['FromHour'])
        : null;
    toHour =
    json['ToHour'] != null ? new FromHour.fromJson(json['ToHour']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['DayId'] = this.dayId;
    data['Day'] = this.day;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    if (this.fromHour != null) {
      data['FromHour'] = this.fromHour!.toJson();
    }
    if (this.toHour != null) {
      data['ToHour'] = this.toHour!.toJson();
    }
    return data;
  }
}

class FromHour {
  int? ticks;

  FromHour({this.ticks});

  FromHour.fromJson(Map<String, dynamic> json) {
    ticks = json['Ticks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Ticks'] = this.ticks;
    return data;
  }
}

class BranchPeakDays {
  int? id;
  int? peakDayId;
  String? peakDay;
  int? branchId;
  String? branch;
  FromHour? fromHour;
  FromHour? toHour;

  BranchPeakDays(
      {this.id,
        this.peakDayId,
        this.peakDay,
        this.branchId,
        this.branch,
        this.fromHour,
        this.toHour});

  BranchPeakDays.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    peakDayId = json['PeakDayId'];
    peakDay = json['PeakDay'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    fromHour = json['FromHour'] != null
        ? new FromHour.fromJson(json['FromHour'])
        : null;
    toHour =
    json['ToHour'] != null ? new FromHour.fromJson(json['ToHour']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['PeakDayId'] = this.peakDayId;
    data['PeakDay'] = this.peakDay;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    if (this.fromHour != null) {
      data['FromHour'] = this.fromHour!.toJson();
    }
    if (this.toHour != null) {
      data['ToHour'] = this.toHour!.toJson();
    }
    return data;
  }
}

class Roles {
  int? id;
  String? name;
  int? branchId;
  String? branch;
  List<RolePages>? rolePages;

  Roles({this.id, this.name, this.branchId, this.branch, this.rolePages});

  Roles.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    if (json['RolePages'] != null) {
      rolePages = <RolePages>[];
      json['RolePages'].forEach((v) {
        rolePages!.add(new RolePages.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    if (this.rolePages != null) {
      data['RolePages'] = this.rolePages!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class RolePages {
  int? id;
  String? role;
  int? roleId;
  String? page;
  int? pageId;
  bool? view;
  bool? add;
  bool? edit;
  bool? delete;
  bool? viewOther;
  String? pageName;
  String? url;
  String? imgurl;
  String? icon;
  String? nameOfParentMenu;
  int? priority;
  int? menuItemId;

  RolePages(
      {this.id,
        this.role,
        this.roleId,
        this.page,
        this.pageId,
        this.view,
        this.add,
        this.edit,
        this.delete,
        this.viewOther,
        this.pageName,
        this.url,
        this.imgurl,
        this.icon,
        this.nameOfParentMenu,
        this.priority,
        this.menuItemId});

  RolePages.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    role = json['Role'];
    roleId = json['RoleId'];
    page = json['Page'];
    pageId = json['PageId'];
    view = json['View'];
    add = json['Add'];
    edit = json['Edit'];
    delete = json['Delete'];
    viewOther = json['ViewOther'];
    pageName = json['PageName'];
    url = json['url'];
    imgurl = json['imgurl'];
    icon = json['Icon'];
    nameOfParentMenu = json['NameOfParentMenu'];
    priority = json['Priority'];
    menuItemId = json['MenuItemId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Role'] = this.role;
    data['RoleId'] = this.roleId;
    data['Page'] = this.page;
    data['PageId'] = this.pageId;
    data['View'] = this.view;
    data['Add'] = this.add;
    data['Edit'] = this.edit;
    data['Delete'] = this.delete;
    data['ViewOther'] = this.viewOther;
    data['PageName'] = this.pageName;
    data['url'] = this.url;
    data['imgurl'] = this.imgurl;
    data['Icon'] = this.icon;
    data['NameOfParentMenu'] = this.nameOfParentMenu;
    data['Priority'] = this.priority;
    data['MenuItemId'] = this.menuItemId;
    return data;
  }
}

class Penalties {
  int? id;
  int? branchId;
  String? branch;
  int? penaltyFee;
  String? reason;
  String? applicationDate;
  List<Objections>? objections;

  Penalties(
      {this.id,
        this.branchId,
        this.branch,
        this.penaltyFee,
        this.reason,
        this.applicationDate,
        this.objections});

  Penalties.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    penaltyFee = json['PenaltyFee'];
    reason = json['Reason'];
    applicationDate = json['ApplicationDate'];
    if (json['Objections'] != null) {
      objections = <Objections>[];
      json['Objections'].forEach((v) {
        objections!.add(new Objections.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    data['PenaltyFee'] = this.penaltyFee;
    data['Reason'] = this.reason;
    data['ApplicationDate'] = this.applicationDate;
    if (this.objections != null) {
      data['Objections'] = this.objections!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}*/
/*class BranchModel {
  int? id;
  String? name;
  String? email;
  String? imageUrl;
  String? phoneNumber;
  String? commercialRegistrationImageUrl;
  String? branchLicenceImageUrl;
  String? taxNumberImageUrl;
  String? nationalAddressImageUrl;
  String? zakatAndIncomeCertificateImageUrl;
  int? laundryId;
  String? laundryName;
  List<BranchServiceModel>? services;
  List<BranchUsers>? branchUsers;
  List<CouponBranches>? couponBranches;
  double? longitude;
  double? latitude;
  double? distanceKm;
  double? deliveryMinMinutes;
  double? deliveryMaxMinutes;
  double? avgRate;
  int? approximateServiceTime;
  int? minPrice;
  int? maxPrice;

  List<BranchRatings>? ratings;
  List<FavouriteLaundries>? favouriteLaundries;
  List<BranchWorkDays>? branchWorkDays;

  BranchModel(
      {this.id,
        this.name,
        this.email,
        this.imageUrl,
        this.phoneNumber,
        this.commercialRegistrationImageUrl,
        this.branchLicenceImageUrl,
        this.taxNumberImageUrl,
        this.nationalAddressImageUrl,
        this.zakatAndIncomeCertificateImageUrl,
        this.laundryId,
        this.laundryName,
        this.services,
        this.branchUsers,
        this.couponBranches,
        this.longitude,
        this.latitude,
        this.distanceKm,
        this.deliveryMinMinutes,
        this.deliveryMaxMinutes,
        this.approximateServiceTime,
        this.minPrice,
        this.maxPrice,
        this.avgRate,
        this.ratings,
        this.favouriteLaundries,
        this.branchWorkDays});

  BranchModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    email = json['Email'];
    imageUrl = json['ImageUrl'];
    phoneNumber = json['PhoneNumber'];
    commercialRegistrationImageUrl = json['CommercialRegistrationImageUrl'];
    branchLicenceImageUrl = json['BranchLicenceImageUrl'];
    taxNumberImageUrl = json['TaxNumberImageUrl'];
    nationalAddressImageUrl = json['NationalAddressImageUrl'];
    zakatAndIncomeCertificateImageUrl =
    json['ZakatAndIncomeCertificateImageUrl'];
    laundryId = json['LaundryId'];
    laundryName = json['LaundryName'];
    if (json['Services'] != null) {
      services = <BranchServiceModel>[];
      json['Services'].forEach((v) {
        services!.add(new BranchServiceModel.fromJson(v));
      });
    }
    if (json['BranchUsers'] != null) {
      branchUsers = <BranchUsers>[];
      json['BranchUsers'].forEach((v) {
        branchUsers!.add(new BranchUsers.fromJson(v));
      });
    }
    if (json['CouponBranches'] != null) {
      couponBranches = <CouponBranches>[];
      json['CouponBranches'].forEach((v) {
        couponBranches!.add(new CouponBranches.fromJson(v));
      });
    }
    longitude = (json['Longitude'] as num?)?.toDouble();
    //  longitude = json['Longitude'];
    latitude = (json['Latitude'] as num?)?.toDouble();
    // latitude = json['Latitude'];
    distanceKm = (json['DistanceKm'] as num?)?.toDouble();
    // distanceKm = json['DistanceKm'];
    deliveryMinMinutes = (json['DeliveryMinMinutes'] as num?)?.toDouble();
    // deliveryMinMinutes = json['DeliveryMinMinutes'];
    deliveryMaxMinutes = (json['DeliveryMaxMinutes'] as num?)?.toDouble();
    // deliveryMaxMinutes = json['DeliveryMaxMinutes'];
     avgRate = (json['AvgRate'] as num?)?.toDouble();
    // avgRate = json['AvgRate'];
    approximateServiceTime = json['ApproximateServiceTime'];
    minPrice = (json['MinPrice'] as num?)?.toInt();
    maxPrice = (json['MaxPrice'] as num?)?.toInt();
    // maxPrice = json['MaxPrice'];

    if (json['Ratings'] != null) {
      ratings = <BranchRatings>[];
      json['Ratings'].forEach((v) {
        ratings!.add(new BranchRatings.fromJson(v));
      });
    }
    if (json['FavouriteLaundries'] != null) {
      favouriteLaundries = <FavouriteLaundries>[];
      json['FavouriteLaundries'].forEach((v) {
        favouriteLaundries!.add(new FavouriteLaundries.fromJson(v));
      });
    }
    if (json['BranchWorkDays'] != null) {
      branchWorkDays = <BranchWorkDays>[];
      json['BranchWorkDays'].forEach((v) {
        branchWorkDays!.add(new BranchWorkDays.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['Email'] = this.email;
    data['ImageUrl'] = this.imageUrl;
    data['PhoneNumber'] = this.phoneNumber;
    data['CommercialRegistrationImageUrl'] =
        this.commercialRegistrationImageUrl;
    data['BranchLicenceImageUrl'] = this.branchLicenceImageUrl;
    data['TaxNumberImageUrl'] = this.taxNumberImageUrl;
    data['NationalAddressImageUrl'] = this.nationalAddressImageUrl;
    data['ZakatAndIncomeCertificateImageUrl'] =
        this.zakatAndIncomeCertificateImageUrl;
    data['LaundryId'] = this.laundryId;
    data['LaundryName'] = this.laundryName;
    if (this.services != null) {
      data['Services'] = this.services!.map((v) => v.toJson()).toList();
    }
    if (this.branchUsers != null) {
      data['BranchUsers'] = this.branchUsers!.map((v) => v.toJson()).toList();
    }
    if (this.couponBranches != null) {
      data['CouponBranches'] =
          this.couponBranches!.map((v) => v.toJson()).toList();
    }
    data['Longitude'] = this.longitude;
    data['Latitude'] = this.latitude;
    data['DistanceKm'] = this.distanceKm;
    data['DeliveryMinMinutes'] = this.deliveryMinMinutes;
    data['DeliveryMaxMinutes'] = this.deliveryMaxMinutes;
    data['ApproximateServiceTime'] = this.approximateServiceTime;
    data['MinPrice'] = this.minPrice;
    data['MaxPrice'] = this.maxPrice;
    data['AvgRate'] = this.avgRate;
    if (this.ratings != null) {
      data['Ratings'] = this.ratings!.map((v) => v.toJson()).toList();
    }
    if (this.favouriteLaundries != null) {
      data['FavouriteLaundries'] =
          this.favouriteLaundries!.map((v) => v.toJson()).toList();
    }
    if (this.branchWorkDays != null) {
      data['BranchWorkDays'] =
          this.branchWorkDays!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BranchServices {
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
  int? price;
  int? urgentPrice;
  bool? isActive;
  bool? isServiceAvailable;
  int? serviceEstimatedTime;
  int? serviceUrgentEstimatedTime;
  List<FavouritePieces>? favouritePieces;

  BranchServices(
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
        this.favouritePieces});

  BranchServices.fromJson(Map<String, dynamic> json) {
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
    price = json['Price'];
    urgentPrice = json['UrgentPrice'];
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
  int? urgentPrice;
  int? price;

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
    urgentPrice = json['UrgentPrice'];
    price = json['Price'];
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
}

class BranchUsers {
  int? id;
  String? userId;
  String? name;
  String? familyName;
  String? phoneNumber;
  String? email;
  String? password;
  int? gender;
  String? imageUrl;
  int? branchId;
  String? branch;

  BranchUsers(
      {this.id,
        this.userId,
        this.name,
        this.familyName,
        this.phoneNumber,
        this.email,
        this.password,
        this.gender,
        this.imageUrl,
        this.branchId,
        this.branch});

  BranchUsers.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    userId = json['UserId'];
    name = json['Name'];
    familyName = json['FamilyName'];
    phoneNumber = json['PhoneNumber'];
    email = json['Email'];
    password = json['Password'];
    gender = json['Gender'];
    imageUrl = json['ImageUrl'];
    branchId = json['BranchId'];
    branch = json['Branch'];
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
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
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

class BranchRatings {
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

  BranchRatings(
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

  BranchRatings.fromJson(Map<String, dynamic> json) {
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
}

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

class BranchWorkDays {
  int? id;
  int? dayId;
  String? day;
  int? branchId;
  String? branch;
  FromHour? fromHour;
  FromHour? toHour;

  BranchWorkDays(
      {this.id,
        this.dayId,
        this.day,
        this.branchId,
        this.branch,
        this.fromHour,
        this.toHour});

  BranchWorkDays.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    dayId = json['DayId'];
    day = json['Day'];
    branchId = json['BranchId'];
    branch = json['Branch'];
    fromHour = json['FromHour'] != null
        ? new FromHour.fromJson(json['FromHour'])
        : null;
    toHour =
    json['ToHour'] != null ? new FromHour.fromJson(json['ToHour']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['DayId'] = this.dayId;
    data['Day'] = this.day;
    data['BranchId'] = this.branchId;
    data['Branch'] = this.branch;
    if (this.fromHour != null) {
      data['FromHour'] = this.fromHour!.toJson();
    }
    if (this.toHour != null) {
      data['ToHour'] = this.toHour!.toJson();
    }
    return data;
  }
}

class FromHour {
  int? ticks;

  FromHour({this.ticks});

  FromHour.fromJson(Map<String, dynamic> json) {
    ticks = json['Ticks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Ticks'] = this.ticks;
    return data;
  }
}*/
/*class BranchModel {
  int? id;
  String? name;
  String? email;
  String? phoneNumber;
  String? commercialRegistrationImageUrl;
  String? branchLicenceImageUrl;
  String? taxNumberImageUrl;
  String? nationalAddressImageUrl;
  String? zakatAndIncomeCertificateImageUrl;
  int? companyId;
  String? companyName;
  List<Services>? services;

  BranchModel(
      {this.id,
        this.name,
        this.email,
        this.phoneNumber,
        this.commercialRegistrationImageUrl,
        this.branchLicenceImageUrl,
        this.taxNumberImageUrl,
        this.nationalAddressImageUrl,
        this.zakatAndIncomeCertificateImageUrl,
        this.companyId,
        this.companyName,
        this.services});

  BranchModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    name = json['Name'];
    email = json['Email'];
    phoneNumber = json['PhoneNumber'];
    commercialRegistrationImageUrl = json['CommercialRegistrationImageUrl'];
    branchLicenceImageUrl = json['BranchLicenceImageUrl'];
    taxNumberImageUrl = json['TaxNumberImageUrl'];
    nationalAddressImageUrl = json['NationalAddressImageUrl'];
    zakatAndIncomeCertificateImageUrl =
    json['ZakatAndIncomeCertificateImageUrl'];
    companyId = json['CompanyId'];
    companyName = json['CompanyName'];
    if (json['Services'] != null) {
      services = <Services>[];
      json['Services'].forEach((v) {
        services!.add(new Services.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['Name'] = this.name;
    data['Email'] = this.email;
    data['PhoneNumber'] = this.phoneNumber;
    data['CommercialRegistrationImageUrl'] =
        this.commercialRegistrationImageUrl;
    data['BranchLicenceImageUrl'] = this.branchLicenceImageUrl;
    data['TaxNumberImageUrl'] = this.taxNumberImageUrl;
    data['NationalAddressImageUrl'] = this.nationalAddressImageUrl;
    data['ZakatAndIncomeCertificateImageUrl'] =
        this.zakatAndIncomeCertificateImageUrl;
    data['CompanyId'] = this.companyId;
    data['CompanyName'] = this.companyName;
    if (this.services != null) {
      data['Services'] = this.services!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Services {
  int? id;
  int? branchId;
  String? branchName;
  int? serviceId;
  String? serviceName;
  int? categoryId;
  String? categoryName;
  int? price;
  int? urgentPrice;

  Services(
      {this.id,
        this.branchId,
        this.branchName,
        this.serviceId,
        this.serviceName,
        this.categoryId,
        this.categoryName,
        this.price,
        this.urgentPrice});

  Services.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    branchId = json['BranchId'];
    branchName = json['BranchName'];
    serviceId = json['ServiceId'];
    serviceName = json['ServiceName'];
    categoryId = json['CategoryId'];
    categoryName = json['CategoryName'];
    price = json['Price'];
    urgentPrice = json['UrgentPrice'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['BranchId'] = this.branchId;
    data['BranchName'] = this.branchName;
    data['ServiceId'] = this.serviceId;
    data['ServiceName'] = this.serviceName;
    data['CategoryId'] = this.categoryId;
    data['CategoryName'] = this.categoryName;
    data['Price'] = this.price;
    data['UrgentPrice'] = this.urgentPrice;
    return data;
  }
}*/