import 'package:app/features/delivery_process/data/models/delivery_process_model.dart';

class RepresentativeStaticsModel {
  int? todayDeliveredOrders;
  int? weekDeliveredOrders;
  int? totalDeliveredOrders;
  double? earningToday;
  double? earningYesterday;
  double? earningThisMonth;
  List<DeliveryProcessModel>? lastestTransactions;

  RepresentativeStaticsModel({
    this.todayDeliveredOrders,
    this.weekDeliveredOrders,
    this.totalDeliveredOrders,
    this.earningToday,
    this.earningYesterday,
    this.earningThisMonth,
    this.lastestTransactions,
  });

  RepresentativeStaticsModel.fromJson(Map<String, dynamic> json) {
    todayDeliveredOrders = json['TodayDeliveredOrders'] as int?;
    weekDeliveredOrders = json['WeekDeliveredOrders'] as int?;
    totalDeliveredOrders = json['TotalDeliveredOrders'] as int?;
    earningToday = (json['EarningToday'] as num?)?.toDouble();
    earningYesterday = (json['EarningYesterday'] as num?)?.toDouble();
    earningThisMonth = (json['EarningThisMonth'] as num?)?.toDouble();
    if (json['LastesTransactions'] != null) {
      lastestTransactions = (json['LastesTransactions'] as List)
          .map((e) => DeliveryProcessModel.fromJson(e as Map<String, dynamic>))
          .toList();
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'TodayDeliveredOrders': todayDeliveredOrders,
      'WeekDeliveredOrders': weekDeliveredOrders,
      'TotalDeliveredOrders': totalDeliveredOrders,
      'EarningToday': earningToday,
      'EarningYesterday': earningYesterday,
      'EarningThisMonth': earningThisMonth,
      'LastesTransactions': lastestTransactions?.map((e) => e.toJson()).toList(),
    };
  }
}